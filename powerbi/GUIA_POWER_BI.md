# Guia do painel no Power BI

São duas páginas: **Fraudes** e **Brasil e Europa**. Se travar em algum passo, pare nele: dá para resolver um de cada vez.

## 1. Importar os arquivos

1. No Power BI Desktop, abra **Arquivo > Opções e configurações > Opções**.
2. Em **Arquivo Atual > Configurações Regionais**, escolha **Inglês (Estados Unidos)**. Faça isso **antes** de importar: os arquivos usam ponto nos decimais e, em português, 149.62 pode virar 14962.
3. Em **Página Inicial > Obter dados > Texto/CSV**, importe um por vez e clique em **Carregar**:
   - `transacoes.csv` (se baixou do GitHub, extraia antes o `transacoes.zip`)
   - `comparacao_estrategias.csv`
   - `cartao_brasil.csv`
   - `cartao_europa_2024.csv`
   - `pix_med.csv`

Não crie relações entre as tabelas. Se o Power BI criar alguma sozinho, apague na **Exibição de modelo**.

## 2. Criar as medidas

Clique com o botão direito em `transacoes` > **Nova medida**. Crie uma por vez:

```dax
Compras = COUNTROWS(transacoes)
```
```dax
Fraudes = SUM(transacoes[fraude])
```
```dax
Taxa de fraude = DIVIDE([Fraudes], [Compras])
```
```dax
Prejuízo = CALCULATE(SUM(transacoes[valor]), transacoes[fraude] = 1)
```
```dax
Alertas = SUM(transacoes[alerta])
```
```dax
Fraudes achadas = CALCULATE([Fraudes], transacoes[alerta] = 1)
```
```dax
Fraudes do dia de teste = CALCULATE([Fraudes], transacoes[dia] = 2)
```
```dax
% de fraudes achadas = DIVIDE([Fraudes achadas], [Fraudes do dia de teste])
```

Em `pix_med`, crie também:

```dax
% devolvido no Pix = DIVIDE(SUM(pix_med[valor_devolvido_milhoes]), SUM(pix_med[valor_aceito_milhoes]))
```

Se a fórmula der erro de sintaxe, troque as vírgulas por ponto e vírgula. Formate as medidas de taxa e de % como **porcentagem**: três casas na taxa de fraude e nenhuma nas outras.

## 3. Conferir antes de montar

Coloque cada medida em um **Cartão**, sem filtros. Os números precisam ser estes:

| Medida | Valor certo |
|---|---|
| Compras | 283.726 |
| Fraudes | 473 |
| Taxa de fraude | 0,167% |
| Prejuízo | 58.591,39 |
| Alertas | 200 |
| Fraudes achadas | 151 |
| % de fraudes achadas | 75% |

Se o prejuízo aparecer em milhões, o problema é o ponto decimal: volte ao passo 1.

## 4. Página 1: Fraudes

**Título:** Com 200 alertas, o modelo acha 75% das fraudes

- **No topo, quatro cartões:** Fraudes, Taxa de fraude, Prejuízo e % de fraudes achadas.
- **Gráfico de colunas 1:** eixo X `faixa_valor`, eixo Y `Fraudes`. Título: *Fraudes por faixa de valor*.
- **Gráfico de colunas 2:** eixo X `faixa_valor`, eixo Y `Prejuízo`. Título: *Prejuízo por faixa de valor*. Lado a lado, os dois mostram que as fraudes pequenas são comuns e as grandes custam caro.
- **Gráfico de barras:** eixo Y `estratégia`, eixo X `% das fraudes`, ambos de `comparacao_estrategias`. Os números já estão em porcentagem.
- **Filtro (Segmentação de dados):** `faixa_valor`.

Nos gráficos por faixa, clique em **... > Classificar eixo** e escolha `faixa_valor`, em ordem crescente.

O arquivo não informa a moeda. **Não coloque R$** nos valores desta página.

## 5. Página 2: Brasil e Europa

**Título:** A fraude em cartão caiu no Brasil, mas ainda é maior que na Europa

- **Dois cartões:** a taxa de 2024 por 100 mil compras é **34,6** no Brasil e **15** na Europa.
  - Brasil: `fraude_por_100mil`, resumida por **Média**, com o filtro `ano` = 2024.
  - Europa: `taxa`, com o filtro `medida` = `por_100mil`.
- **Gráfico de linhas:** eixo X `ano` e depois `trimestre`, eixo Y `fraude_por_100mil` por **Média**. Clique em **Expandir tudo um nível abaixo na hierarquia** para ver os trimestres.
- **Gráfico de colunas:** eixo X `ano`, eixo Y `% devolvido no Pix`. Título: *Quanto do dinheiro volta no Pix*. Aqui os valores são em reais.

Nos campos `ano` e `trimestre`, escolha **Não resumir**, para o Power BI não somar os anos.

## 6. Colocar no GitHub

1. Salve como `painel-fraude.pbix`.
2. Tire um print de cada página: `painel-fraudes.png` e `painel-brasil.png`.
3. Envie os três arquivos para a pasta `powerbi` do repositório.
4. Me mande os prints: eu reviso o visual e preparo o trecho do README nos dois idiomas.
