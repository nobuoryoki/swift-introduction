// 03: オプショナル（null 安全）
// 実行: swift 03_optionals.swift
//
// Swift では普通の型に nil は入らない。nil があり得るなら「型?」にする。
// C# の Nullable 参照型（string?）を言語全体で強制したようなもの。

var nickname: String? = nil
// let len = nickname.count        // エラー: 中身を取り出さないと使えない

// ?. （オプショナルチェーン）と ?? は JS / C# と同じ感覚
print(nickname?.count ?? 0)        // 0

nickname = "Tama"

// if let: nil でなければ取り出して使う
if let n = nickname {
    print("ニックネームは \(n)")
}

// Swift 5.7 以降は同名なら省略形が書ける
if let nickname {
    print("文字数: \(nickname.count)")
}

// guard let: 条件を満たさなければ早期 return（ガード節）
func greet(_ name: String?) {
    guard let name else {
        print("名前がありません")
        return
    }
    print("こんにちは、\(name)")   // ここ以降 name は String として使える
}
greet(nil)
greet("Mike")

// 文字列 → 数値の変換は失敗し得るのでオプショナルが返る
let num = Int("42")      // Int?
let bad = Int("abc")     // nil
print(num ?? -1, bad ?? -1)

// ! は強制アンラップ。nil ならクラッシュするので確実なときだけ
print(num!)
