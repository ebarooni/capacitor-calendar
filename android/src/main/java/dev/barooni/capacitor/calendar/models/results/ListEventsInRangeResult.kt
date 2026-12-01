package dev.barooni.capacitor.calendar.models.results

import com.getcapacitor.JSArray
import com.getcapacitor.JSObject
import dev.barooni.capacitor.calendar.models.data.CalendarEvent
import dev.barooni.capacitor.calendar.models.templates.JSResult

data class ListEventsInRangeResult(
    private val events: List<CalendarEvent>,
) : JSResult {
    override fun toJSON(): JSObject {
        val result = JSObject()
        val array = JSArray()
        events.forEach { event ->
            array.put(event.toJSObject())
        }
        result.put("result", array)
        return result
    }
}

/**
 * `JSObject.put(key, null)` removes the key, so nullable fields use `JSObject.NULL`
 * to resolve `null` in JS, like iOS.
 */
internal fun CalendarEvent.toJSObject(): JSObject {
    val obj = JSObject()
    obj.put("id", id)
    obj.put("masterId", masterId)
    obj.put("title", title)
    obj.put("calendarId", calendarId ?: JSObject.NULL)
    obj.put("calendarItemExternalIdentifier", calendarItemExternalIdentifier ?: JSObject.NULL)
    obj.put("location", location ?: JSObject.NULL)
    obj.put("startDate", startDate)
    obj.put("seriesStartDate", seriesStartDate)
    obj.put("endDate", endDate)
    obj.put("isAllDay", isAllDay)
    alerts.let { alerts ->
        val alertsJSArray = JSArray()
        alerts.forEach { alert -> alertsJSArray.put(alert) }
        obj.put("alerts", alertsJSArray)
    }
    obj.put("url", url ?: JSObject.NULL)
    obj.put("description", description ?: JSObject.NULL)
    obj.put("availability", availability ?: JSObject.NULL)
    obj.put("organizer", organizer ?: JSObject.NULL)
    obj.put("color", color ?: JSObject.NULL)
    obj.put("duration", duration ?: JSObject.NULL)
    obj.put("isDetached", isDetached ?: JSObject.NULL)
    obj.put("isPartOfSeries", isPartOfSeries)
    obj.put("birthdayContactIdentifier", birthdayContactIdentifier ?: JSObject.NULL)
    obj.put("status", status ?: JSObject.NULL)
    obj.put("creationDate", creationDate ?: JSObject.NULL)
    obj.put("lastModifiedDate", lastModifiedDate ?: JSObject.NULL)
    attendees.let { attendees ->
        val attendeesJSArray = JSArray()
        attendees.forEach { attendee ->
            val attendeeObj = JSObject()
            attendeeObj.put("email", attendee.email ?: JSObject.NULL)
            attendeeObj.put("name", attendee.name ?: JSObject.NULL)
            attendeeObj.put("role", attendee.relationship ?: JSObject.NULL)
            attendeeObj.put("status", attendee.status ?: JSObject.NULL)
            attendeeObj.put("type", attendee.type ?: JSObject.NULL)
            attendeesJSArray.put(attendeeObj)
        }
        obj.put("attendees", attendeesJSArray)
    }
    obj.put("timezone", timezone ?: JSObject.NULL)
    return obj
}
