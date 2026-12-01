#!/usr/bin/env bash
set -euo pipefail
umask 077

fail() {
    printf '%s\n' "$1" >&2
    exit 1
}

[[ $# -eq 1 ]] || fail 'Uso: bash scripts/install-local.sh DIRETÓRIO_NOVO'
(( EUID != 0 )) || fail 'Executa o instalador com a tua conta de utilizador, sem sudo.'

source_root="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")/.." && pwd -P)"
revision="$(git -C "$source_root" rev-parse --verify HEAD)"
[[ -z "$(git -C "$source_root" status --porcelain --untracked-files=no)" ]] ||
    fail 'A cópia do código tem alterações por guardar no Git.'
git -C "$source_root" cat-file -e "$revision:scripts/run-local.sh" ||
    fail 'O commit selecionado não contém o executável da instalação local.'

parent="$(cd -- "$(dirname -- "$1")" && pwd -P)"
destination="$parent/$(basename -- "$1")"
[[ ! -e "$destination" && ! -L "$destination" ]] ||
    fail 'O diretório de destino já existe.'

for dependency in git jq ip flock; do
    command -v "$dependency" >/dev/null || fail "Dependência em falta: $dependency"
done
/usr/bin/python3 -I -c 'import jsonschema' ||
    fail 'Instala o pacote python3-jsonschema antes de continuar.'

staging="$(mktemp -d -- "$parent/.mppt24-core.XXXXXXXX")"
trap 'rm -rf -- "$staging"' EXIT
git clone --quiet --no-local --no-checkout -- "$source_root" "$staging/source"
git -C "$staging/source" checkout --quiet --detach "$revision"
bash "$staging/source/tests/run-contract-tests.sh"
install -d -m 0750 -- "$staging/state" "$staging/state/runner" "$staging/state/runner/generations" \
    "$staging/state/runtime" "$staging/state/pipeline"
mv --no-clobber --no-target-directory -- "$staging" "$destination"
[[ ! -d "$staging" ]] || fail 'O diretório de destino passou a existir durante a instalação.'
trap - EXIT

printf 'CORE_INSTALADO=%s\nCORE_COMMIT=%s\n' "$destination" "$revision"
printf 'Executar: bash %q\n' "$destination/source/scripts/run-local.sh"
