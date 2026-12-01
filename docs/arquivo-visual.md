# Arquivo visual · mppt24-core

Pipeline Linux para observação, validação e decisão.

**Estado:** Base pública validada.

## Infográfico do guia

[![Infográfico do guia](guia-visual.png)](guia-visual.png)

Resumo visual do âmbito do repositório e dos primeiros passos de leitura.

## Como funciona o CORE

```mermaid
flowchart TD
    Sistema["Servidor Linux"] --> Observadores["Observadores recolhem dados"]
    Observadores --> Runner["Runner valida os resultados"]
    Runner --> Geracao["Geração com relatórios e manifesto"]
    Geracao --> Historico["Historian conserva o histórico"]
    Geracao --> Motor["Decision Engine interpreta os dados"]
    Motor --> Relatorio["Relatório com estados e motivos"]
```

Os observadores leem dados como memória, rede e serviços. O Runner verifica os resultados e usa um manifesto para indicar o que foi recolhido e o que falhou. O motor de decisão interpreta a geração validada e explica os estados. Por exemplo, `UNKNOWN` indica que faltam dados para concluir.

**Como confirmar:** tens uma [instalação local](../README.md#instalação-local) para experimentar num ambiente isolado e uma [secção de validação](../README.md#validação) para correr os testes. A [arquitetura](../ARCHITECTURE.md) detalha cada etapa.

## Mapa do repositório

[![Mapa de navegação com os pontos de entrada descritos a seguir.](mapa-do-repositorio.png)](mapa-do-repositorio.png)

Diagrama editorial preparado a partir dos ficheiros versionados. As ligações a seguir reproduzem o percurso em texto.

- [Arquitetura](../ARCHITECTURE.md) · Fluxo e responsabilidades.
- [Execução local](../scripts/run-local.sh) · Entrada da instalação isolada.
- [Verificação](../tests/run-contract-tests.sh) · Suites de contrato.

[Voltar ao guia](../GUIA.md) · [Apresentação do repositório](../README.md)
