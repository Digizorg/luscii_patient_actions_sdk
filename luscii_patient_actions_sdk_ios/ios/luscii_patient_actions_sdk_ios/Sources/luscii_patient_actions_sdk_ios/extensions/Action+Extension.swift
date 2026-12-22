import Actions

@available(iOS 17.0, *)
extension Action {
  func toMap() -> [String: Any?] {
    return [
      "id": id.uuidString,
      "name": name,
      "icon": icon?.absoluteString,  // Convert URL to string
      "completedAt": completedAt?.timeIntervalSince1970,  // Convert Date to timestamp
      "launchableStatus": serializeLaunchableStatus(),
      "isLaunchable": isLaunchable,
      "isPlanned": isPlanned,
      "isSelfCare": isSelfCare,
      "isExtra": isExtra
    ]
  }
  
  // ActionsKit 2.4.0 removed `launchableStatus`, so derive it here.
  private func serializeLaunchableStatus() -> String {
    if let completedAt {
      return "completed:\(completedAt.timeIntervalSince1970)"
    }
    return isLaunchable ? "launchable" : "not_launchable"
  }
}
