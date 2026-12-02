package dev.barooni.capacitor.calendar.models.results

import com.getcapacitor.JSArray
import com.getcapacitor.JSObject
import dev.barooni.capacitor.calendar.models.data.CalendarInfo
import dev.barooni.capacitor.calendar.models.templates.JSResult

data class ListCalendarsResult(
    private val calendars: List<CalendarInfo>,
) : JSResult {
    override fun toJSON(): JSObject {
        val result = JSObject()
        result.put("calendars", calendarsToJSArray())
        return result
    }

    private fun calendarsToJSArray(): JSArray {
        val array = JSArray()
        calendars.forEach { calendar -> array.put(calendar.toJSObject()) }
        return array
    }
}

/**
 * `JSObject.put(key, null)` removes the key, so nullable fields use `JSObject.NULL`
 * to resolve `null` in JS, like iOS.
 */
internal fun CalendarInfo.toJSObject(): JSObject {
    val obj = JSObject()
    obj.put("id", id)
    obj.put("title", title ?: JSObject.NULL)
    obj.put("internalTitle", internalName ?: JSObject.NULL)
    obj.put("color", color ?: JSObject.NULL)
    obj.put("colorName", JSObject.NULL)
    obj.put("isImmutable", JSObject.NULL)
    obj.put("allowsContentModifications", allowsContentModifications ?: JSObject.NULL)
    obj.put("type", JSObject.NULL)
    obj.put("isSubscribed", JSObject.NULL)
    obj.put("source", JSObject.NULL)
    obj.put("visible", visible ?: JSObject.NULL)
    obj.put("accountName", accountName ?: JSObject.NULL)
    obj.put("ownerAccount", ownerAccount ?: JSObject.NULL)
    obj.put("maxReminders", maxReminders ?: JSObject.NULL)
    obj.put("location", location ?: JSObject.NULL)
    return obj
}
