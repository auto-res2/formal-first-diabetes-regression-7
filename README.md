# formal-first-diabetes-regression-7

ほかの研究のリポジトリを引用して、「そのリポジトリが使用したデータセットを使用する」という主張を、検証する試行。実験の中身は、[formal-first-diabetes-regression-6](https://github.com/auto-res2/formal-first-diabetes-regression-6) と同じ。実験の前に、Lean で宣言する。

研究の指示: 論文「検証される MSE と 3400 の比較：工程ごとの主張と、その判定」が使用したデータセットに線形回帰モデルを当てはめ、テストデータに対する MSE が 3400 を下回るかを調べる

```
C01（メインの claim）: C03〜C10 がすべて成り立ち、検証される MSE < 3400
├─ L01 共通の補題（対象の commit） ─ R01〜R03
├─ C03 データセット X をダウンロードする ─ L01、R04〜R10
├─ C04 データセット X を、関数 F で読み込む ─ L01、R11〜R18
├─ C05 データセット X を、関数 F で分割する ─ L01、R19〜R30
├─ C06 モデル M を、データ D で、関数 F で学習する ─ L01、R31〜R37
├─ C07 モデル M で、データ D を、関数 F で推論する ─ L01、R38〜R44
├─ C08 予測値 P と正解 Y から、評価指標を、関数 F で計算する ─ L01、R45〜R52
├─ C09 計算環境 E を使用する ─ L01、R53〜R62
└─ C10 コードと依存ライブラリ K を使用する ─ L01、R63〜R67
```

## formal-first-diabetes-regression-6 との違い

- データセットの出典を、引用するリポジトリのスキーマの記録と比べる（R04、R05）
  - -6 は、「宣言したデータセットは、Efron らの糖尿病データセットである」を、検証器が無いので、公理に置いていた（-6 の R04）。ここでは、「引用するリポジトリが使用した、この URL とこのチェックサムのデータセット」と言う
  - 定義する言葉は、「データセット X をダウンロードする」のまま。X の値（`C03.value`）に、そのデータセットを使用した claim を含める（リポジトリ、指定する commit、claim の番号、その定義の変数）。指定する commit は、結果が書かれたスキーマがある commit
  - R04: Lean が取り込んだスキーマは、workflow ファイルが、引用するリポジトリの、指定した commit で取り出したものである（公理に置く）
  - R05: 宣言したデータセット（名前、URL、チェックサム、件数、列）は、引用するリポジトリの、指定した commit が使用したデータセットと一致する
    - Lean が、スキーマ（claims.json）を文字列として取り込み、claim の番号で claim を特定して、その claim が真と判定されていることを見て、その変数に入った値を取り出して比べる。判定は、Lean が実行した結果で決める（`native_decide`）
- C の文は、「定義する言葉（変数 = 値）」の形で書く
- 対象の commit は、共通の補題の宣言（`L01.value`）に置く。C03〜C09 の式は、C10 の宣言に依存しない

## 前提

- 引用するリポジトリの記録（スキーマにある定義、値、判定）を、信用する

## 結果

本番は 1 回実行した（[実験の run](https://github.com/auto-res2/formal-first-diabetes-regression-7/actions/runs/46039292802)、[検証の run](https://github.com/auto-res2/formal-first-diabetes-regression-7/actions/runs/46039349236)）。

- 引用の R05 は真。宣言したデータセットは、引用するリポジトリの、指定した commit が使用したデータセットと一致した。C03（データセット X をダウンロードする）も真
- C09（計算環境 E を使用する）は偽。実行した計算機の CPU とカーネルが、宣言と違った（R58）
- `main_claim`: C01 は偽。C09 が偽で、検証される MSE も 3424.26 で、3400 を下回らない
- 77 claims: 真 44、偽 3、公理 18、検証不能 12
- 検証される値は [`formal/lean/Values.lean`](formal/lean/Values.lean)、各 claim の判定の定理は [`formal/lean/Theorems.lean`](formal/lean/Theorems.lean)。どちらも検証の run が生成したもの
- 論文: [`report/report.pdf`](report/report.pdf)（文は、claims の説明の文と、検証の結果から、[`formal/write_report.py`](formal/write_report.py) が機械的に作る）

## 置いてあるもの

- スキーマ: [`formal/claims.json`](formal/claims.json)（共通の記号、宣言、claims の形式化、値の取り方。検証の結果もここに書く）
  - claim 1 つが Lean の命題 1 つで、命題の名前が claim の ID
  - `formal/lean/Spec.lean` は、ここから生成する（commit しない）
- 実験コード: [`src/run_experiment.py`](src/run_experiment.py)（記録を取る処理は持たない）
- artifact への記録: 実験コードの外で行う
  - [`formal/cli.py`](formal/cli.py) の `execute`: データのダウンロード、計算機の計測、実行中のプロセスの計測、言語と依存ライブラリの版の記録（実験のプロセスの外）
  - [`formal/observe/sitecustomize.py`](formal/observe/sitecustomize.py): 宣言された関数の呼び出し（引数、渡されたデータのチェックサム、返した値）の記録（実験のプロセスの中）
- 実行の設定: [`formal/execution.json`](formal/execution.json)
- artifact からの読み取り: [`formal/verifiers.py`](formal/verifiers.py)（artifact の digest を照合し、決められた場所から値を読む）
- 引用するリポジトリの取り出し: [`.github/workflows/verify_claims.yml`](.github/workflows/verify_claims.yml)（宣言が指定するリポジトリを、指定した commit で取り出す。その中のスキーマを、Lean が取り込む）
- 判定: [`formal/parse_claims.py`](formal/parse_claims.py)（読んだ値を Lean の値に直し、claim ごとに、真の定理と偽の定理のどちらが通るかを見る）

## 手順

1. 実行に関するものを commit する（実験コード、依存の固定、実行の設定、記録の処理）
2. その commit を指定して、claims を宣言する
3. GitHub Actions の `run_experiment` で実験を実行する（`sanity` は合成データでの試運転、`full` は本番）
4. GitHub Actions の `verify_claims` で、artifact から値を読み、引用するリポジトリを取り出して、Lean で判定する
