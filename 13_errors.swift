// 13: エラー処理
// 実行: swift 13_errors.swift
//
// throw / do-catch は C# や JS の try-catch に似ているが、
// - エラーを投げ得る関数には throws を書く
// - 呼び出し側は必ず try を付ける（どこで投げられるかが一目で分かる）

enum BankError: Error {
    case insufficientFunds(needed: Int)
    case invalidAmount
}

func withdraw(_ amount: Int, from balance: Int) throws -> Int {
    guard amount > 0 else { throw BankError.invalidAmount }
    guard amount <= balance else {
        throw BankError.insufficientFunds(needed: amount - balance)
    }
    return balance - amount
}

do {
    print(try withdraw(30, from: 100))
    print(try withdraw(500, from: 100))       // ここで throw
    print("ここは実行されない")
} catch BankError.insufficientFunds(let needed) {
    print("残高不足: あと \(needed) 必要")
} catch {
    print("その他のエラー: \(error)")          // error という名前で自動的に受け取れる
}

// try? : 失敗したら nil にする
let r = try? withdraw(-1, from: 100)
print(r as Any)                               // nil

// defer: スコープを抜けるときに必ず実行（finally に相当）
func process() {
    defer { print("後片付け") }
    print("処理中")
}
process()

// 型付き throws（Swift 6）: 投げるエラーの型を限定できる
func parse(_ s: String) throws(BankError) -> Int {
    guard let n = Int(s) else { throw .invalidAmount }
    return n
}
do {
    _ = try parse("abc")
} catch {
    print("error の型は BankError:", error)   // キャストは不要
}
