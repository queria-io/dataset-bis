# 国際決済銀行（BIS）の統計

[BIS Data Portal](https://data.bis.org/) の統計のうち、政策金利・為替・住宅価格・物価・与信など 8 つを、国を並べて集計できるテーブルにしたデータセットです。

| テーブル | 内容 |
| --- | --- |
| `statistics.policy_rates` | 政策金利 |
| `statistics.us_dollar_exchange_rates` | 対米ドルの為替レート |
| `statistics.effective_exchange_rates` | 実効為替レート |
| `statistics.residential_property_prices` | 住宅価格 |
| `statistics.consumer_prices` | 消費者物価 |
| `statistics.total_credit` | 与信の総額 |
| `statistics.credit_to_gdp_gaps` | 与信の対 GDP 比のギャップ |
| `statistics.debt_service_ratios` | 債務の返済負担の割合 |
| `statistics.policy_rate_definitions` | 政策金利の定義 |

## 使い方

各国の最新の政策金利:

```sql
SELECT area_name, max(period_start) AS date, max_by(value, period_start) AS rate
FROM bis.statistics.policy_rates
WHERE frequency = 'daily'
GROUP BY area_name
HAVING max(period_start) > current_date - 90
ORDER BY rate DESC;
```

国の行だけに `iso2_code`（ISO 3166-1 の 2 文字コード）が入ります。ほかのデータセットと国で結合するときに使います。ユーロ圏は `area_code` が `XM` です。

## 読むときの注意

- 為替レートは、通貨の単位を切り下げた時期の前後で値がつながらない国があります（ベネズエラ・ジンバブエなど）
- 消費者物価のうち、インドの 2012 年 12 月までの値は卸売物価指数です
- 住宅価格は、対象の住宅や地域が国と時期で違います。水準ではなく伸び率で比べます

くわしくは各テーブルの説明にあります。

## 出典と利用条件

- 出典: Bank for International Settlements, BIS Data Portal。引用するときは、統計の名前と URL、参照した日を書きます
- 利用条件は [BIS の利用条件](https://data.bis.org/help/legal)に従います。BIS の統計を商用の製品に含めるときは、それを理由に利用者へ追加の料金を求められません
- 値と英語の名前は BIS が公表したものを変えずに収録しています。日本語の題名と説明は BIS の公式の翻訳ではありません

## ライセンス

このリポジトリのコードのライセンスは [MIT](LICENSE.md) です。データには適用されません。データの利用条件は、出典の説明を確認してください。
