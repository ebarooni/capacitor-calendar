# Changelog

All notable changes to this project will be documented in this file.

This project adheres to [Semantic Versioning](https://semver.org/spec/v2.0.0.html).

## Contents

- [Version 9.x.x](#version-9xx)
  - [9.0.0](#900)
- [Version 8.x.x](#version-8xx)
  - [8.12.1](#8121)
  - [8.12.0](#8120)
  - [8.11.0](#8110)
  - [8.10.0](#8100)
  - [8.9.0](#890)
  - [8.8.0](#880)
  - [8.7.1](#871)
  - [8.7.0](#870)
  - [8.6.0](#860)
  - [8.5.0](#850)
  - [8.4.0](#840)
  - [8.3.0](#830)
  - [8.2.0](#820)
  - [8.1.0](#810)
  - [8.0.2](#802)
  - [8.0.1](#801)
  - [8.0.0](#800)
- [Version 7.x.x](#version-7xx)
  - [7.2.0](#720)
  - [7.1.0](#710)
  - [7.0.0](#700)
- [Version 6.x.x](#version-6xx)
  - [6.7.2](#672)
  - [6.7.1](#671)
  - [6.7.0](#670)
  - [6.6.1](#661)
  - [6.6.0](#660)
  - [6.5.0](#650)
  - [6.4.1](#641)
  - [6.4.0](#640)
  - [6.3.0](#630)
  - [6.2.0](#620)
  - [6.1.0](#610)
  - [6.0.0](#600)
- [Version 5.x.x](#version-5xx)
  - [5.5.0](#550)
  - [5.4.1](#541)
  - [5.4.0](#540)
  - [5.3.0](#530)
  - [5.2.0](#520)
  - [5.1.0](#510)
  - [5.0.0](#500)

# Version 9.x.x

Changelogs for the versions supporting Capacitor 9.

## 9.0.0

See [BREAKING.md](BREAKING.md#900) for migration steps.

### Added

- Named result interfaces for every method that resolves a value: `CheckPermissionResult`, `RequestPermissionResult`, `RequestWriteOnlyCalendarAccessResult`, `RequestReadOnlyCalendarAccessResult`, `RequestFullCalendarAccessResult`, `RequestFullRemindersAccessResult`, `GetDefaultCalendarResult`, `ModifyEventWithPromptResult` and `DeleteEventWithPromptResult`

### Changed

- **Breaking:** the plugin needs Capacitor 9. The minimum targets are iOS 16 and Android API 26
- **Breaking:** `listCalendars()` resolves `{ calendars }` instead of `{ result }`
- **Breaking:** `getDefaultCalendar(...)` resolves `{ calendar }` instead of `{ result }`
- **Breaking:** `checkAllPermissions()` and `requestAllPermissions()` resolve the permission states at the top level instead of under `result`. `CheckAllPermissionsResult` and `RequestAllPermissionsResult` are interfaces with one property per scope
- **Breaking:** `deleteEventsById(...)` and `deleteRemindersById(...)` resolve `{ deleted, failed }` instead of `{ result: { deleted, failed } }`
- **Breaking:** iOS: `getRemindersLists()` resolves `{ remindersLists }` and `getDefaultRemindersList()` resolves `{ remindersList }` instead of `{ result }`

### Fixed

- Android: `getDefaultCalendar(...)` resolves `calendar: null` when there is no default calendar. Before, the key was missing
- Android: calendars from `listCalendars()` and `getDefaultCalendar(...)` include fields without a value as `null`, like on iOS. Before, those keys were missing
- Android: `modifyEventWithPrompt(...)` resolves `result: null`, `createEvent(...)` resolves `ics: null`, and `createEventWithPrompt(...)` resolves `ics: null` and `id: null`, as documented. Before, those keys were missing
- Android: events from `listEventsInRange(...)`, `getEventById(...)` and the `calendarChanged` listener include fields without a value as `null`, like on iOS. This includes attendee fields. Before, those keys were missing

# Version 8.x.x

Changelogs for the versions supporting Capacitor 8.

## 8.12.1

### Fixed

- iOS `modifyReminder`: a field passed as `null` now clears that field, as documented since 8.7.0. Before, iOS ignored `null` for `startDate`, `dueDate`, `completionDate`, `notes`, `url`, `location`, `recurrence`, and `alerts`.

## 8.12.0

### Added

- Web: `getCalendarLinks(...)` builds "add event" links for Google Calendar, Outlook.com, Microsoft 365, and Yahoo Calendar
- Web: `shareIcsFile(...)` opens the share sheet for an `.ics` file, and downloads the file when the browser cannot share files
- Web: `createIcsFile(...)` builds one `.ics` file for many events, or a cancel file (`method: 'CANCEL'`)
- Web: optional `uid` and `sequence` on `CreateEventOptions`, so re-imported files update or cancel an event
- Web: optional `skipPrompt` on `CreateEventWithPromptOptions`
- Web: optional `provider` on `OpenCalendarOptions` opens the day view of Google Calendar, Outlook.com, or Microsoft 365 in a new tab
- Android, iOS: `startListening(...)`, `stopListening()` and the `calendarChanged` listener report calendar changes in a time window. The event lists the created and updated events, the deleted ids, `calendarsChanged`, and (iOS) `remindersChanged`

### Changed

- Web: the message of unimplemented methods now names the web alternatives. The error code is unchanged

### Fixed

- Web: folded `.ics` continuation lines were one octet longer than the 75-octet limit of RFC 5545
- Android: `createEvent(...)` with `recurrence` stored `DTEND` instead of `DURATION`. Then `deleteEvent(...)` with `span: THIS_EVENT` failed with `EB-CLDR-0004` for an occurrence
- Android: `deleteEvent(...)` with `span: THIS_EVENT` on a local series (no sync id) removed all occurrences from the instance list. It now adds the occurrence to `EXDATE`
- Android: `deleteEvent(...)` with `span: THIS_AND_FUTURE_EVENTS` did not remove the later occurrences from the instance list
- iOS rejects with `Calendar access was denied.` (`EB-CLDR-0020`) when EventKit reports `eventStoreNotAuthorized`. Before, this case rejected with `EB-CLDR-0004`. Permission request methods resolve `denied` for this case and do not reject
- iOS rejects with `EB-CLDR-0005` for a missing view controller and for an already open calendar chooser. Before, these had no `EB-CLDR` code
- iOS unhandled permission status now rejects with `EB-CLDR-0004`. Before, it had no code
- iOS rejects a missing `id` with `List ID must be provided.` for `updateRemindersList` and `deleteRemindersList`, and with `Reminder ID must be provided.` for reminder methods. Before, these used `Event ID must be provided.`. The code stays `EB-CLDR-0001`

## 8.11.0

### Added

- iOS support for optional `instanceDate` on `deleteEvent` and `deleteEventWithPrompt`, and new optional `instanceDate` on `ModifyEventOptions` and `ModifyEventWithPromptOptions` (iOS), to target one occurrence of a recurring event. If omitted, the first occurrence is the target, as before
- `getEventById(...)` on Android and iOS. It returns `{ event }` for an id, with `event` set to `null` when none exists
- Optional `calendarIds` on `ListEventsInRangeOptions`. It limits the search to the given calendars. If omitted or empty, all calendars are searched, as before. An unknown calendar id rejects with `EB-CLDR-0002` on both platforms
- `EventRecurrenceRule` is now exported from the package entry

### Fixed

- iOS `modifyEvent` keeps the recurrence of an event when `recurrence` is omitted
- iOS `modifyEventWithPrompt` now applies `recurrence`
- Android `modifyEvent` rejects with `Event not found.` (`EB-CLDR-0002`) when no event exists for `id`
- Android and iOS event methods reject an invalid or missing `recurrence.frequency` with `Invalid frequency.` or `Frequency must be provided.` (`EB-CLDR-0001`)
- iOS `modifyEvent` rejects with `Recurrence cannot be changed for a single occurrence. Use THIS_AND_FUTURE_EVENTS.` (`EB-CLDR-0001`) when `recurrence` is set with `instanceDate` and `THIS_EVENT` on a recurring event. Before, this call was not possible

## 8.10.0

### Added

- Structured reject codes `EB-CLDR-0001` (`CapacitorCalendarErrorCode.InvalidArgument`), `EB-CLDR-0002` (`CapacitorCalendarErrorCode.NotFound`), `EB-CLDR-0004` (`CapacitorCalendarErrorCode.IoError`), and `EB-CLDR-0005` (`CapacitorCalendarErrorCode.NotSupported`) on matching Android and iOS rejects
- Structured reject code `EB-CLDR-0020` (`CapacitorCalendarErrorCode.PermissionDenied`) on Android when a calendar operation fails with a permission error. Permission check and request APIs still resolve `"denied"` on Android and iOS; they do not reject with `0020`. The enum is exported for all platforms

### Fixed

- Android rejects a present but non-numeric or empty event `id` with `Invalid event ID.` (`EB-CLDR-0001`) instead of the missing-id message
- Android `listCalendars` and `getDefaultCalendar` now report `allowsContentModifications` from the calendar access level ([#305](https://github.com/ebarooni/capacitor-calendar/issues/305))

## 8.9.0

### Added

- Structured reject code `EB-CLDR-0100` (`CapacitorCalendarErrorCode.MissingDeclaration`) when a required Info.plist usage description or AndroidManifest permission is missing

## 8.8.0

### Added

- MCP `docs://web-behavior` resource (export-only web model)
- Web ICS `duration` support (`endDate` wins when both set; same-day all-day durations bump to a one-day exclusive `DTEND`)
- Web `createEventWithPrompt` (confirm dialog → ICS; cancel resolves with `ics: null`)
- `autoDownloadIcsFile` option on Web create paths (`createEvent` default `false`; `createEventWithPrompt` default `true`)
- `icsFileName` and `promptMessage` on `CreateEventWithPromptOptions` (Web)
- `GetRemindersListsResult` for `getRemindersLists(...)`
- `GetDefaultRemindersListResult` for `getDefaultRemindersList(...)`
- `DeleteReminderWithPromptResult` for `deleteReminderWithPrompt(...)`
- Optional `Calendar.colorName` (`SystemColorName | null`) on calendar/list payloads (`null` on Android)
- `SystemColorName` for named system colors used in color write/read

### Changed

- Document Web ICS limits and that permission APIs stay unimplemented on Web
- Align `EventRecurrenceRule` `@platform` tags with the Web ICS builder
- Example app: toast after ICS download; disable unsupported Web actions; enable prompt path on Web
- Example app: reminders list color select (named, hex, or omit) for create/update reminders list
- Example app: calendar color select marks named colors valid for create/modify calendar (Android stays hex-only; create event stays hex)
- Example app: Methods / Options tabs — IDs and method buttons on Methods; Options has global recurring-event fields plus per-method accordions with independent title/color fields
- Example app: split method wire-up into `src/js/methods/` with shared helpers in `src/js/utils/`
- Example app: list methods populate pickable result selects; create/update paths write returned ids into the matching Methods ID fields
- `ModifyEventWithPromptOptions` no longer extends create-prompt options (avoids Web-only fields in modify docs)
- `fetchAllRemindersSources(...)` now returns `FetchAllCalendarSourcesResult` (same `{ result }` shape)
- Reminders JSDoc: `sourceId` / `commit` wording, list color named|hex write and hex/`colorName` read, priority `0`–`9`, and Android-null fields on `RemindersList`
- `createRemindersList` / `updateRemindersList` / `createCalendar` / `modifyCalendar` `color` accepts a `SystemColorName` or hex `#RRGGBB` / `#RRGGBBAA`; invalid values reject with `Invalid color format.` (see [BREAKING.md](BREAKING.md#880))
- iOS calendar create/modify uses the same named|hex parse path as reminders lists; Android calendar color stays hex-only (named rejects); omit-on-create for calendars remains `#007AFF`

### Fixed

- Align reminders Info.plist `@permissions` rows to `iOS 13-16` for `NSRemindersUsageDescription`
- Web `createEventWithPrompt` confirm time summary uses the same end resolution as ICS export
- Web confirm default title collapses newlines to one line
- `UpdateRemindersListOptions.color` `@since` tag (`8.2.0`)
- iOS hex color parsing rejects non-hex digits (previously could resolve to black)

## 8.7.1

### Fixed

- Android `createEvent` / `modifyEvent`: all-day events now use UTC midnight and an exclusive end day, so the same local-day timestamps match iOS ([#282](https://github.com/ebarooni/capacitor-calendar/issues/282)). Callers that previously passed Android-only UTC-midnight workarounds should use inclusive local-day timestamps like iOS.

## 8.7.0

### Added

- `CreateReminderResult` for `createReminder(...)`
- `GetReminderByIdResult` for `getReminderById(...)`
- `GetRemindersFromListsResult` for `getRemindersFromLists(...)`
- Optional `commit` on iOS for `createReminder(...)`, `modifyReminder(...)`, and `deleteReminder(...)` (default `true`; pass `false` to batch with `CapacitorCalendar.commit()`)
- Clearable optional fields on `modifyReminder(...)`: pass `null` to clear `notes`, `url`, `location`, `alerts`, `recurrence`, `startDate`, `dueDate`, or `completionDate` (`alerts` also clears with `[]`; clearing both dates in one call also clears alerts)

### Changed

- iOS reminder recurrence uses string `RecurrenceFrequency` on create, modify, and read (see [BREAKING.md](BREAKING.md#870))

### Fixed

- iOS `createReminder` / `modifyReminder` now apply `recurrence.end`
- iOS `createReminder` / `modifyReminder` reject invalid or non-string `frequency` with `Invalid frequency.`
- iOS reminder and event recurrence parsing accepts JS numbers whether bridged as `Int` or `Double` (`interval`, `end`, and related fields)
- Deprecated `ReminderRecurrenceFrequency` docs now point at string values (`'daily'`, …) instead of `RecurrenceFrequency.DAILY`
- iOS reminder `alerts` docs now match create and modify (including the 2-alert limit), and clarify that offsets are relative to `startDate`
- iOS `createReminder` / `modifyReminder` set `startDate` from `dueDate` when start is omitted (relative alerts use start; iOS also requires a start when a due date is set)

## 8.6.0

### Added

- `CalendarEvent.masterId` on events returned by `listEventsInRange(...)` so apps can distinguish series masters from exception rows (Android; always `null` on iOS and web)
- `CalendarEvent.calendarItemExternalIdentifier` on events returned by `listEventsInRange(...)` (iOS stable external / cross-device id; always `null` on Android and web)
- `CalendarEvent.seriesStartDate` on events returned by `listEventsInRange(...)` so apps can read when a recurring series begins (equals `startDate` for one-off events; iOS detached may fall back to `startDate`)
- `CalendarEvent.isPartOfSeries` on events returned by `listEventsInRange(...)` so apps can detect recurring-series membership (Android, iOS)
- `ListEventsInRangeResult` for `listEventsInRange(...)`

### Fixed

- `CreateEventResult.ics` is now always `null` on Android and iOS (was omitted / `undefined`)
- `listEventsInRange(...)` on iOS now returns `isAllDay` (was incorrectly keyed as `allDay`)
- Android `listEventsInRange(...)` treats `ORIGINAL_ID` of `0` as absent when deriving `masterId` and `isPartOfSeries`

## 8.5.0

### Added

- Web support for `createEvent(...)` — returns an `.ics` `File` as `CreateEventResult.ics` (`id` is always `null` on web; no system calendar write or auto-download)
- `CreateEventResult` for `createEvent(...)`
- `CreateEventWithPromptResult` for `createEventWithPrompt(...)`
- `CreateEventOptions.icsFileName` for web `.ics` downloads
- `downloadIcsFile(...)` helper to download an `.ics` `File` in the browser

### Changed

- `CreateEventResult.id` is now `string | null` (was `string`). Native still returns a string; web always returns `null`. Narrow the type when assuming a system event id.

## 8.4.0

### Added

- `CheckPermissionOptions` for `checkPermission(...)`
- `RequestPermissionOptions` for `requestPermission(...)`
- `SelectCalendarsWithPromptResult` for `selectCalendarsWithPrompt(...)`
- `ListCalendarsResult` for `listCalendars(...)`
- `GetDefaultCalendarOptions.useFallbackCalendar` for `getDefaultCalendar(...)` (when true, falls back to the first available calendar if there is no system default on Android and iOS)
- `FetchAllCalendarSourcesResult` for `fetchAllCalendarSources(...)`
- `CreateCalendarResult` for `createCalendar(...)`

### Fixed

- iOS `openCalendar(...)` no longer rejects when `canOpenURL` fails without a `calshow` query scheme (opens Calendar directly and reports launch failure)
- Android `checkAllPermissions()` response shape now nests permission states under `result` (matching iOS and the TypeScript contract)
- Android `checkPermission(...)` returns `"prompt"` for `readReminders` / `writeReminders` (aligned with `checkAllPermissions()`)
- iOS `selectCalendarsWithPrompt(...)` cancel now returns an empty `result` (Done still returns the selected calendars)
- iOS `selectCalendarsWithPrompt(...)` no longer leaves a Promise hanging when called again while the chooser is open (new call is rejected)
- Android `requestAllPermissions()` now reports `readCalendar` from the read permission state (aligned with `checkAllPermissions()`)
- Android `requestPermission(...)` distinguishes a missing scope (`Scope must be provided.`) from an invalid scope (`Invalid scope.`)
- Android `deleteCalendar(...)` for calendars created via `createCalendar(...)` (sync-adapter URI)
- Android calendar color reads emit `#RRGGBB` / `#RRGGBBAA` (aligned with iOS; was `#AARRGGBB`)
- Android 8-digit hex color inputs parse as RRGGBBAA (aligned with iOS)
- Android `createCalendar(...)` no longer requires `color`
- `modifyCalendar(...)` with only `id` is rejected on Android and iOS
- iOS `modifyCalendar(...)` rejects calendars that do not allow content modifications
- Calendar missing-id errors no longer say `Event ID must be provided.`

### Changed

- `OpenCalendarOptions.date` is optional and documented as milliseconds since the epoch (defaults to now)
- Documented platform limits for calendar permission request methods
- `Calendar.title` and `Calendar.color` are `string | null` (matching runtime nullability)
- Documented permission and empty/null behavior for `listCalendars(...)`, `getDefaultCalendar(...)`, `fetchAllCalendarSources(...)`, and `selectCalendarsWithPrompt(...)`
- `createCalendar(...)` `color` is optional on Android and iOS and defaults to `#007AFF`
- iOS `createCalendar(...)` uses iCloud then local when `sourceId` is omitted; an unknown `sourceId` is rejected
- Android `modifyCalendar(...)` updates both display name and internal name when `title` is set
- Shared calendar CRUD errors: missing/invalid calendar id, calendar not found, invalid color, and modify with no fields

## 8.3.0

### Added

- `span` option on Android for `deleteEvent(...)`, `deleteEventsById(...)`, and `deleteEventWithPrompt(...)`
- Optional `instanceDate` on `DeleteEventOptions` and `DeleteEventWithPromptOptions` (Android; omit with `THIS_AND_FUTURE_EVENTS` to delete the whole series)
- `commit` option on iOS for `deleteEvent(...)`, `deleteEventsById(...)`, and `deleteEventWithPrompt(...)`

### Fixed

- Android recurring delete: `THIS_EVENT` cancels one occurrence; `THIS_AND_FUTURE_EVENTS` truncates the series or deletes it when `instanceDate` is omitted

## 8.2.0

### Added

- Method to delete reminders lists on iOS with `deleteRemindersList(...)`
- Method to update reminders lists on iOS with `updateRemindersList(...)`

## 8.1.0

### Added

- Method to create reminders lists on iOS with `createRemindersList(...)`

## 8.0.2

### Fixed

- `modifyEvent` on Android was not updating `location`

## 8.0.1

### Fixed

- Deprecated `proguard-android.txt`

## 8.0.0

### Added

- Support for recurring events on Android and iOS
- Recurrence rules for `createEvent` and `createEventWithPrompt`
- Recurrence support for `modifyEvent` and `modifyEventWithPrompt`
- Listing recurring event instances correctly using expanded event occurrences on Android

### Changed

- `listEventsInRange` on Android now returns all event occurrences within the given range, including recurring events
- Recurring events on Android now correctly use `DURATION` instead of `DTEND`
- Improved consistency between iOS and Android for recurring event behavior

# Version 7.x.x

Changelogs for the versions supporting Capacitor 7.

## 7.2.0

### Added

- `modifyCalendar` on Android and iOS
- `deleteReminderWithPrompt` on iOS

## 7.1.0

### Added

- `commit()` method to apply changes to the calendar at a later time
- `createCalendar` on Android
- `deleteCalendar` on Android
- `deleteReminder` on iOS to delete a single reminder
- `getReminderById` on iOS
- `deleteEvent` on Android and iOS
- `deleteEventWithPrompt` on Android and iOS

### Changed

- `checkPermission` takes `CalendarPermissionScope` as `scope` instead of `PluginPermission`
- `checkAllPermissions` returns `{ result: CheckAllPermissionsResult; }` instead of `PluginPermissionsMap`
- `requestPermission` takes `CalendarPermissionScope` as `scope` instead of `PluginPermission`
- `requestAllPermissions` returns `{ result: RequestAllPermissionsResult; }` instead of `PluginPermissionsMap`
- `requestAllPermissions` is marked as deprecated
- `requestPermission` is marked as deprecated
- Replaced `alertOffsetInMinutes`, `notes`, and `eventIdOptional` in `createEventWithPrompt`
- `createEventWithPrompt` on Android no longer returns an id (`eventIdOptional` removed)

### Removed

- `PluginPermissionsMap`
- `PluginPermission`

## 7.0.0

### Added

- Support for Capacitor 7
- SPM support on iOS

### Removed

- Angular example app

# Version 6.x.x

Changelogs for the versions supporting Capacitor 6.

## 6.7.2

### Fixed

- Android build error related to Kotlin version

## 6.7.1

### Added

- `eventIdOptional` property to `createEventWithPrompt` on Android

## 6.7.0

### Added

- Modifying reminders on iOS

### Fixed

- Return type of `modifyEvent` on iOS

## 6.6.1

### Fixed

- Serialization error for calendar events on iOS

## 6.6.0

### Added

- Color to calendar object
- Modify events programmatically
- Modify events with prompt
- Method for fetching available calendar sources on iOS

### Fixed

- Not being able to read event color
- Not being able to read events timezone
- Error when creating event

### Removed

- Support for Capacitor 5 (this plugin will no longer receive updates for it)

## 6.5.0

### Added

- URL and notes to create options in `createEvent` and `createEventWithPrompt`
- Ability to set multiple alarms when creating events in `createEvent` and `createEventWithPrompt`

### Fixed

- `requestFullCalendarAccess` on Android was not functional

## 6.4.1

### Changed

- `getDefaultCalendar` now returns null when there is no default calendar, instead of throwing an error
- `getDefaultRemindersList` now returns null when there is no default list, instead of throwing an error

## 6.4.0

### Added

- New methods to request runtime permissions, alongside the existing permission constants

### Fixed

- `createEventWithPrompt` throwing error because of undefined event id

## 6.3.0

### Added

- Fetch reminders from selected or all reminder lists (iOS)
- Delete reminders by id (iOS)

### Fixed

- Using `isAllDay` with `createEventWithPrompt` on Android was not functional

## 6.2.0

### Added

- Create calendars (iOS)
- Delete calendars (iOS)

### Fixed

- `listCalendars` on Android returning calendar id of type number instead of string
- `createEventWithPrompt` on Android was not using all options
- `createEventWithPrompt` and `selectCalendarsWithPrompt` were throwing an error instead of returning an empty array on cancel

## 6.1.0

### Added

- Alarm support for created events

### Changed

- `createEventWithPrompt` now accepts options

### Fixed

- Misplaced code in plugin iOS implementation
- Example app missing permissions for contact on iOS 16 and lower
- Permissions documentation on iOS incomplete for iOS 16 and lower

## 6.0.0

### Added

- Check permissions
- Check all permissions
- Request permissions
- Request all permissions
- Create event with prompt
- Create event programmatically
- Select calendars with prompt (iOS)
- List calendars
- Get default calendar
- Get all reminders lists (iOS)
- Get default reminders list (iOS)
- Create reminder (iOS)
- Open calendars app
- Open reminders app (iOS)
- List events in a specified date range
- Delete events by ID

# Version 5.x.x

Changelogs for the versions supporting Capacitor 5.

## 5.5.0

### Added

- URL and notes to create options in `createEvent` and `createEventWithPrompt`
- Ability to set multiple alarms when creating events in `createEvent` and `createEventWithPrompt`

### Fixed

- `requestFullCalendarAccess` on Android was not functional

## 5.4.1

### Changed

- `getDefaultCalendar` now returns null when there is no default calendar, instead of throwing an error
- `getDefaultRemindersList` now returns null when there is no default list, instead of throwing an error

## 5.4.0

### Added

- New methods to request runtime permissions, alongside the existing permission constants

### Fixed

- `createEventWithPrompt` throwing error because of undefined event id

## 5.3.0

### Added

- Fetch reminders from selected or all reminder lists (iOS)
- Delete reminders by id (iOS)

### Fixed

- Using `isAllDay` with `createEventWithPrompt` on Android was not functional

## 5.2.0

### Added

- Create calendars (iOS)
- Delete calendars (iOS)

### Fixed

- `listCalendars` on Android returning calendar id of type number instead of string
- `createEventWithPrompt` on Android was not using all options
- `createEventWithPrompt` and `selectCalendarsWithPrompt` were throwing an error instead of returning an empty array on cancel

## 5.1.0

### Added

- Alarm support for created events

### Changed

- `createEventWithPrompt` now accepts options

### Fixed

- Misplaced code in plugin iOS implementation
- Example app missing permissions for contact on iOS 16 and lower
- Permissions documentation on iOS incomplete for iOS 16 and lower

## 5.0.0

### Added

- Check permissions
- Check all permissions
- Request permissions
- Request all permissions
- Create event with prompt
- Create event programmatically
- Select calendars with prompt (iOS)
- List calendars
- Get default calendar
- Get all reminders lists (iOS)
- Get default reminders list (iOS)
- Create reminder (iOS)
- Open calendars app
- Open reminders app (iOS)
- List events in a specified date range
- Delete events by ID
