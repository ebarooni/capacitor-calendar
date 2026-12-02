import EventKit
import Capacitor

struct GetRemindersListsResult: JSResult {
    let remindersLists: [JSObject]

    init(_ remindersLists: [EKCalendar]) {
        self.remindersLists = ImplementationHelper.calendarsListToJSArray(remindersLists)
    }

    func toJSON() -> JSObject {
        var result = JSObject()
        result["remindersLists"] = remindersLists
        return result
    }
}
