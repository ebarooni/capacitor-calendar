import EventKit
import Capacitor

struct GetDefaultRemindersListResult: JSResult {
    let remindersList: EKCalendar?

    func toJSON() -> JSObject {
        var result = JSObject()
        if let remindersList = remindersList {
            result["remindersList"] = ImplementationHelper.calendarToJSObject(remindersList)
        } else {
            result["remindersList"] = NSNull()
        }
        return result
    }
}
