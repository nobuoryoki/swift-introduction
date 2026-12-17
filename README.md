# Swift 入門サンプル集

JavaScript や C# などの経験がある人向けの、Swift の小さなサンプルプログラム集です。
各ファイルは単独で実行でき、コメントで他言語との違いを説明しています。

## 実行方法

```bash
swift 01_hello.swift
```

すべてを順に実行する場合:

```bash
./run_all.sh
```

Swift 6 系（Xcode 16 以降、または swift.org のツールチェーン）で動作を確認しています。

## 目次

| ファイル | 内容 | 他言語との主な違い |
| --- | --- | --- |
| [01_hello.swift](01_hello.swift) | Hello, World / print | main 関数・セミコロン不要 |
| [02_variables.swift](02_variables.swift) | let / var、型推論、タプル | 暗黙の型変換がない |
| [03_optionals.swift](03_optionals.swift) | オプショナル、if let / guard let | nil は `型?` にしか入らない |
| [04_strings.swift](04_strings.swift) | 文字列補間、文字列操作 | 値型、整数添字なし、書記素単位で数える |
| [05_collections.swift](05_collections.swift) | Array / Dictionary / Set | コレクションも値型（コピーされる） |
| [06_control_flow.swift](06_control_flow.swift) | if / for-in / 範囲 / switch | C 形式 for なし、switch はパターンマッチ |
| [07_functions.swift](07_functions.swift) | 引数ラベル、デフォルト引数、inout | 呼び出し時に引数ラベルを書く |
| [08_closures.swift](08_closures.swift) | クロージャ、map / filter / reduce | トレイリングクロージャ、`$0` |
| [09_struct_class.swift](09_struct_class.swift) | struct と class | struct が主役、`mutating` |
| [10_enums.swift](10_enums.swift) | enum、関連値 | ケースごとにデータを持てる |
| [11_protocols.swift](11_protocols.swift) | protocol と extension | struct / enum も準拠、デフォルト実装 |
| [12_generics.swift](12_generics.swift) | ジェネリック関数・型 | `some` による不透明型 |
| [13_errors.swift](13_errors.swift) | throws / try / do-catch / defer | 呼び出し側に `try` が必須 |
| [14_async.swift](14_async.swift) | async / await、async let、actor | 戻り値に Task/Promise 型を書かない |
