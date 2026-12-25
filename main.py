"""国際決済銀行（BIS）の統計のデータパイプライン。

1. bis: BIS Data Portal の一括ダウンロードから CSV を取得する
2. dbt: dbt ビルド
"""

import logging
from pathlib import Path

from dbt.cli.main import dbtRunner

from pipelines import bis

logging.basicConfig(level=logging.INFO, format="%(message)s")


def fetch():
    bis.run(Path("data"))


def dbt_build():
    dbt = dbtRunner()
    for command in (["deps"], ["build"], ["docs", "generate"]):
        if not dbt.invoke(command).success:
            raise SystemExit(f"dbt {' '.join(command)} failed")


if __name__ == "__main__":
    fetch()
    dbt_build()
