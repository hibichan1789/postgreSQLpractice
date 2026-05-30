# DockerでPostgreSQLの環境構築

DBは基本的なSQLの知識しかないが、postgresを使う業務にアサインされそうなため基本的な知識の習得することが目的　　

## いい感じのコマンド
- docker compose config  
docker-compose.yml の構文の確認ができる   
.envファイルの環境変数が埋め込まれた状態のdocker-compose.ymlファイルの構文が確認できる  

- docker compose up -d  
デタッチモードでの起動、バックグラウンドで動かす  

- docker compose exec {サービス名} bash  
docker composeで起動しているコンテナのサービスに入れる  
- exit  
抜けれる  

- Macでバックスラッシュを打ち込むには option + ¥  

- psql -U ユーザ名 DB名  
これでDBに接続できる  
- \q  
これで接続を切れる  

- \i マウントしたSQLファイルのパス   
SQLファイルを実行できる  