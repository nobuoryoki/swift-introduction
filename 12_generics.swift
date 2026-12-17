// 12: ジェネリクス
// 実行: swift 12_generics.swift
//
// C# / TypeScript のジェネリクスとほぼ同じ感覚。制約は <T: プロトコル> や where で書く。

func swapPair<T>(_ a: T, _ b: T) -> (T, T) {
    (b, a)
}
print(swapPair(1, 2))
print(swapPair("x", "y"))

// 型制約（C# の where T : IComparable<T>）
func largest<T: Comparable>(_ xs: [T]) -> T? {
    var result = xs.first
    for x in xs where x > result! {
        result = x
    }
    return result
}
print(largest([3, 7, 2]) ?? 0)
print(largest(["pear", "apple"]) ?? "")

// ジェネリックな型
struct Stack<Element> {
    private var items: [Element] = []
    mutating func push(_ x: Element) { items.append(x) }
    mutating func pop() -> Element? { items.popLast() }
    var isEmpty: Bool { items.isEmpty }
}

var stack = Stack<String>()
stack.push("a")
stack.push("b")
while let top = stack.pop() {     // nil になるまで繰り返す
    print(top)
}

// some: 「具体的な型は隠すが、ある 1 つの型」を返す（不透明型）
func makeNumbers() -> some Collection<Int> {
    [1, 2, 3]
}
print(makeNumbers().count)
