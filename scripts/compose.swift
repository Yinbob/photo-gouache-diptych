import CoreGraphics
import CoreText
import Foundation
import ImageIO

func stop(_ reason: String) -> Never {
    FileHandle.standardError.write(Data((reason + "\n").utf8))
    exit(1)
}
let usage = """
    Usage:
      swift scripts/compose.swift PHOTO
      swift scripts/compose.swift PHOTO PANEL OUTPUT_STEM [X_ANCHOR Y_ANCHOR] --plain
      swift scripts/compose.swift PHOTO PANEL OUTPUT_STEM [X_ANCHOR Y_ANCHOR] --pin PIN.png [options]

      --no-postmark       Omit the default blue-black stamp on the right seam
      --postmark-place S  Short place name in the upper arc (up to 32 characters)
      --postmark-date S   Center label (up to 16 characters). Omit for postal waves
      --postmark-x 0.87   Stamp center / page width, 0.68–0.91
      --angle 7           Counterclockwise degrees, ±5 to ±10
      --pin-width 0.11    Visible width / page width, 0.10–0.12
      --pin-x 0.135       Pin center / page width, 0.08–0.35
      --tear-seed N       Unsigned integer, defaults to a hash of the photo file
      --tear-depth 0.034  Maximum tear depth / page width, 0.008–0.040
      --fray 1.25         Fibre density, 0–2. Use 1 for the original edge texture
    Crop anchors default to 0.5, 0.5. Outputs .png, .jpg and -preview.jpg without overwriting.
    """
var args = Array(CommandLine.arguments.dropFirst())
if args == ["--help"] || args == ["-h"] {
    print(usage)
    exit(0)
}
let hasOptions = args.contains { $0.hasPrefix("--") && $0 != "--plain" }
var fiberDensity = 1.25
var pinPath: String? = nil
var plain = false
var noPostmark = false
var postmarkPlace: String?
var postmarkDate: String?
var postmarkX = 0.87
var customStamp = false
var tearSeed: UInt64? = nil
var tearDepth = 0.034
var angle = 7.0
var pinWidth = 0.11
var pinX = 0.135
while let i = args.firstIndex(where: { $0.hasPrefix("--") }) {
    let key = args.remove(at: i)
    if key == "--no-postmark" {
        noPostmark = true
        continue
    }
    if key == "--plain" {
        plain = true
        continue
    }
    guard i < args.count else { stop(usage) }
    let value = args.remove(at: i)
    if key == "--postmark-place" || key == "--postmark-date" {
        let label = value.trimmingCharacters(in: .whitespacesAndNewlines)
        let limit = key == "--postmark-date" ? 16 : 32
        guard !label.isEmpty, label.count <= limit, !label.hasPrefix("--"),
            label.rangeOfCharacter(from: .controlCharacters) == nil
        else { stop("Use a single line of 1–\(limit) characters for " + key) }
        if key == "--postmark-place" { postmarkPlace = label } else { postmarkDate = label }
        customStamp = true
        continue
    }
    if key == "--pin" {
        pinPath = value
        continue
    }
    if key == "--tear-seed" {
        guard let seed = UInt64(value) else { stop("Use an unsigned integer tear seed") }
        tearSeed = seed
        continue
    }
    if key == "--tear-depth" {
        guard let depth = Double(value), (0.008...0.040).contains(depth) else {
            stop("Use tear depth in 0.008–0.040")
        }
        tearDepth = depth
        continue
    }
    guard let n = Double(value) else { stop(usage) }
    switch key {
    case "--postmark-x" where (0.68...0.91).contains(n):
        postmarkX = n
        customStamp = true
    case "--fray":
        guard (0...2).contains(n) else { stop("Use --fray in 0–2") }
        fiberDensity = n
    case "--angle" where (5...10).contains(abs(n)): angle = n
    case "--pin-width" where (0.10...0.12).contains(n): pinWidth = n
    case "--pin-x" where (0.08...0.35).contains(n): pinX = n
    default: stop("Unknown option or invalid value for " + key + "\n" + usage)
    }
}
guard
    (args.count == 1 && !hasOptions && !plain)
        || (!plain || !hasOptions) && ([3, 5].contains(args.count) && (plain != (pinPath != nil)))
else { stop(usage) }
guard !(noPostmark && customStamp) else { stop("Remove stamp options when using --no-postmark") }
let srgb = CGColorSpace(name: CGColorSpace.sRGB)!
// MARK: - Input, orientation and crop
func read(_ path: String, report: Bool = false) -> CGImage {
    guard let s = CGImageSourceCreateWithURL(URL(fileURLWithPath: path) as CFURL, nil),
        let meta = CGImageSourceCopyPropertiesAtIndex(s, 0, nil) as? [String: Any]
    else { stop("Cannot open " + path) }
    let orientation = meta["Orientation"] as? Int ?? 1
    if report {
        for key in ["{Exif}", "{IPTC}", "{TIFF}"] {
            if let record = meta[key] as? [String: Any] {
                for field in [
                    "DateTimeOriginal", "OffsetTimeOriginal", "DateTimeDigitized", "DateCreated",
                    "TimeCreated", "DateTime",
                ] {
                    if let value = record[field] { print(key, field, value) }
                }
            }
        }
    }
    if orientation != 1 {
        let n = max(meta["PixelWidth"] as? Int ?? 0, meta["PixelHeight"] as? Int ?? 0)
        let options =
            [
                kCGImageSourceCreateThumbnailFromImageAlways: true,
                kCGImageSourceCreateThumbnailWithTransform: true,
                kCGImageSourceThumbnailMaxPixelSize: n,
            ] as CFDictionary
        guard let image = CGImageSourceCreateThumbnailAtIndex(s, 0, options) else {
            stop("Cannot normalize orientation")
        }
        return image
    }
    guard let image = CGImageSourceCreateImageAtIndex(s, 0, nil) else { stop("Decode failed") }
    return image
}
func canvas(_ w: Int, _ h: Int, _ space: CGColorSpace = srgb) -> CGContext {
    guard
        let c = CGContext(
            data: nil, width: w, height: h, bitsPerComponent: 8, bytesPerRow: w * 4,
            space: space, bitmapInfo: CGImageAlphaInfo.noneSkipLast.rawValue)
    else { stop("Canvas allocation failed") }
    c.interpolationQuality = .high
    return c
}
func anchor(_ i: Int) -> Double {
    if args.count != 5 { return 0.5 }
    guard let v = Double(args[i]), (0...1).contains(v) else { stop("Use anchors in [0,1]") }
    return v
}
let src = read(args[0], report: true)
let unit = min(src.width / 3, src.height / 2)
guard unit > 0 else { stop("Photo too small") }
let w = 3 * unit
let h = 2 * unit
let x = Int((Double(src.width - w) * anchor(3)).rounded())
let y = Int((Double(src.height - h) * anchor(4)).rounded())
let crop = CGRect(x: x, y: y, width: w, height: h)
print("Source", src.width, src.height, "crop from top left", crop, "output", w, 2 * h)
if args.count == 1 { exit(0) }
let panel = read(args[1])
guard abs(Double(panel.width) / Double(panel.height) - 1.5) < 0.02 else {
    stop("Use a landscape 3:2 illustration page")
}
let paths = [".png", ".jpg", "-preview.jpg"].map { URL(fileURLWithPath: args[2] + $0) }
let fm = FileManager.default
for url in paths where fm.fileExists(atPath: url.path) {
    stop("Choose a new output stem. Already exists: " + url.path)
}
do {
    try fm.createDirectory(at: paths[0].deletingLastPathComponent(), withIntermediateDirectories: true)
} catch { stop("Cannot create output directory: " + error.localizedDescription) }
guard let photo = src.cropping(to: crop) else { stop("Crop failed") }
let space: CGColorSpace =
    src.colorSpace?.name == CGColorSpace.displayP3 ? CGColorSpace(name: CGColorSpace.displayP3)! : srgb

// Estimate margin balance from actual marks. Ignore isolated flecks in the paper.
func measure(_ image: CGImage) {
    let c = canvas(900, 600)
    c.draw(image, in: CGRect(x: 0, y: 0, width: 900, height: 600))
    let bytes = c.data!.assumingMemoryBound(to: UInt8.self)
    var rows = [Int](repeating: 0, count: 600)
    var cols = [Int](repeating: 0, count: 900)
    for j in 0..<600 {
        for i in 0..<900 {
            let k = 4 * (j * 900 + i)
            if Int(bytes[k]) + Int(bytes[k + 1]) + Int(bytes[k + 2]) < 622 {
                rows[j] += 1
                cols[i] += 1
            }
        }
    }
    func edges(_ counts: [Int]) {
        guard let a = counts.firstIndex(where: { $0 >= 3 }), let b = counts.lastIndex(where: { $0 >= 3 })
        else { stop("No detectable marks on the paper") }
        let e = counts.count - 1 - b
        let ratio = Double(a - e) / Double(counts.count)
        print("Margins (%)", 100 * a / counts.count, 100 * e / counts.count)
        if abs(ratio) > 0.06 || min(a, e) < counts.count / 8 {
            print("Check off-center or oversized artwork before delivery")
        }
    }
    print("Estimated margins, top/bottom then left/right")
    edges(rows)
    edges(cols)
}
measure(panel)
// MARK: - Pin
// Measure the actual contour after rotation, ignoring empty PNG margins.
func enamel(_ raw: CGImage, degrees: Double) -> CGImage {
    let side = Int(ceil(hypot(Double(raw.width), Double(raw.height)))) + 8
    guard
        let a = CGContext(
            data: nil, width: side, height: side, bitsPerComponent: 8, bytesPerRow: 4 * side,
            space: srgb,
            bitmapInfo: CGImageAlphaInfo.premultipliedLast.rawValue | CGBitmapInfo.byteOrder32Big.rawValue)
    else { stop("Cannot allocate pin layer") }
    a.clear(CGRect(x: 0, y: 0, width: side, height: side))
    a.interpolationQuality = .high
    a.translateBy(x: CGFloat(side) / 2, y: CGFloat(side) / 2)
    a.rotate(by: degrees * .pi / 180)
    a.draw(
        raw,
        in: CGRect(
            x: -CGFloat(raw.width) / 2, y: -CGFloat(raw.height) / 2, width: CGFloat(raw.width),
            height: CGFloat(raw.height)))
    let buf = a.data!.assumingMemoryBound(to: UInt8.self)
    var x0 = side
    var y0 = side
    var x1 = 0
    var y1 = 0
    var covered = 0
    for j in 0..<side {
        for i in 0..<side {
            if buf[(j * side + i) * 4 + 3] > 50 {
                x0 = min(x0, i)
                x1 = max(x1, i)
                y0 = min(y0, j)
                y1 = max(y1, j)
                covered += 1
            }
        }
    }
    guard covered > 0, Double(covered) < 0.98 * Double(raw.width * raw.height) else {
        stop("Supply an isolated transparent pin PNG")
    }
    let box = CGRect(x: x0, y: y0, width: x1 - x0 + 1, height: y1 - y0 + 1)
    guard box.height < 1.6 * box.width, let result = a.makeImage()?.cropping(to: box) else {
        stop("Use a more compact pin silhouette")
    }
    return result
}

// MARK: - Paper profile
// Keep the tear stable across reprints and independent of pin rotation and size.
// Sample the source file itself, so equal-size photographs need not share a tear.
func photoSeed(_ path: String) -> UInt64 {
    guard let file = FileHandle(forReadingAtPath: path) else { stop("Cannot read photo for tear seed") }
    defer { file.closeFile() }
    var state: UInt64 = 14_695_981_039_346_656_037
    while true {
        let chunk = file.readData(ofLength: 65536)
        if chunk.isEmpty { break }
        for byte in chunk { state = (state ^ UInt64(byte)) &* 1_099_511_628_211 }
    }
    return state
}

struct Pulp {
    var seed: UInt64
    mutating func next() -> Double {
        seed = seed &* 6_364_136_223_846_793_005 &+ 1_442_695_040_888_963_407
        return Double(seed >> 32) / 4294967296.0
    }
    mutating func range(_ a: Double, _ b: Double) -> Double { a + (b - a) * next() }

    // Nonuniform breaks in paper tension. Some runs coast, others bend quickly.
    mutating func drift(_ count: Int, _ spacing: Double) -> [Double] {
        var out = [Double]()
        var left = range(-1, 1)
        out.reserveCapacity(count)
        while out.count < count {
            let n = max(1, Int(spacing * range(0.38, 1.65)))
            let right = range(-1, 1)
            let bias = range(-0.68, 0.68)
            let softness = range(0.20, 0.85)
            for k in 0..<min(n, count - out.count) {
                let f = Double(k) / Double(n)
                let u = f + bias * f * (1 - f)
                let t = u * (1 - softness + softness * u * (3 - 2 * u))
                out.append(left + (right - left) * t)
            }
            left = right
        }
        return out
    }
}

struct Tear {
    let edge, core, inner, fray, slant: [Double]
}

// Geometry only. All dimensions except fray and slant are in output pixels.
func tearProfile(width w: Int, seed: UInt64, limit: Double) -> Tear {
    let W = Double(w)
    var r = Pulp(seed: seed)
    let sweep = r.range(0.082, 0.172)
    let shoulder = r.range(0.023, 0.051)
    let span = r.range(0.023, 0.031)
    let secondary = r.range(0.0044, 0.0072)
    var edge = r.drift(w, W * sweep)
    let low = edge.min()!
    let extent = max(0.001, edge.max()! - low)
    let bend = r.drift(w, W * shoulder)
    for i in edge.indices { edge[i] = span * (edge[i] - low) / extent + secondary * bend[i] }

    // A pull can release abruptly and settle over a longer stretch, or vice versa.
    // Rounded shoulders and offset peaks avoid a procession of triangular notches.
    let pulls = Int(r.range(3, 8))
    for _ in 0..<pulls {
        let peak = r.range(0.02, 0.98)
        let direction = r.next() < 0.5 ? -1.0 : 1.0
        let quick = r.range(0.009, 0.027)
        let slow = r.range(0.035, 0.095)
        let amplitude = r.range(0.0025, 0.007) * (r.next() < 0.5 ? -1 : 1)
        for i in edge.indices {
            let dx = (Double(i) / W - peak) * direction
            let t = abs(dx) / (dx < 0 ? quick : slow)
            if t < 1 { edge[i] += amplitude * (1 - t) * (1 - t) * (1 + 2 * t) }
        }
    }
    // Keep the large shapes visible at thumbnail size without making fine tooth coarse.
    let base = edge.min()!
    let total = max(0.001, edge.max()! - base)
    let spanTarget = r.range(0.025, 0.0325)
    let tension = r.drift(w, 0.046 * W)
    for i in edge.indices { edge[i] = (edge[i] - base) * spanTarget / total }
    for (step, amp) in [(0.012, 0.00245), (0.0037, 0.00110), (0.0012, 0.00056), (0.00039, 0.00025)] {
        let values = r.drift(w, W * step)
        for i in edge.indices { edge[i] += amp * values[i] * (1 + 0.48 * tension[i]) }
    }
    let valley = edge.min()!
    let height = max(0.001, edge.max()! - valley)
    let gain = min(1, (limit - 0.0012) / height)
    let peel = r.drift(w, 0.036 * W)
    let fleck = r.drift(w, 0.006 * W)
    let split = r.drift(w, 0.013 * W)
    let lip = r.drift(w, 0.0016 * W)
    let slant = r.drift(w, 0.033 * W)
    var core = [Double]()
    var inner = [Double]()
    var fray = [Double]()
    for i in edge.indices {
        edge[i] = W * (0.0012 + (edge[i] - valley) * gain)
        let loose = min(1, max(0, 0.46 + 0.49 * tension[i] + 0.38 * fleck[i] + 0.2 * lip[i]))
        let depth = 0.0026 + 0.0035 * peel[i] + 0.0016 * fleck[i] + 0.0007 * lip[i] + 0.0015 * loose
        let band = min(edge[i], W * max(0.00014, depth))
        core.append(band)
        inner.append(band * min(0.9, max(0.08, 0.51 + 0.31 * split[i] + 0.15 * lip[i])))
        fray.append(loose)
    }
    return Tear(edge: edge, core: core, inner: inner, fray: fray, slant: slant)
}

// MARK: - Seam and placement
func addFibers(_ c: CGContext, _ paperTear: Tear, seed: UInt64) {
    let W = Double(w)
    let H = Double(h)
    let edge = paperTear.edge
    // Fibres tear off in small bundles along a shared grain. A few longer
    // strands catch the light among shorter translucent ones, with bare gaps.
    var r = Pulp(seed: seed ^ 0x79e3_7a1b)
    c.saveGState()
    c.setLineCap(.round)
    // Keep the first width samples identical to previous releases. Extra
    // bundles are finer, taper at their tips and share the local pull.
    for sample in 0..<Int((W * fiberDensity).rounded()) {
        let fine = sample >= w
        let i = Int(r.next() * W)
        let loose = paperTear.fray[i]
        if fine && loose < 0.27 { continue }
        if r.next() > 0.055 + 0.80 * loose * loose { continue }
        let lean = 1.45 * paperTear.slant[i] + r.range(-0.85, 0.85)
        let length = W * (0.00036 + 0.0044 * pow(r.next(), 3.6)) * (0.5 + 0.65 * loose)
        let count = Int(r.range(1.0, 3.5 + 4 * loose))
        for _ in 0..<count {
            let j = min(w - 1, max(0, i + Int(r.range(-0.001, 0.001) * W)))
            let x = Double(j)
            let y = H + edge[j] - min(length * 0.35, paperTear.core[j]) * r.next()
            let reach = length * r.range(0.48, 1.07)
            let dx = reach * (lean + r.range(-0.43, 0.43))
            let dy = reach * r.range(0.25, 0.94)
            let bow = reach * r.range(-0.48, 0.48)
            let opacity = r.range(0.17, 0.57)
            let thickness = max(0.42, W * r.range(0.000085, 0.00024))
            c.move(to: CGPoint(x: x, y: y))
            if fine {
                // Use a narrow curved wedge. The base sits in the exposed
                // pulp and the tip trails off to a subpixel point.
                let tip = CGPoint(x: x + dx * 1.10, y: y + dy * 1.12)
                let control = CGPoint(x: x + 0.46 * dx + bow, y: y + dy * 0.62 - bow)
                let scale = thickness / max(0.01, hypot(dx, dy))
                let normal = CGPoint(x: -dy * scale, y: dx * scale)
                c.setFillColor(red: 1, green: 0.986, blue: 0.948, alpha: opacity + 0.12)
                c.addQuadCurve(to: tip, control: control)
                c.addQuadCurve(
                    to: CGPoint(x: x + normal.x, y: y + normal.y),
                    control: CGPoint(x: control.x + normal.x * 0.8, y: control.y + normal.y * 0.8))
                c.closePath()
                c.fillPath()
                continue
            }
            c.setStrokeColor(red: 1, green: 0.988, blue: 0.953, alpha: opacity)
            c.setLineWidth(thickness)
            c.addQuadCurve(
                to: CGPoint(x: x + dx, y: y + dy),
                control: CGPoint(x: x + 0.46 * dx + bow, y: y + dy * 0.62 - bow))
            c.strokePath()
        }
    }
    c.restoreGState()
}

// MARK: - Worn postal ink
// Draw a white impression on black in a 1000-unit local coordinate system.
// Hairline gaps and patches of uneven pressure are applied to this mask only.
func postalMask(side: Int, seed: UInt64) -> CGImage {
    guard
        let ink = CGContext(
            data: nil, width: side, height: side, bitsPerComponent: 8,
            bytesPerRow: side, space: CGColorSpaceCreateDeviceGray(),
            bitmapInfo: CGImageAlphaInfo.none.rawValue)
    else { stop("Cannot allocate the postmark mask") }
    var texture = Pulp(seed: seed ^ 0x7B93_E126_D404)
    ink.setFillColor(gray: 0, alpha: 1)
    ink.fill(CGRect(x: 0, y: 0, width: side, height: side))
    ink.translateBy(x: Double(side) / 2, y: Double(side) / 2)
    ink.scaleBy(x: Double(side) / 1000, y: Double(side) / 1000)
    ink.rotate(by: texture.range(8, 15) * .pi / 180)
    ink.setFillColor(gray: 1, alpha: 1)
    ink.setStrokeColor(gray: 1, alpha: 1)
    func ring(_ radius: Double, _ weight: Double) {
        ink.setLineWidth(weight)
        ink.strokeEllipse(in: CGRect(x: -radius, y: -radius, width: 2 * radius, height: 2 * radius))
    }
    ring(481, 14)
    ring(458, 5)
    ring(335, 9)

    // Core Text supplies font fallback for place names written in other scripts.
    func line(_ text: String, size: Double, face: String) -> CTLine {
        let attrs: [NSAttributedString.Key: Any] = [
            .init(kCTFontAttributeName as String): CTFontCreateWithName(face as CFString, size, nil),
            .init(kCTForegroundColorFromContextAttributeName as String): true,
        ]
        return CTLineCreateWithAttributedString(NSAttributedString(string: text, attributes: attrs))
    }
    func width(_ l: CTLine) -> Double { CTLineGetTypographicBounds(l, nil, nil, nil) }
    func arc(_ text: String, upper: Bool) {
        let chars = text.map { line(String($0), size: 100, face: "HelveticaNeue-CondensedBold") }
        let tracking = 17.0
        let extent = chars.map { width($0) + tracking }.reduce(0, +) - tracking
        let radius = 394.0
        let factor = min(1.0, radius * 2.61 / max(1, extent))
        var cursor = -extent / 2
        for glyph in chars {
            let length = width(glyph)
            let theta = (cursor + length / 2) * factor / radius
            ink.saveGState()
            ink.rotate(by: upper ? -theta : theta)
            ink.translateBy(x: 0, y: (upper ? radius : -radius) - 35 * factor)
            ink.scaleBy(x: factor, y: factor)
            ink.textMatrix = .identity
            ink.textPosition = CGPoint(x: -length / 2, y: 0)
            CTLineDraw(glyph, ink)
            ink.restoreGState()
            cursor += length + tracking
        }
    }
    arc(postmarkPlace ?? "TRAVEL", upper: true)
    arc(postmarkPlace == nil ? "POST" : "TRAVEL POST", upper: false)
    // Keep the lettering a little below the rough edge while centering the rings on it.
    let offset = postmarkDate == nil ? 0.0 : -76.0
    for sign in [-1.0, 1.0] {
        ink.fillEllipse(in: CGRect(x: sign * 394 - 17, y: -17, width: 34, height: 34))
        ink.setLineWidth(10)
        let y = offset + sign * 97
        let extent = sqrt(335 * 335 - y * y)
        ink.move(to: CGPoint(x: -extent, y: y))
        ink.addLine(to: CGPoint(x: extent, y: y))
        ink.strokePath()
    }
    for i in 0..<10 {
        let r = i % 2 == 0 ? 49.0 : 20.0
        let angle = Double(i) * .pi / 5
        let pt = CGPoint(x: sin(angle) * r, y: 218 + offset * 0.5 + cos(angle) * r)
        if i == 0 { ink.move(to: pt) } else { ink.addLine(to: pt) }
    }
    ink.closePath()
    ink.fillPath()
    ink.fillEllipse(in: CGRect(x: -13, y: -225 + offset * 0.5, width: 26, height: 26))
    if let date = postmarkDate {
        let label = line(date, size: 100, face: "Courier-Bold")
        let scale = min(1, 558 / max(1, width(label)))
        ink.saveGState()
        ink.translateBy(x: 0, y: offset)
        ink.scaleBy(x: scale, y: scale)
        ink.textMatrix = .identity
        ink.textPosition = CGPoint(x: -width(label) / 2, y: -29)
        CTLineDraw(label, ink)
        ink.restoreGState()
    } else {
        // Unknown dates stay unknown. Use undated postal waves instead.
        for y in [-40.0, 0, 40.0] {
            for step in 0...120 {
                let x = Double(step) * 4 - 240
                let pt = CGPoint(x: x, y: y + sin(x * .pi / 120) * 13)
                if step == 0 { ink.move(to: pt) } else { ink.addLine(to: pt) }
            }
            ink.strokePath()
        }
    }
    ink.flush()
    let pixels = ink.data!.assumingMemoryBound(to: UInt8.self)
    // Overlapping grain scales let short dry skips sit inside longer faded arcs.
    func field(_ count: Int) -> [Double] {
        (0..<(count * count)).map { _ in texture.range(-1, 1) }
    }
    let pressure = field(9)
    let wear = field(58)
    let grain = field(208)
    func sample(_ values: [Double], _ n: Int, _ x: Int, _ y: Int) -> Double {
        let u = Double(x * (n - 1)) / Double(side)
        let v = Double(y * (n - 1)) / Double(side)
        let i = Int(v) * n + Int(u)
        let fx = u - floor(u)
        let fy = v - floor(v)
        let a = values[i] * (1 - fx) + values[i + 1] * fx
        let b = values[i + n] * (1 - fx) + values[i + n + 1] * fx
        return a * (1 - fy) + b * fy
    }
    for k in 0..<(side * side) where pixels[k] > 0 {
        let x = k % side
        let y = k / side
        let p = sample(pressure, 9, x, y)
        let q = sample(wear, 58, x, y)
        let tooth = sample(grain, 208, x, y)
        let load = 0.94 + 0.32 * p + 0.34 * q + 0.66 * tooth + texture.range(-0.56, 0.56)
        let coverage = load < 0.43 ? 0 : min(1, load)
        pixels[k] = UInt8((Double(pixels[k]) * coverage).rounded())
    }
    guard let mask = ink.makeImage() else { stop("Cannot render the postmark") }
    return mask
}

func stamp(_ c: CGContext, edge: [Double], seed: UInt64) -> CGRect {
    guard !noPostmark else { return .null }
    let center = Double(w) * postmarkX
    let diameter = Double(w) * 0.145
    let radius = Int(diameter * 0.13)
    let local = edge[(Int(center) - radius)...(Int(center) + radius)]
    let seam = Double(h) + local.reduce(0, +) / Double(local.count)
    let box = CGRect(x: center - diameter / 2, y: seam - diameter / 2, width: diameter, height: diameter)
    let mask = postalMask(side: max(640, Int(ceil(diameter))), seed: seed)
    c.saveGState()
    c.clip(to: box, mask: mask)
    c.setBlendMode(.multiply)
    c.setFillColor(red: 0.065, green: 0.175, blue: 0.27, alpha: 0.82)
    c.fill(box)
    c.restoreGState()
    print("Postmark bounds (bottom origin)", box, "local seam", seam)
    return box
}

// Let the very same paper show through. The torn top ply, exposed pulp and
// occasional second lip separate and rejoin rather than tracing parallel lines.
func mount(_ c: CGContext, _ pin: CGImage) -> (Int, CGRect, CGRect) {
    let W = Double(w)
    let H = Double(h)
    let seed = tearSeed ?? photoSeed(args[0])
    let paperTear = tearProfile(width: w, seed: seed, limit: tearDepth)
    let edge = paperTear.edge
    var grain = Pulp(seed: seed ^ 0x31a7_94cb)
    print("Tear seed", seed, "relief %", 100 * (edge.max()! - edge.min()!) / W)
    print("Fibre density", fiberDensity)
    c.flush()
    let pixels = c.data!.assumingMemoryBound(to: UInt8.self)
    for i in 0..<w {
        let depth = edge[i]
        let core = paperTear.core[i]
        let inner = paperTear.inner[i]
        let fray = paperTear.fray[i]
        let fuzz = W * (0.00008 + 0.00035 * fray)
        let soft = max(0.65, W * 0.00052)
        let end = min(h, Int(ceil(depth + 2 * fuzz + 1)))
        for dy in 1...end {
            let d = depth - Double(dy) + 0.5
            if d < (-1 - 2 * fuzz) { continue }
            let alpha = min(1, max(0, 0.5 + d / (1 + 2 * fuzz) + (grain.next() - 0.5) * fray * 0.5))
            if alpha == 0 { continue }
            let k = ((h - dy) * w + i) * 4
            let sample = ((h + dy - 1) * w + i) * 4
            let outer = min(1, max(0, 0.5 + (core - d) / soft))
            let exposed = min(1, max(0, 0.5 + (inner - d) / soft))
            let lift = outer * 0.30 + exposed * (0.32 + 0.15 * fray)
            let tooth = (grain.next() + grain.next() - 1) * (7 + 10 * fray)
            let ridge = exp(-pow((d - core) / soft, 2)) * (2 + 5 * fray)
            let fold = exp(-pow((d - inner) / soft, 2)) * 3 * outer
            for ch in 0..<3 {
                let paper = Double(pixels[sample + ch])
                let color = paper + lift * (255 - paper) + tooth * outer - ridge - fold
                let value = (1 - alpha) * Double(pixels[k + ch]) + alpha * color
                pixels[k + ch] = UInt8(clamping: Int(value.rounded()))
            }
        }
    }

    addFibers(c, paperTear, seed: seed)
    let pw = W * pinWidth
    let ph = pw * Double(pin.height) / Double(pin.width)
    let center = W * pinX
    // Anchor to the local run under the pin, not a stray fibre or notch.
    let reach = Int(0.24 * pw)
    let local = edge[(Int(center) - reach)...(Int(center) + reach)]
    let seam = H + local.reduce(0, +) / Double(local.count)
    let rect = CGRect(x: center - pw / 2, y: seam - 0.60 * ph, width: pw, height: ph)
    let shadow = rect.insetBy(dx: -W * 0.016, dy: -W * 0.016)
    c.saveGState()
    c.clip(to: shadow)
    c.setShadow(
        offset: CGSize(width: W * 0.002, height: -W * 0.0035), blur: W * 0.004,
        color: CGColor(gray: 0.06, alpha: 0.39))
    c.draw(pin, in: rect)
    c.restoreGState()
    print("Pin width/angle", pinWidth * 100, angle, "bounds (bottom origin)", rect, "local seam", seam)
    let impression = stamp(c, edge: edge, seed: seed)
    return (Int(ceil(edge.max()! + 0.007 * W)) + 2, shadow, impression)
}
let badge = pinPath.map { enamel(read($0), degrees: angle) }

// MARK: - Output and verification
func render() -> (CGImage, Int, CGRect, CGRect) {
    let width = w
    let height = h
    let c = canvas(w, 2 * h, space)
    c.draw(photo, in: CGRect(x: 0, y: height, width: width, height: height))
    let r = CGRect(x: 0, y: 0, width: width, height: height)
    let scale = max(r.width / CGFloat(panel.width), r.height / CGFloat(panel.height))
    let pw = CGFloat(panel.width) * scale
    let ph = CGFloat(panel.height) * scale
    c.saveGState()
    c.clip(to: r)
    c.draw(panel, in: CGRect(x: r.midX - pw / 2, y: r.midY - ph / 2, width: pw, height: ph))
    c.restoreGState()
    let (band, shadow, impression) = badge.map { mount(c, $0) } ?? (0, CGRect.null, CGRect.null)
    guard let page = c.makeImage() else { stop("Cannot render page") }
    return (page, band, shadow, impression)
}
let (master, band, shadow, impression) = render()
func save(_ n: Int, _ width: Int) {
    let height = width / 3 * 2
    let r = CGRect(x: 0, y: 0, width: width, height: height)
    let image: CGImage
    if n == 0 {
        image = master
    } else {
        let c = canvas(width, 2 * height)
        c.draw(master, in: CGRect(x: 0, y: 0, width: width, height: 2 * height))
        guard let copy = c.makeImage() else { stop("Conversion failed") }
        image = copy
    }
    let format = (n == 0 ? "public.png" : "public.jpeg") as CFString
    let data = NSMutableData()
    guard let dest = CGImageDestinationCreateWithData(data, format, 1, nil) else {
        stop("Cannot encode image")
    }
    CGImageDestinationAddImage(
        dest, image,
        [
            kCGImageDestinationLossyCompressionQuality: 0.97, kCGImagePropertyDPIWidth: 300,
            kCGImagePropertyDPIHeight: 300,
        ] as CFDictionary)
    guard CGImageDestinationFinalize(dest) else { stop("Encoding failed") }
    do { try (data as Data).write(to: paths[n], options: .withoutOverwriting) } catch {
        stop("Write failed: " + error.localizedDescription)
    }
    let out = read(paths[n].path)
    guard out.width == width, out.height == 2 * height, width * 4 == out.height * 3 else {
        stop("Invalid file dimensions")
    }
    if n == 0 {
        let orig = canvas(w, h, space)
        let top = canvas(w, h, space)
        orig.draw(photo, in: r)
        top.draw(out.cropping(to: r)!, in: r)
        let a = orig.data!.assumingMemoryBound(to: UInt32.self)
        let b = top.data!.assumingMemoryBound(to: UInt32.self)
        var changed = 0
        for i in 0..<(w * max(0, h - band)) where ((a[i] ^ b[i]) & 0xffffff) != 0 {
            let point = CGPoint(x: Double(i % w) + 0.5, y: Double(2 * h - i / w) - 0.5)
            if !shadow.insetBy(dx: -1, dy: -1).contains(point)
                && !impression.insetBy(dx: -1, dy: -1).contains(point)
            {
                changed += 1
            }
        }
        print("Excluded seam band in px and pin shadow bounds", band, shadow)
        print("PNG photo RGB mismatches outside seam, pin and postmark", changed)
        guard changed == 0 else { stop("Check color management") }
    }
    print(paths[n].path, width, 2 * height)
}
save(2, min(w, 1080))
save(0, w)
save(1, min(w, 4320))
