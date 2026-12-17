// 04: 文字列
// 実行: swift 04_strings.swift
//
// 文字列補間は \( ) を使う（JS の `${}`、C# の $"{}" に相当）

let lang = "Swift"
let version = 6
print("\(lang) \(version) を学ぶ")
print("計算もできる: \(version * 2)")

// 複数行文字列は """ で囲む
let text = """
    1行目
    2行目
    """
print(text)

// String は値型。代入するとコピーされる
var a = "abc"
let b = a
a += "def"
print(a, b)                       // abcdef abc

// よく使う操作
let s = "Hello, Swift"
print(s.count)                    // 文字数（Unicode の書記素単位）
print(s.uppercased())
print(s.hasPrefix("Hello"))       // true
print(s.contains("Swift"))        // true
print(s.split(separator: ", "))   // ["Hello", "Swift"]
print(["a", "b", "c"].joined(separator: "/"))

// 文字単位で数えるので絵文字や結合文字も 1 文字
print("👨‍👩‍👧".count)                 // 1 （JS の length だと 8）

// s[0] のような整数添字は使えない。String.Index を使う
print(s.first!, s.last!)
print(s.prefix(5))                // Hello
