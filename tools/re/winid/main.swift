// winid <pid>: the window numbers of a process's on-screen windows (for screencapture -l), largest first
import CoreGraphics
import Foundation
let pid = Int32(CommandLine.arguments[1])!
let list = CGWindowListCopyWindowInfo([.optionAll], kCGNullWindowID) as! [[String: Any]]
var found: [(Int, Double)] = []
for w in list where (w[kCGWindowOwnerPID as String] as? Int32) == pid {
    let b = w[kCGWindowBounds as String] as? [String: Double] ?? [:]
    found.append((w[kCGWindowNumber as String] as! Int, (b["Width"] ?? 0) * (b["Height"] ?? 0)))
}
for (n, _) in found.sorted(by: { $0.1 > $1.1 }) { print(n) }
