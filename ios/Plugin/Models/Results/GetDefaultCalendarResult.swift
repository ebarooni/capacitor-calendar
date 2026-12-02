import EventKit
import Capacitor

struct GetDefaultCalendarResult: JSResult {
    let calendar: EKCalendar?
    /// `getDefaultCalendar` uses `calendar`. `getDefaultRemindersList` uses `result`.
    var resultKey = "calendar"

    func toJSON() -> JSObject {
        var result = JSObject()
        if let calendar = calendar {
            result[resultKey] = ImplementationHelper.calendarToJSObject(calendar)
        } else {
            result[resultKey] = NSNull()
        }
        return result
    }
}
