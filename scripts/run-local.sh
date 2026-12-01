#!/usr/bin/env bash
set -euo pipefail
umask 077

root="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")/.." && pwd -P)"
if (( EUID == 0 )) || ! state="$(cd -- "$root/../state" 2>/dev/null && pwd -P)" ||
    [[ ! -O "$state" || ! -d "$state/runner/generations" ||
    ! -d "$state/runtime" || ! -d "$state/pipeline" ]]; then
    printf '%s\n' 'Executa este ficheiro com a conta que fez a instalação local do CORE.' >&2
    exit 1
fi

export MPPT24_RUNNER_STATE_ROOT="$state/runner"
export MPPT24_RUNNER_RUNTIME_ROOT="$state/runtime"
export MPPT24_PIPELINE_STATE_ROOT="$state/pipeline"
exec flock -n "$state/pipeline.lock" /usr/bin/bash "$root/core/run-pipeline.sh"
