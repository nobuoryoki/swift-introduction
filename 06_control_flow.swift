// 06: 制御構文
// 実行: swift 06_control_flow.swift
//
// 条件式の ( ) は不要、{ } は必須。条件は Bool のみ（0 や "" は偽にならない）

func grade(_ score: Int) -> String {
    if score >= 80 {
        return "A"
    } else if score >= 60 {
        return "B"
    } else {
        return "C"
    }
}
print(grade(78))

// C 形式の for(;;) はない。範囲（Range）を使う
for i in 0..<3 { print("0..<3:", i) }     // 0, 1, 2（終端を含まない）
for i in 1...3 { print("1...3:", i) }     // 1, 2, 3（終端を含む）
for i in stride(from: 10, to: 0, by: -4) { print("stride:", i) }

for (index, fruit) in ["apple", "banana"].enumerated() {
    print(index, fruit)
}

var n = 3
while n > 0 {
    n -= 1
}

// if や switch は「式」としても使える（Swift 5.9+）
func passFail(_ score: Int) -> String {
    let label = if score >= 60 { "合格" } else { "不合格" }
    return label
}
print(passFail(78))

// switch: break 不要（フォールスルーしない）、すべてのケースを網羅する必要がある
// 範囲・タプル・条件（where）でマッチできる
func locate(_ point: (Int, Int)) -> String {
    switch point {
    case (0, 0):
        return "原点"
    case (_, 0):
        return "x 軸上"
    case (let x, let y) where x == y:
        return "対角線上 \(x)"
    default:
        return "その他"
    }
}
print(locate((0, 0)), locate((2, 0)), locate((3, 3)), locate((1, 2)))

func rank(_ score: Int) -> String {
    switch score {
    case 90...100: "優"
    case 70..<90:  "良"
    default:       "可"
    }
}
print(rank(95), rank(78), rank(40))
