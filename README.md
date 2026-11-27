# formal-first-diabetes-regression-7

論文を引用して、「その論文が使用したデータセットを使用する」という主張を、検証する試行。実験の中身は、[formal-first-diabetes-regression-6](https://github.com/auto-res2/formal-first-diabetes-regression-6) と同じ。実験の前に、Lean で宣言する。

研究の指示: 論文「検証される MSE と 3400 の比較：工程ごとの主張と、その判定」が使用したデータセットに線形回帰モデルを当てはめ、テストデータに対する MSE が 3400 を下回るかを調べる

```
C01（メインの claim）: C03〜C10 がすべて成り立ち、検証される MSE < 3400
├─ L01 共通の補題（対象の commit） ─ R01〜R03
├─ C03 論文 A が使用したデータセット X をダウンロードする ─ L01、R04〜R12
├─ C04 データセット X を、関数 F で読み込む ─ L01、R13〜R20
├─ C05 データセット X を、関数 F で分割する ─ L01、R21〜R32
├─ C06 モデル M を、データ D で、関数 F で学習する ─ L01、R33〜R39
├─ C07 モデル M で、データ D を、関数 F で推論する ─ L01、R40〜R46
├─ C08 予測値 P と正解 Y から、評価指標を、関数 F で計算する ─ L01、R47〜R54
├─ C09 計算環境 E を使用する ─ L01、R55〜R64
└─ C10 コードと依存ライブラリ K を使用する ─ L01、R65〜R69
```

## formal-first-diabetes-regression-6 との違い

- データセットの出典を、引用する論文のリポジトリの記録と比べる（R04〜R07）
  - -6 は、「宣言したデータセットは、Efron らの糖尿病データセットである」を、検証器が無いので、公理に置いていた
  - 引用する論文は、-6 の論文。題名、リポジトリ、commit を宣言する（`C03.paper`）
  - R04: 引用する値は、引用する論文のリポジトリの、その commit から読み取った値である（公理に置く）
  - R05: 引用する論文の題名は、宣言した題名と一致する
  - R06: 宣言したデータセットは、引用する論文が、本番で実際にダウンロードしたデータセットと一致する
  - R07: 引用する論文で、読み込みの関数に渡されたファイルのチェックサムは、引用する論文がダウンロードしたファイルのチェックサムと一致する
- 対象の commit は、共通の補題の宣言（`L01.value`）に置く。C03〜C09 の式は、C10 の宣言に依存しない

## 置いてあるもの

- スキーマ: [`formal/claims.json`](formal/claims.json)（共通の記号、宣言、claims の形式化、値の取り方。検証の結果もここに書く）
  - claim 1 つが Lean の命題 1 つで、命題の名前が claim の ID
  - `formal/lean/Spec.lean` は、ここから生成する（commit しない）
- 実験コード: [`src/run_experiment.py`](src/run_experiment.py)（記録を取る処理は持たない）
- artifact への記録: 実験コードの外で行う
  - [`formal/cli.py`](formal/cli.py) の `execute`: データのダウンロード、計算機の計測、実行中のプロセスの計測、言語と依存ライブラリの版の記録（実験のプロセスの外）
  - [`formal/observe/sitecustomize.py`](formal/observe/sitecustomize.py): 宣言された関数の呼び出し（引数、渡されたデータのチェックサム、返した値）の記録（実験のプロセスの中）
- 実行の設定: [`formal/execution.json`](formal/execution.json)
- 値の読み取り: [`formal/verifiers.py`](formal/verifiers.py)
  - artifact からの読み取り（artifact の digest を照合し、決められた場所から値を読む）
  - 引用する論文からの読み取り（引用する論文のリポジトリの、宣言した commit にある、論文とスキーマから読む）
- 判定: [`formal/parse_claims.py`](formal/parse_claims.py)（読んだ値を Lean の値に直し、claim ごとに、真の定理と偽の定理のどちらが通るかを見る）

## 手順

1. 実行に関するものを commit する（実験コード、依存の固定、実行の設定、記録の処理）
2. その commit を指定して、claims を宣言する
3. GitHub Actions の `run_experiment` で実験を実行する（`sanity` は合成データでの試運転、`full` は本番）
4. GitHub Actions の `verify_claims` で、artifact と引用する論文から値を読み、Lean で判定する
