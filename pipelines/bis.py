"""BIS Data Portal の一括ダウンロードから、TOPICS に挙げた統計の全期間を取得する。

1 件でも失敗したら例外で止める。公開中のバージョンはそのまま残る。
"""

import io
import logging
import shutil
import urllib.request
import zipfile
from pathlib import Path

logger = logging.getLogger("pipelines")

URL = "https://data.bis.org/static/bulk/WS_{}_csv_flat.zip"
USER_AGENT = "dataset-bis (+https://github.com/queria-io/dataset-bis)"

TOPICS = [
    "CBPOL",  # 政策金利
    "XRU",  # 対米ドルの為替レート
    "EER",  # 実効為替レート
    "SPP",  # 住宅価格
    "LONG_CPI",  # 消費者物価
    "TC",  # 与信の総額
    "CREDIT_GAP",  # 与信の対 GDP 比のギャップ
    "DSR",  # 債務の返済負担の割合
]


def fetch(topic: str, out: Path) -> None:
    request = urllib.request.Request(URL.format(topic), headers={"User-Agent": USER_AGENT})
    with urllib.request.urlopen(request, timeout=300) as response:
        body = response.read()
    with zipfile.ZipFile(io.BytesIO(body)) as archive:
        archive.extract(f"WS_{topic}_csv_flat.csv", out)
    logger.info(f"bis: {topic} {len(body)} bytes")


def run(out: Path) -> None:
    # 前回のファイルが混ざらないように、毎回空にしてから取得する
    shutil.rmtree(out, ignore_errors=True)
    out.mkdir()
    for topic in TOPICS:
        fetch(topic, out)
