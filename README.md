# Terraform Playground with LocalStack

Terraform の構文とディレクトリ構成に慣れるための学習用ひな形です。
AWS リソースはまだ定義していないので、ここから自分で追加できます。

## 前提

- Docker / Docker Compose
- Terraform

## ディレクトリ構成

```text
.
|-- docker-compose.yml
|-- Makefile
|-- environments
|   `-- local
|       |-- backend.tf
|       |-- locals.tf
|       |-- main.tf
|       |-- outputs.tf
|       |-- providers.tf
|       |-- terraform.tfvars.example
|       `-- variables.tf
`-- modules
    `-- sample
        `-- README.md
```

## 学習の考え方

- `environments/local`: 実行エントリポイント。provider、backend、module 呼び出しを書く場所
- `modules/`: 再利用単位。自分で module を切り出す練習用
- `terraform.tfvars.example`: 変数注入の練習用

## 使い方

1. LocalStack を起動する

   ```bash
   make up
   ```

2. Terraform を初期化する

   ```bash
   make init
   ```

3. 構文確認や plan を実行する

   ```bash
   make fmt
   make validate
   make plan
   ```

4. リソースを書いたあとに apply する

   ```bash
   make apply
   ```

## 実装を始める場所

- まずは [environments/local/main.tf](/Users/masayuki/work/terraform-playground/environments/local/main.tf) に直接 resource を書く
- 慣れてきたら `modules/sample` を複製して module 化する
- 複数環境を試したくなったら `environments/dev` や `environments/stg` を追加する

## LocalStack 向け補足

- AWS provider は LocalStack 用 endpoint を参照する設定済みです
- 認証情報はダミー値 `test / test` を利用します
- state は学習しやすいようにローカル保存です

