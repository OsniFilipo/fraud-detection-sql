# 💳 Card Fraud Detection with SQL and Python | Detecção de fraude em cartão com SQL e Python

[English](#english) | [Português](#português)

## English

A fraud team cannot review every purchase. So the question in this project is: **if the team can check only 200 purchases, which ones should it choose?**

I analyzed **283,726 real purchases** in SQL, trained a model in Python, and compared card fraud rates in **Brazil and Europe**.

**Tools:** SQL (SQLite), Python, Pandas, Scikit-learn, Matplotlib and Jupyter Notebook

### 🔍 Answer

**With 200 alerts, the model found 151 of the 201 frauds on the test day (75%).** A simple rule needed 10,963 alerts to find 66.

| Strategy | Alerts | Frauds found | Share of frauds | Alerts that were fraud | Share of losses |
|---|---|---|---|---|---|
| Simple rule | 10,963 | 66 | 33% | 0.6% | 10% |
| Model | 100 | 95 | 47% | 95% | 31% |
| **Model** | **200** | **151** | **75%** | **76%** | **57%** |
| Model | 500 | 168 | 84% | 34% | 64% |
| Model | 1,000 | 174 | 87% | 17% | 68% |

![Frauds found by number of alerts](images/fraudes_por_alertas.png)

**The goal changes the answer:** when purchases are ranked by expected loss (risk × amount), the same 200 alerts find fewer frauds (31%) but cover more money (64%).

### 🗄️ What the SQL analysis showed

- **Fraud is rare:** 473 cases, or 0.167% of purchases.
- **Small frauds are common, large ones are costly:** 36% of frauds are for 1.00 or less and cause almost no losses. Those above 500 are 7% of cases and 52% of the money lost.
- **Some amounts repeat:** 1.00 appears in 22% of frauds, and 8% of the purchases of 99.99 are fraud.

![Fraud by amount](images/fraude_por_valor.png)

The nine queries are in the [`sql`](sql) folder. They use CTEs, `CASE` and window functions such as `NTILE` and `LAG`.

### 🌎 Brazil and Europe

| Card fraud in 2024 | Brazil | Europe | Difference |
|---|---|---|---|
| Per 100,000 purchases | 34.6 | 15.0 | 2.3 times |
| Per 10,000 spent | 9.6 | 3.3 | 2.9 times |

- **Card fraud fell in Brazil:** from 55 per 100,000 purchases in 2022 to 35 in 2024, and stayed stable through the third quarter of 2025.
- **With Pix, money rarely comes back:** in 2025, only 9% of the value of accepted fraud claims was returned.

![Brazil and Europe](images/brasil_x_europa.png)

### 🧪 How I did it

1. I removed 1,081 duplicate rows and loaded the data into a SQLite database.
2. I explored the frauds with SQL and created a simple rule to use as a baseline.
3. I compared two models using only day one, and Random Forest did better than Logistic Regression.
4. I tested the chosen model on day two, which it had never seen.

I did not use accuracy: a model that never flags anything would be right 99.8% of the time and find no fraud.

### ⚠️ Limitations

- The purchases are from two days in September 2013, made by European cardholders. A real model would need constant updates.
- Most columns are anonymous, so it is not possible to explain why a purchase was flagged.
- Hours are counted from the first purchase, not from midnight.
- I created the simple rule after looking at both days, so its result is, if anything, optimistic.
- The rates for Brazil and Europe come from different institutions, which may count fraud differently. The gap is an indication, not an exact measure.
- The Brazilian comparison uses summary rates. I found no public purchase-level data for Brazil.

### ▶️ How to run

```bash
pip install -r requirements.txt
python preparar_dados.py
jupyter notebook
```

The script downloads the purchases (about 100 MB) and creates the database. Then open the notebooks in order: `1_analise_sql`, `2_modelo` and `3_brasil_x_europa`.

---

## Português

Uma equipe antifraude não consegue revisar todas as compras. Por isso, a pergunta deste projeto é: **se a equipe só puder checar 200 compras, quais deve escolher?**

Analisei **283.726 compras reais** em SQL, treinei um modelo em Python e comparei a taxa de fraude em cartão no **Brasil e na Europa**.

**Ferramentas:** SQL (SQLite), Python, Pandas, Scikit-learn, Matplotlib e Jupyter Notebook

### 🔍 Resposta

**Com 200 alertas, o modelo achou 151 das 201 fraudes do dia de teste (75%).** Uma regra simples precisou de 10.963 alertas para achar 66.

| Estratégia | Alertas | Fraudes achadas | Parte das fraudes | Alertas que eram fraude | Parte do prejuízo |
|---|---|---|---|---|---|
| Regra simples | 10.963 | 66 | 33% | 0,6% | 10% |
| Modelo | 100 | 95 | 47% | 95% | 31% |
| **Modelo** | **200** | **151** | **75%** | **76%** | **57%** |
| Modelo | 500 | 168 | 84% | 34% | 64% |
| Modelo | 1.000 | 174 | 87% | 17% | 68% |

O gráfico está na [versão em inglês](#-answer), com textos nos dois idiomas.

**A meta muda a resposta:** ordenando as compras pelo prejuízo esperado (risco × valor), os mesmos 200 alertas acham menos fraudes (31%), mas cobrem mais dinheiro (64%).

### 🗄️ O que a análise em SQL mostrou

- **Fraude é rara:** 473 casos, ou 0,167% das compras.
- **As pequenas são comuns, as grandes custam caro:** 36% das fraudes são de até 1,00 e quase não dão prejuízo. As acima de 500 são 7% dos casos e 52% do dinheiro perdido.
- **Alguns valores se repetem:** 1,00 aparece em 22% das fraudes, e 8% das compras de 99,99 são fraude.

As nove consultas estão na pasta [`sql`](sql). Elas usam CTEs, `CASE` e funções de janela, como `NTILE` e `LAG`.

### 🌎 Brasil e Europa

| Fraude em cartão em 2024 | Brasil | Europa | Diferença |
|---|---|---|---|
| A cada 100 mil compras | 34,6 | 15,0 | 2,3 vezes |
| A cada 10 mil gastos | 9,6 | 3,3 | 2,9 vezes |

- **A fraude em cartão caiu no Brasil:** de 55 a cada 100 mil compras em 2022 para 35 em 2024, e ficou estável até o terceiro trimestre de 2025.
- **No Pix, o dinheiro raramente volta:** em 2025, só 9% do valor das contestações de fraude aceitas foi devolvido.

![Fraude em cartão no Brasil](images/cartao_brasil.png)

### 🧪 Como fiz

1. Removi 1.081 linhas repetidas e coloquei os dados em um banco SQLite.
2. Explorei as fraudes com SQL e criei uma regra simples para servir de comparação.
3. Comparei dois modelos usando só o primeiro dia, e o Random Forest foi melhor que a Regressão Logística.
4. Testei o modelo escolhido no segundo dia, que ele nunca tinha visto.

Não usei a acurácia: um modelo que nunca marca nada acertaria 99,8% das vezes sem achar nenhuma fraude.

### ⚠️ Limites da análise

- As compras são de dois dias de setembro de 2013, feitas com cartões europeus. Um modelo real precisaria de atualização constante.
- A maioria das colunas é anônima, por isso não dá para explicar por que uma compra foi marcada.
- A hora é contada a partir da primeira compra, e não da meia-noite.
- Criei a regra simples depois de olhar os dois dias, então o resultado dela é até otimista.
- As taxas do Brasil e da Europa vêm de instituições diferentes, que podem contar fraude de formas diferentes. A diferença é um indício, não uma medida exata.
- A comparação com o Brasil usa taxas resumidas. Não encontrei dados públicos brasileiros compra por compra.

### ▶️ Como rodar

```bash
pip install -r requirements.txt
python preparar_dados.py
jupyter notebook
```

O script baixa as compras (cerca de 100 MB) e cria o banco. Depois, abra os notebooks em ordem: `1_analise_sql`, `2_modelo` e `3_brasil_x_europa`.

---

## 📚 Data sources | Fontes dos dados

- **Purchases | Compras:** [Credit Card Fraud Detection](https://www.kaggle.com/datasets/mlg-ulb/creditcardfraud), Machine Learning Group, Université Libre de Bruxelles (ULB).
- **Cards in Brazil | Cartões no Brasil:** [Abecs, Monitor Fraudes, 3T25](https://abecs.org.br/storage/sector_balances/24/01KH6F7ASSZ4ST9T6R0515EC2E.pdf).
- **Cards in Europe | Cartões na Europa:** [EBA and ECB, Report on Payment Fraud, December 2025](https://www.eba.europa.eu/sites/default/files/2025-12/1709846a-84d9-47cf-86a0-b155efb34d66/EBA%20and%20ECB%20Report%20on%20Payment%20Fraud.pdf).
- **Pix:** [Banco Central do Brasil, dados abertos do Pix](https://dadosabertos.bcb.gov.br/dataset/pix). Yearly totals taken from pages that republish this data | Totais anuais obtidos em páginas que republicam esses dados: [Vini Ensina](https://viniensina.com.br/golpe-do-pix), [AbacatePay](https://abacatepay.com/pesquisa/med-pix-em-numeros).

## 👤 Contact | Contato

**Osni Filipo** | [LinkedIn](https://www.linkedin.com/in/osni-filipo/) | [GitHub](https://github.com/OsniFilipo)
