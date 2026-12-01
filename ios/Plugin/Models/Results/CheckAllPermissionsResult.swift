import Capacitor

struct CheckAllPermissionsResult: JSResult {
    private let statesDict: [String: String]

    init(statesDict: [String: String]) {
        self.statesDict = statesDict
    }

    func toJSON() -> JSObject {
        return statesDict as JSObject
    }
}
