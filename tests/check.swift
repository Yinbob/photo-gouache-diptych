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
