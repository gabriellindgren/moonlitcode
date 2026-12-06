// Read an official Apple frame's alpha opening and emit an SVG display mask.
// Usage: swift tools/device-mask.swift frame.png assets/iphone-screen-mask.svg
import Foundation
import CoreGraphics
import ImageIO

let arguments = CommandLine.arguments
precondition(arguments.count == 3, "Pass a frame PNG and output SVG path")
let source = CGImageSourceCreateWithURL(URL(fileURLWithPath: arguments[1]) as CFURL, nil)!
let image = CGImageSourceCreateImageAtIndex(source, 0, nil)!
let width = image.width, height = image.height
var pixels = [UInt8](repeating: 0, count: width * height * 4)
let context = CGContext(data: &pixels, width: width, height: height,
    bitsPerComponent: 8, bytesPerRow: width * 4, space: CGColorSpaceCreateDeviceRGB(),
    bitmapInfo: CGImageAlphaInfo.premultipliedLast.rawValue)!
context.draw(image, in: CGRect(x: 0, y: 0, width: width, height: height))

// Only the transparent component containing the display centre is the screen.
// Outside transparency and other holes must never reveal the screenshot.
var seen = [Bool](repeating: false, count: width * height)
var queue = [height / 2 * width + width / 2]
seen[queue[0]] = true
var cursor = 0
var left = [Int](repeating: width, count: height)
var right = [Int](repeating: -1, count: height)
while cursor < queue.count {
    let index = queue[cursor]; cursor += 1
    let x = index % width, y = index / width
    left[y] = min(left[y], x); right[y] = max(right[y], x)
    for (nx, ny) in [(x-1,y),(x+1,y),(x,y-1),(x,y+1)] {
        guard nx >= 0, nx < width, ny >= 0, ny < height else { continue }
        let next = ny * width + nx
        if !seen[next], pixels[next * 4 + 3] < 128 {
            seen[next] = true; queue.append(next)
        }
    }
}
let rows = (0..<height).filter { right[$0] >= 0 }
let x = rows.map { left[$0] }.min()!, y = rows.first!
let maxX = rows.map { right[$0] }.max()!, maxY = rows.last!
precondition(x > 0 && y > 0 && maxX < width-1 && maxY < height-1, "Display opening must be enclosed")
// A two-pixel overlap sits underneath the bezel and prevents antialiased seams.
var path = ""
for row in max(0,y-2)...min(height-1,maxY+2) {
    let neighbours = max(y,row-2)...min(maxY,row+2)
    let l = max(0, neighbours.map { left[$0] }.min()! - 2)
    let r = min(width-1, neighbours.map { right[$0] }.max()! + 2)
    path += "M\(l) \(row)h\(r-l+1)v1H\(l)z"
}
let svg = "<svg xmlns=\"http://www.w3.org/2000/svg\" viewBox=\"0 0 \(width) \(height)\"><path fill=\"white\" d=\"\(path)\"/></svg>\n"
try svg.write(toFile: arguments[2], atomically: true, encoding: .utf8)
print("Frame \(width)x\(height), display x=\(x) y=\(y) width=\(maxX-x+1) height=\(maxY-y+1)")
