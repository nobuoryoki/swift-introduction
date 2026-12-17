// 10: 列挙型（enum）
// 実行: swift 10_enums.swift
//
// Swift の enum は C# の enum より強力で、値を持たせたり（関連値）メソッドを持たせたりできる。
// TypeScript の判別可能なユニオン型に近い。

enum Direction {
    case north, south, east, west

    var opposite: Direction {
        switch self {
        case .north: .south
        case .south: .north
        case .east:  .west
        case .west:  .east
        }
    }
}

var dir = Direction.north
dir = .east                       // 型が分かっていれば .east と省略できる
print(dir, dir.opposite)

// Raw 値（整数や文字列と対応付ける）
enum Status: Int {
    case active = 1, inactive = 0
}
print(Status.active.rawValue)        // 1
print(Status(rawValue: 0) as Any)    // Optional(inactive)

// 関連値: ケースごとに異なるデータを持てる
enum Shape {
    case circle(radius: Double)
    case rect(width: Double, height: Double)
}

func area(_ s: Shape) -> Double {
    switch s {                        // 全ケースを網羅しないとコンパイルエラー
    case .circle(let r):
        return .pi * r * r
    case let .rect(w, h):
        return w * h
    }
}

let shapes: [Shape] = [.circle(radius: 1), .rect(width: 2, height: 3)]
for s in shapes {
    print(s, area(s))
}

// CaseIterable で全ケースを列挙
enum Season: CaseIterable { case spring, summer, autumn, winter }
print(Season.allCases)
