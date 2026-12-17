// 09: 構造体とクラス（値型と参照型）
// 実行: swift 09_struct_class.swift
//
// struct = 値型（代入でコピー）。C# の struct と同じだが、Swift では struct が主役。
// class  = 参照型（代入で同じインスタンスを共有）。継承できる。

struct Point {
    var x: Int
    var y: Int                    // メンバーごとのイニシャライザが自動生成される

    // 計算プロパティ（C# のゲッターのみプロパティ）
    var length: Double { Double(x * x + y * y).squareRoot() }

    // 自身を書き換えるメソッドには mutating が必要
    mutating func moveBy(dx: Int, dy: Int) {
        x += dx
        y += dy
    }
}

var p1 = Point(x: 3, y: 4)
var p2 = p1                       // コピー
p2.moveBy(dx: 1, dy: 1)
print(p1, p2, p1.length)          // p1 は変わらない

class Animal {
    let name: String
    init(name: String) {          // クラスはイニシャライザを自分で書く
        self.name = name
    }
    func speak() -> String { "..." }
}

class Dog: Animal {               // 継承
    override func speak() -> String { "\(name): ワン" }   // override は必須
}

let d1 = Dog(name: "Pochi")       // new は不要
let d2 = d1                       // 同じインスタンスを指す
print(d1.speak())
print(d1 === d2)                  // === は参照の同一性（true）

// let で宣言したクラスの変数でも、var プロパティは書き換え可能（参照先は固定）
class Counter { var value = 0 }
let c = Counter()
c.value += 1
print(c.value)
