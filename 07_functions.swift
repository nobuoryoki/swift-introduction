// 07: 関数
// 実行: swift 07_functions.swift
//
// func 名前(引数ラベル 引数名: 型) -> 戻り値の型

func add(a: Int, b: Int) -> Int {
    a + b                         // 本体が 1 式なら return は省略可
}
print(add(a: 1, b: 2))            // 呼び出し時に引数ラベルを書くのが基本

// _ でラベルを省略、別名で「外部ラベル」と「内部名」を分けられる
func square(_ x: Int) -> Int { x * x }
func move(from start: Int, to end: Int) -> Int { end - start }
print(square(4))
print(move(from: 3, to: 10))      // 呼び出し側が英文のように読める

// デフォルト引数
func greet(_ name: String, greeting: String = "Hello") {
    print("\(greeting), \(name)!")
}
greet("Swift")
greet("Swift", greeting: "Hi")

// 複数の値をタプルで返す
func minMax(_ xs: [Int]) -> (min: Int, max: Int)? {
    guard let lo = xs.min(), let hi = xs.max() else { return nil }
    return (lo, hi)
}
if let r = minMax([5, 2, 9]) {
    print(r.min, r.max)
}

// 可変長引数
func sum(_ xs: Int...) -> Int { xs.reduce(0, +) }
print(sum(1, 2, 3))

// inout: 引数を書き換える（C# の ref に相当）。呼び出し側で & を付ける
func double(_ x: inout Int) { x *= 2 }
var v = 5
double(&v)
print(v)                          // 10
