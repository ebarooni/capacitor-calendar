# Migrating to 9.0.0

## Capacitor 9

The plugin now needs Capacitor 9. The peer dependency is `@capacitor/core >= 9.0.0`.

- iOS: the minimum deployment target is iOS 16.0.
- Android: `minSdkVersion` is 26 and `compileSdkVersion` is 37. The plugin uses AGP 9.4.1 and Gradle 9.8.2.
- Swift Package Manager: the plugin depends on `https://github.com/ionic-team/capacitor.git` (product `Capacitor` of package `capacitor`), not on `capacitor-swift-pm`. The `Cordova` product is no longer a dependency.

### Migration

1. Update your app to Capacitor 9. Follow the [Capacitor 9 update guide](https://capacitorjs.com/docs/updating/9-0).
2. Run `npm install @ebarooni/capacitor-calendar@latest` and `npx cap sync`.
3. To stay on Capacitor 8, install `@ebarooni/capacitor-calendar@latest-8`.

## Named result interfaces

Each method that resolves a value now resolves a named `*Result` interface. The interface is the resolved value. It is not wrapped in another `{ result: ... }`.

These methods only change their TypeScript return type. The resolved JSON does not change.

| Method                             | New return type                        |
| :--------------------------------- | :------------------------------------- |
| `checkPermission(...)`             | `CheckPermissionResult`                |
| `requestPermission(...)`           | `RequestPermissionResult`              |
| `requestWriteOnlyCalendarAccess()` | `RequestWriteOnlyCalendarAccessResult` |
| `requestReadOnlyCalendarAccess()`  | `RequestReadOnlyCalendarAccessResult`  |
| `requestFullCalendarAccess()`      | `RequestFullCalendarAccessResult`      |
| `requestFullRemindersAccess()`     | `RequestFullRemindersAccessResult`     |
| `modifyEventWithPrompt(...)`       | `ModifyEventWithPromptResult`          |
| `deleteEventWithPrompt(...)`       | `DeleteEventWithPromptResult`          |

## Changed result shapes

Eight methods resolve a different JSON shape on Android and iOS. There are no deprecated fields: read the new keys.

| Method                      | Before (8.x)                                                                 | After (9.0.0)                                                    |
| :-------------------------- | :--------------------------------------------------------------------------- | :--------------------------------------------------------------- |
| `listCalendars()`           | `{ result: Calendar[] }`                                                     | `{ calendars: Calendar[] }`                                      |
| `getDefaultCalendar(...)`   | `{ result: Calendar \| null }`                                               | `{ calendar: Calendar \| null }`                                 |
| `checkAllPermissions()`     | `{ result: { readCalendar, writeCalendar, readReminders, writeReminders } }` | `{ readCalendar, writeCalendar, readReminders, writeReminders }` |
| `requestAllPermissions()`   | `{ result: { readCalendar, writeCalendar, readReminders, writeReminders } }` | `{ readCalendar, writeCalendar, readReminders, writeReminders }` |
| `deleteEventsById(...)`     | `{ result: { deleted, failed } }`                                            | `{ deleted, failed }`                                            |
| `deleteRemindersById(...)`  | `{ result: { deleted, failed } }`                                            | `{ deleted, failed }`                                            |
| `getRemindersLists()`       | `{ result: RemindersList[] }`                                                | `{ remindersLists: RemindersList[] }`                            |
| `getDefaultRemindersList()` | `{ result: RemindersList \| null }`                                          | `{ remindersList: RemindersList \| null }`                       |

The reminders methods `getRemindersLists()` and `getDefaultRemindersList()` are iOS only, so only iOS code needs to change for them.

The return types are `ListCalendarsResult`, `GetDefaultCalendarResult` (new), `CheckAllPermissionsResult`, `RequestAllPermissionsResult`, `DeleteEventsByIdResult`, `DeleteRemindersByIdResult`, `GetRemindersListsResult` and `GetDefaultRemindersListResult`. Each type is the resolved value. `CheckAllPermissionsResult` and `RequestAllPermissionsResult` are interfaces with one property per scope, not `Record` type aliases. If you typed a variable with one of these names to hold the inner value, the name now fits the whole result.

### Migration

```ts
// Before
const { result: calendars } = await CapacitorCalendar.listCalendars();
const { result: defaultCalendar } = await CapacitorCalendar.getDefaultCalendar();
const { result: states } = await CapacitorCalendar.checkAllPermissions();
const { result: requested } = await CapacitorCalendar.requestAllPermissions();
const { result: events } = await CapacitorCalendar.deleteEventsById({ ids });
const { result: reminders } = await CapacitorCalendar.deleteRemindersById({ ids });
const { result: remindersLists } = await CapacitorCalendar.getRemindersLists();
const { result: defaultRemindersList } = await CapacitorCalendar.getDefaultRemindersList();
console.log(events.deleted, events.failed);

// After
const { calendars } = await CapacitorCalendar.listCalendars();
const { calendar: defaultCalendar } = await CapacitorCalendar.getDefaultCalendar();
const states = await CapacitorCalendar.checkAllPermissions();
const requested = await CapacitorCalendar.requestAllPermissions();
const { deleted, failed } = await CapacitorCalendar.deleteEventsById({ ids });
const reminders = await CapacitorCalendar.deleteRemindersById({ ids });
const { remindersLists } = await CapacitorCalendar.getRemindersLists();
const { remindersList: defaultRemindersList } = await CapacitorCalendar.getDefaultRemindersList();
console.log(deleted, failed);
```

## Android resolves `null` instead of leaving out keys

On Android, these values now resolve `null`, like on iOS. Before, the key was missing, so the value was `undefined`:

- `calendar` from `getDefaultCalendar(...)` when there is no default calendar
- calendar fields without a value from `listCalendars()` and `getDefaultCalendar(...)`, for example `colorName`, `isImmutable`, `type`, `isSubscribed` and `source`
- `result` from `modifyEventWithPrompt(...)`
- `ics` from `createEvent(...)`, and `ics` and `id` from `createEventWithPrompt(...)`
- event fields without a value from `listEventsInRange(...)`, `getEventById(...)` and the `created` and `updated` events of the `calendarChanged` listener, for example `location`, `url`, `description`, `organizer`, `color`, `duration`, `creationDate` and `timezone`, and the attendee fields `email`, `name`, `role`, `status` and `type`

Code that checks `=== undefined` or `'key' in result` for these values must check for `null` instead. `== null` and `??` work for both.
