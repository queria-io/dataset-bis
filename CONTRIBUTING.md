# ビルドと更新

```bash
git clone https://github.com/queria-io/dataset-shared.git shared
uv sync
scripts/build.sh   # fdl clone → python main.py → fdl commit
```

公開せずに確かめるときは、手元の DuckDB ファイルに作ります。

```bash
uv run python -c "import main; main.fetch()"
uv run dbt build --profiles-dir ci
```

毎週火曜に、BIS の一括ダウンロードの 8 ファイル（圧縮で約 25MB）から全期間を作り直します。1 件でも取得できないときは止まり、公開中のデータが残ります。

## 統計を追加する

1. [一括ダウンロードの一覧](https://data.bis.org/bulkdownload)で名前を確かめ、`pipelines/bis.py` の `TOPICS` に追加する
2. `models/statistics/` の `raw`・`stg`・`mart` にモデルを作り、BIS のコードは `stg` で読める語に変える
3. `tests/` の一覧にテーブルを追加する。`no_null_columns` は、知らないコードが届いたときにビルドを止める
