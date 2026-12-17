// 11: プロトコルと拡張（extension）
// 実行: swift 11_protocols.swift
//
// protocol = C# / TypeScript の interface に相当。struct や enum も準拠できる。
// extension = 既存の型（標準ライブラリの型も含む）に後からメソッドを追加（C# の拡張メソッド）。

protocol Describable {
    var description: String { get }
    func describe() -> String
}

// プロトコル拡張でデフォルト実装を提供できる
extension Describable {
    func describe() -> String { "<\(description)>" }
}

struct User: Describable {
    let name: String
    var description: String { "User(\(name))" }
}

enum Color: Describable {
    case red, blue
    var description: String { self == .red ? "赤" : "青" }
}

let items: [any Describable] = [User(name: "Alice"), Color.red]
for item in items {
    print(item.describe())
}

// 標準の Int を拡張する
extension Int {
    var isEven: Bool { self % 2 == 0 }
    func times(_ action: () -> Void) {
        for _ in 0..<self { action() }
    }
}
print(4.isEven)
3.times { print("Hi") }

// 標準プロトコルに準拠すると機能が使えるようになる
// Equatable → ==、Comparable → < や sorted()（多くは実装が自動合成される）
struct Version: Comparable {
    let major: Int, minor: Int
    static func < (a: Version, b: Version) -> Bool {
        (a.major, a.minor) < (b.major, b.minor)
    }
}
let vs = [Version(major: 2, minor: 0), Version(major: 1, minor: 5)]
print(vs.sorted().map { "\($0.major).\($0.minor)" })
print(vs[0] == Version(major: 2, minor: 0))   // == は自動合成
