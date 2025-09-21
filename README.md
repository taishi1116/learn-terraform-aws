# このリポジトリについて

Terraformの個人学習リポジトリ

## ディレクトリ構造

AWS,GCPなどの文献をもとに下記とする
基本的にmoduleで各種サービスを定義して、environmentsディレクトリで各種モジュールを呼び出す形とする

```
terraform-infrastructure/
├── environments/           # 環境別設定
│   ├── sandbox/
│   │   ├── backend.tf      # Backend設定
│   │   ├── main.tf         # メインの設定（モジュール呼び出し）
│   │   ├── variables.tf    # 変数定義
│   │   ├── outputs.tf      # 出力定義
│   │   └── terraform.tfvars # 環境固有の変数値
│   ├── stg/
│   │   ├── backend.tf
│   │   ├── main.tf
│   │   ├── variables.tf
│   │   ├── outputs.tf
│   │   └── terraform.tfvars
│   └── prd/
│       ├── backend.tf
│       ├── main.tf
│       ├── variables.tf
│       ├── outputs.tf
│       └── terraform.tfvars
├── modules/                # 再利用可能なモジュール
│   ├── networking/
│   │   ├── main.tf        # VPC、サブネット等の定義
│   │   ├── variables.tf   # モジュール変数
│   │   ├── outputs.tf     # モジュール出力
│   │   └── README.md      # モジュールドキュメント
│   ├── compute/
│   │   ├── main.tf        # EC2、ECS等の定義
│   │   ├── variables.tf
│   │   ├── outputs.tf
│   │   └── README.md
│   ├── storage/
│   │   ├── main.tf        # S3、EBS等の定義
│   │   ├── variables.tf
│   │   ├── outputs.tf
│   │   └── README.md
│   ├── database/
│   │   ├── main.tf        # RDS、DynamoDB等の定義
│   │   ├── variables.tf
│   │   ├── outputs.tf
│   │   └── README.md
│   └── security/
│       ├── main.tf        # Security Groups、IAM等の定義
│       ├── variables.tf
│       ├── outputs.tf
│       └── README.md
├── global/                 # グローバルリソース（全環境共通）
│   ├── iam/
│   │   ├── main.tf
│   │   ├── variables.tf
│   │   └── outputs.tf
│   ├── route53/
│   │   ├── main.tf
│   │   ├── variables.tf
│   │   └── outputs.tf
│   └── cloudtrail/
│       ├── main.tf
│       ├── variables.tf
│       └── outputs.tf
├── .gitignore
├── README.md
└── CONTRIBUTING.md        # コントリビューションガイド
```
