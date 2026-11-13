import Foundation
@main struct Checks {
 static func main() {
  let start = Date(timeIntervalSince1970: 1000)
  var grace = RecordingSleepGrace()
  precondition(!grace.expired(at: start))
  grace.begin(at: start); grace.begin(at: start.addingTimeInterval(30))
  precondition(!grace.expired(at: start.addingTimeInterval(59)))
  precondition(grace.expired(at: start.addingTimeInterval(60)))
  precondition(grace.expired(at: start.addingTimeInterval(3600)))
  grace.clear(); precondition(grace.started == nil)
  print("PASS: sleep grace before/at/after timeout, duplicate notifications, reset")
 }
}
