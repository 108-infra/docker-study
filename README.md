# docker-study

Dockerの基礎を学習し、最終的にAWS ECSへのデプロイを目指すリポジトリです。
terraform-studyで構築したAWSインフラと連携してコンテナ化を実現します。

## 概要

```
Dockerfile作成 → イメージビルド → ECRにpush → ECSで動かす
```

## 構成

```
docker-study/
├── Dockerfile    # イメージの定義
└── index.html    # nginxで配信するコンテンツ
```

## Dockerfileの説明

```dockerfile
FROM nginx:latest        # nginxの公式イメージをベースにする
COPY index.html ...      # カスタムHTMLを配置する
```

## 使い方

### ローカルでの動作確認

```bash
# イメージをビルド
docker build -t my-nginx .

# コンテナを起動
docker run -d -p 8080:80 my-nginx

# ブラウザで確認
# http://localhost:8080
```

### 基本コマンド

```bash
# 起動中のコンテナ確認
docker ps

# コンテナ停止
docker stop <CONTAINER_ID>

# イメージ一覧
docker images

# イメージ削除
docker rmi <IMAGE_ID>
```

## 今後の改善案

- ECRにイメージをpush
- TerraformでECSクラスタを構築
- terraform-studyのEC2をECSに置き換え
- GitHub ActionsでCI/CD（イメージビルド→ECRpush→ECSデプロイ）

## 関連リポジトリ

- [terraform-study](https://github.com/108-infra/terraform-study) - AWSインフラ構築
- [ansible-study](https://github.com/108-infra/ansible-study) - サーバー構成管理
