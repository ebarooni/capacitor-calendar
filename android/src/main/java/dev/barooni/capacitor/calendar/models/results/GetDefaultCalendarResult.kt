package dev.barooni.capacitor.calendar.models.results

import com.getcapacitor.JSObject
import dev.barooni.capacitor.calendar.models.data.CalendarInfo
import dev.barooni.capacitor.calendar.models.templates.JSResult

data class GetDefaultCalendarResult(
    private val calendar: CalendarInfo?,
) : JSResult {
    override fun toJSON(): JSObject =
        JSObject().apply {
            put("calendar", calendar?.toJSObject() ?: JSObject.NULL)
        }
}
