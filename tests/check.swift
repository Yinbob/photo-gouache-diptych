import CoreGraphics
import Foundation
import ImageIO

// Compare decoded RGB pixels, independent of encoder metadata or timestamps.
let dir = URL(fileURLWithPath: CommandLine.arguments[1])
let width = 1536
let height = 2048
func decode(_ name: String) -> [UInt32] {
    let url = dir.appendingPathComponent(name + ".png")
    let source = CGImageSourceCreateWithURL(url as CFURL, nil)!
    let image = CGImageSourceCreateImageAtIndex(source, 0, nil)!
    precondition(image.width == width && image.height == height)
    let context = CGContext(data: nil, width: width, height: height, bitsPerComponent: 8,
        bytesPerRow: width * 4, space: CGColorSpace(name: CGColorSpace.sRGB)!,
        bitmapInfo: CGImageAlphaInfo.premultipliedLast.rawValue)!
    context.draw(image, in: CGRect(x: 0, y: 0, width: width, height: height))
    let ptr = context.data!.assumingMemoryBound(to: UInt32.self)
    return Array(UnsafeBufferPointer(start: ptr, count: width * height))
}
let current = decode("sample")
precondition(current == decode("replay"), "Seed replay changed pixels")
precondition(current != decode("different"), "Alternate seam did not change")
let old = decode("classic")
var changed = 0
for i in current.indices where old[i] != current[i] {
    let row = i / width
    precondition(abs(row - height / 2) <= Int(ceil(Double(width) * 0.041)) + 2,
                 "Fibre density changed pixels outside seam")
    changed += 1
}
precondition(changed > 0, "Extra fibres missing")
print("PASS • Same seed replayed. Extra fibres changed \(changed) pixels within the seam.")

// Validate against the actual paper boundary in the undisturbed lighthouse sample.
let bare = decode("bare")
func verifyPostmark(_ page: [UInt32], center: Double) {
    var onPhoto = 0, onPaper = 0
    var left = width, right = 0, top = height, bottom = 0
    for i in page.indices where bare[i] != page[i] {
        let x = i % width, y = i / width
        precondition(abs(Double(x) / Double(width) - center) < 0.074)
        precondition(abs(y - height / 2) < Int(Double(width) * 0.11))
        left = min(left, x)
        right = max(right, x)
        top = min(top, y)
        bottom = max(bottom, y)
        let rgb = bare[i]
        let brightness = Int(rgb & 255) + Int((rgb >> 8) & 255) + Int((rgb >> 16) & 255)
        if brightness < 490 { onPhoto += 1 }
        if brightness > 660 { onPaper += 1 }
    }
    precondition(onPhoto > 500 && onPaper > 500, "Stamp must touch both surfaces")
    precondition(abs((right - left) - (bottom - top)) < 4, "Stamp is not circular")
    let x = Int(Double(width) * center)
    let seam = (height / 2 - 64 ... height / 2).first { row in
        let pixel = bare[row * width + x]
        return Int(pixel & 255) + Int((pixel >> 8) & 255) + Int((pixel >> 16) & 255) > 660
    }!
    precondition(abs((bottom + top) / 2 - seam) < 16, "Stamp missed the torn seam")
}
verifyPostmark(current, center: 0.87)
let dated = decode("dated")
precondition(dated != current)
verifyPostmark(dated, center: 0.87)
verifyPostmark(decode("moved"), center: 0.70)
print("PASS • Postmark is round, crosses the tear and leaves all other pixels intact.")
