import Foundation

extension Bundle {
    static var safeModule: Bundle? {
        let bundleName = "Xuanyu_Xuanyu"
        let candidates = [
            Bundle.main.resourceURL,
            Bundle.main.bundleURL,
        ]
        for candidate in candidates {
            if let bundlePath = candidate?.appendingPathComponent(bundleName + ".bundle"),
               let bundle = Bundle(url: bundlePath),
               bundle.resourceURL != nil {
                return bundle
            }
        }
        return nil
    }
}
