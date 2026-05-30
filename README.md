# DockerでPostgreSQLの環境構築

## 目的
DBは基本的なSQLの知識しかないが、postgresを使う業務にアサインされそうなため基本的な知識の習得すること  
5/29にOSS-DB Silverの資格を取得し、実際にDBを立ち上げて動作確認をする  

## いい感じのコマンドや学んだこと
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

- PostgreSQLでIDを作るときは、以下のように作るとベストプラクティス
CREATE TABLE IF NOT EXISTS employees(  
    id INTEGER GENERATED ALWAYS AS IDENTITY PRIMARY KEY,  
    name TEXT,  
);  

- CREATE INDEX idx_テーブル名_列名 ON テーブル名(列名,[列名, 列名,...]) [WHERE 条件];  
インデックスの作成,複数列も選択可能,条件を指定してインデックスを作る列を絞れる  

- \d テーブル名  
テーブルに関する情報を得られる,作成したインデックスについても見れる  

- EXPLAIN ANALYZE SQL文
SQLの実行計画が見れる,処理時間とかインデックスが使用されているかどうかとか  
PostgreSQLはデータ件数が少ないとインデックスを使わない方がコストが低い場合があり、データ件数が少ない場合はSeq Scanになる可能性がある  