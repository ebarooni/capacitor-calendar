import EventKit
import Capacitor

struct ListCalendarsResult: JSResult {
    let calendars: [JSObject]
    /// `listCalendars` uses `calendars`. `getRemindersLists` uses `result`.
    let resultKey: String

    init(_ calendars: [EKCalendar], resultKey: String = "calendars") {
        self.calendars = ImplementationHelper.calendarsListToJSArray(calendars)
        self.resultKey = resultKey
    }

    func toJSON() -> JSObject {
        var result = JSObject()
        result[resultKey] = calendars
        return result
    }
}
