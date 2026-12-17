// 14: 非同期処理（async / await）
// 実行: swift 14_async.swift
//
// JS / C# の async/await とほぼ同じ書き方。
// ただし Swift では非同期関数の呼び出しに必ず await を書き、Promise / Task<T> のような戻り値型は書かない。

func fetchUser(id: Int) async -> String {
    try? await Task.sleep(for: .milliseconds(300))   // 疑似的な待ち時間
    return "User\(id)"
}

// スクリプトのトップレベルでそのまま await できる
let user = await fetchUser(id: 1)
print(user)

// async let: 複数の処理を並行に開始し、あとでまとめて待つ（Promise.all / Task.WhenAll に近い）
let start = ContinuousClock.now
async let a = fetchUser(id: 2)
async let b = fetchUser(id: 3)
let users = await [a, b]
print(users, "所要時間:", ContinuousClock.now - start)   // 約 0.3 秒（直列なら 0.6 秒）

// TaskGroup: 個数が動的な並行処理
let names = await withTaskGroup(of: String.self) { group in
    for id in 4...6 {
        group.addTask { await fetchUser(id: id) }
    }
    var result: [String] = []
    for await name in group {     // 完了した順に受け取る
        result.append(name)
    }
    return result.sorted()
}
print(names)

// actor: 内部の状態へのアクセスを自動で直列化する型（データ競合を防ぐ）
actor BankAccount {
    private(set) var balance = 0
    func deposit(_ x: Int) { balance += x }
}

let account = BankAccount()
await withTaskGroup(of: Void.self) { group in
    for _ in 1...100 {
        group.addTask { await account.deposit(1) }
    }
}
print("残高:", await account.balance)   // 必ず 100
