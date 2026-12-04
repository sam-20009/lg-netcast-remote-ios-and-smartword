import AppKit
import Foundation
let size = 1024
let image = NSImage(size: NSSize(width: size, height: size))
image.lockFocus()
let bounds = NSRect(x: 0, y: 0, width: size, height: size)
let bg = NSBezierPath(roundedRect: bounds, xRadius: 220, yRadius: 220)
NSColor(calibratedRed: 0.025, green: 0.07, blue: 0.16, alpha: 1).setFill()
bg.fill()
let glow = NSGradient(colors: [
    NSColor(calibratedRed: 0.12, green: 0.42, blue: 0.72, alpha: 0.95),
    NSColor(calibratedRed: 0.035, green: 0.10, blue: 0.22, alpha: 1)
])!
glow.draw(in: bounds.insetBy(dx: 80, dy: 80), angle: 45)
let remote = NSBezierPath(roundedRect: NSRect(x: 335, y: 90, width: 354, height: 844), xRadius: 160, yRadius: 160)
NSColor(calibratedRed: 0.16, green: 0.30, blue: 0.45, alpha: 1).setFill()
remote.fill()
NSColor(calibratedRed: 0.75, green: 0.89, blue: 1, alpha: 1).setStroke()
remote.lineWidth = 10
remote.stroke()
let power = NSBezierPath(ovalIn: NSRect(x: 457, y: 760, width: 110, height: 110))
NSColor(calibratedRed: 0.025, green: 0.09, blue: 0.17, alpha: 1).setFill()
power.fill()
NSColor(calibratedRed: 0.42, green: 0.82, blue: 1, alpha: 1).setStroke()
power.lineWidth = 8
power.stroke()
NSBezierPath(ovalIn: NSRect(x: 488, y: 791, width: 48, height: 48)).fill()
let pad = NSBezierPath(roundedRect: NSRect(x: 372, y: 340, width: 280, height: 330), xRadius: 95, yRadius: 95)
NSColor(calibratedRed: 0.025, green: 0.09, blue: 0.17, alpha: 1).setFill()
pad.fill()
NSColor(calibratedRed: 0.75, green: 0.89, blue: 1, alpha: 1).setStroke()
pad.lineWidth = 7
pad.stroke()
let center = NSBezierPath(ovalIn: NSRect(x: 474, y: 469, width: 76, height: 76))
NSColor(calibratedRed: 0.30, green: 0.72, blue: 1, alpha: 1).setFill()
center.fill()
NSColor.white.setStroke()
center.lineWidth = 5
center.stroke()
func triangle(_ points: [NSPoint]) {
    let path = NSBezierPath()
    path.move(to: points[0]); path.line(to: points[1]); path.line(to: points[2]); path.close()
    NSColor.white.setFill(); path.fill()
}
triangle([NSPoint(x: 512,y: 628), NSPoint(x: 474,y: 574), NSPoint(x: 550,y: 574)])
triangle([NSPoint(x: 512,y: 382), NSPoint(x: 474,y: 436), NSPoint(x: 550,y: 436)])
triangle([NSPoint(x: 390,y: 505), NSPoint(x: 444,y: 467), NSPoint(x: 444,y: 543)])
triangle([NSPoint(x: 634,y: 505), NSPoint(x: 580,y: 467), NSPoint(x: 580,y: 543)])
for x in [420.0, 512.0, 604.0] {
    let dot = NSBezierPath(ovalIn: NSRect(x: x-22, y: 215, width: 44, height: 44))
    NSColor(calibratedRed: 0.025, green: 0.09, blue: 0.17, alpha: 1).setFill()
    dot.fill()
    NSColor(calibratedRed: 0.75, green: 0.89, blue: 1, alpha: 1).setStroke()
    dot.lineWidth = 5
    dot.stroke()
}
image.unlockFocus()
let cg = image.cgImage(forProposedRect: nil, context: nil, hints: nil)!
let rep = NSBitmapImageRep(cgImage: cg)
let png = rep.representation(using: .png, properties: [:])!
let output = "ios/ClickerNetCast/Assets.xcassets/AppIcon.appiconset/iClick-1024.png"
try FileManager.default.createDirectory(atPath: (output as NSString).deletingLastPathComponent, withIntermediateDirectories: true)
try png.write(to: URL(fileURLWithPath: output))
