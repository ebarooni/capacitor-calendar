import EventKit
import Capacitor

struct GetDefaultCalendarResult: JSResult {
    let calendar: EKCalendar?

    func toJSON() -> JSObject {
        var result = JSObject()
        if let calendar = calendar {
            result["calendar"] = ImplementationHelper.calendarToJSObject(calendar)
        } else {
            result["calendar"] = NSNull()
        }
        return result
    }
}
