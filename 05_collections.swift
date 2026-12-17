// 05: コレクション（Array / Dictionary / Set）
// 実行: swift 05_collections.swift
//
// どれも値型（struct）。代入や引数渡しでコピーされる点が JS / C# と大きく違う。

// Array（JS の配列、C# の List<T>）
var nums = [3, 1, 2]              // [Int]
nums.append(4)
nums.sort()
print(nums, nums.count, nums[0])

let copy = nums
nums.append(99)
print(copy)                       // [1, 2, 3, 4] ← コピーなので影響を受けない

// Dictionary（JS の Map / オブジェクト、C# の Dictionary<K, V>）
var ages = ["Alice": 30, "Bob": 25]   // [String: Int]
ages["Carol"] = 28
print(ages["Alice"] ?? 0)         // 添字アクセスは Int? を返す
print(ages["Zoe", default: 0])    // デフォルト値付き

for (name, age) in ages.sorted(by: { $0.key < $1.key }) {
    print("\(name): \(age)")
}

// Set（JS の Set、C# の HashSet<T>）
let a: Set = [1, 2, 3]
let b: Set = [2, 3, 4]
print(a.intersection(b).sorted())  // [2, 3]
print(a.union(b).sorted())         // [1, 2, 3, 4]

// 空のコレクションは型を書く
var empty: [String] = []
var emptyDict: [String: Int] = [:]
empty.append("x")
emptyDict["k"] = 1
print(empty.isEmpty, emptyDict.count)
