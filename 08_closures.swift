// 08: クロージャと高階関数
// 実行: swift 08_closures.swift
//
// クロージャ = 無名関数（JS のアロー関数、C# のラムダ式）
// 書式: { (引数) -> 戻り値 in 本体 }

let nums = [1, 2, 3, 4, 5]

// 省略なしの書き方
let doubled = nums.map({ (n: Int) -> Int in return n * 2 })

// 型推論・return 省略・$0 で短く書ける
let evens = nums.filter { $0 % 2 == 0 }   // 最後の引数がクロージャなら ( ) の外に書ける（トレイリングクロージャ）
let total = nums.reduce(0) { $0 + $1 }
let total2 = nums.reduce(0, +)            // 演算子も関数として渡せる

print(doubled, evens, total, total2)

// LINQ / メソッドチェーンのように繋げる
let result = nums
    .filter { $0 > 1 }
    .map { "#\($0)" }
    .joined(separator: " ")
print(result)

// 並べ替え
let words = ["banana", "kiwi", "apple"]
print(words.sorted())
print(words.sorted { $0.count < $1.count })

// 関数型の変数
let op: (Int, Int) -> Int = { a, b in a * b }
print(op(3, 4))

// 変数をキャプチャするクロージャ（JS のクロージャと同じ）
func makeCounter() -> () -> Int {
    var count = 0
    return {
        count += 1
        return count
    }
}
let counter = makeCounter()
print(counter(), counter(), counter())    // 1 2 3
