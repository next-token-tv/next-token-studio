import Foundation
nonisolated struct RecordingSleepGrace {
    private(set) var started: Date?
    mutating func begin(at date: Date = Date()) { if started == nil { started = date } }
    func expired(at date: Date = Date()) -> Bool { started.map { date.timeIntervalSince($0) >= 60 } ?? false }
    mutating func clear() { started = nil }
}
