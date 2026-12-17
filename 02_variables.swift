// 02: 定数・変数と型
// 実行: swift 02_variables.swift
//
// let = 定数（JS の const、C# の readonly に近い）
// var = 変数（JS の let、C# の var）
// 型は推論される。明示するときは「名前: 型」

let name = "Swift"          // String と推論
var count = 1               // Int と推論
count += 1
// name = "Other"           // コンパイルエラー: let は再代入できない

let pi: Double = 3.14159    // 型を明示
let big: Int64 = 1_000_000  // 数値リテラルに _ を入れて読みやすくできる

// 暗黙の型変換はない（JS や C# の int→double のような自動変換もしない）
let total = Double(count) + pi
// let ng = count + pi      // エラー: Int と Double は足せない

print(name, count, total, big)

// タプル（C# の ValueTuple に相当）
let point = (x: 10, y: 20)
print(point.x, point.y)

let (x, y) = point          // 分割代入
print("x=\(x), y=\(y)")
