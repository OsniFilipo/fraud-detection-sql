"""Cria o banco de dados SQLite data/fraude.db a partir da base pública.
Creates the SQLite database data/fraude.db from the public dataset.

Fonte / Source: https://www.kaggle.com/datasets/mlg-ulb/creditcardfraud
Se data/creditcard.csv não existir, o script baixa uma cópia pública no GitHub.
If data/creditcard.csv does not exist, the script downloads a public copy from GitHub.
"""
import os
import sqlite3
import urllib.request

import pandas as pd

CSV = 'data/creditcard.csv'
BANCO = 'data/fraude.db'
COPIA = ('https://raw.githubusercontent.com/nsethi31/'
         'Kaggle-Data-Credit-Card-Fraud-Detection/master/creditcard.csv')

os.makedirs('data', exist_ok=True)
if not os.path.exists(CSV):
    print('Baixando / Downloading (100 MB)...')
    urllib.request.urlretrieve(COPIA, CSV)

df = pd.read_csv(CSV)
assert len(df) == 284807 and df['Class'].sum() == 492, 'Base incompleta / Incomplete dataset'

repetidas = df.duplicated().sum()
df = df.drop_duplicates().reset_index(drop=True)
df = df.rename(columns={'Time': 'segundo', 'Amount': 'valor', 'Class': 'fraude'})
df.columns = [c.lower() for c in df.columns]
df.insert(0, 'id', df.index + 1)
df.insert(2, 'dia', (df['segundo'] // 86400 + 1).astype(int))
df.insert(3, 'hora', (df['segundo'] // 3600 % 24).astype(int))
df['segundo'] = df['segundo'].astype(int)

with sqlite3.connect(BANCO) as con:
    df.to_sql('transacoes', con, if_exists='replace', index=False)
    # Dados públicos do Brasil e da Europa (fontes no README)
    for tabela in ['cartao_brasil', 'cartao_europa_2024', 'pix_med']:
        pd.read_csv(f'data/{tabela}.csv').to_sql(tabela, con, if_exists='replace', index=False)
    con.execute('CREATE INDEX idx_dia_hora ON transacoes (dia, hora)')
print(f'{repetidas} linhas repetidas removidas | {len(df)} compras em {BANCO}')
