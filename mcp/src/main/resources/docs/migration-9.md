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

## Flat results for permission maps and bulk deletes

On Android and iOS, these methods resolve their values at the top level. The `result` wrapper is gone.

| Method                     | Before                                                                       | After                                                            |
| :------------------------- | :--------------------------------------------------------------------------- | :--------------------------------------------------------------- |
| `checkAllPermissions()`    | `{ result: { readCalendar, writeCalendar, readReminders, writeReminders } }` | `{ readCalendar, writeCalendar, readReminders, writeReminders }` |
| `requestAllPermissions()`  | `{ result: { readCalendar, writeCalendar, readReminders, writeReminders } }` | `{ readCalendar, writeCalendar, readReminders, writeReminders }` |
| `deleteEventsById(...)`    | `{ result: { deleted, failed } }`                                            | `{ deleted, failed }`                                            |
| `deleteRemindersById(...)` | `{ result: { deleted, failed } }`                                            | `{ deleted, failed }`                                            |

The type names `CheckAllPermissionsResult`, `RequestAllPermissionsResult`, `DeleteEventsByIdResult` and `DeleteRemindersByIdResult` still describe the same object. That object is now the resolved value. `CheckAllPermissionsResult` and `RequestAllPermissionsResult` are interfaces with one property per scope, not `Record` type aliases. They are still exported from the package root.

### Migration

```ts
// Before
const { result: states } = await CapacitorCalendar.checkAllPermissions();
const { result } = await CapacitorCalendar.deleteEventsById({ ids });
console.log(result.deleted, result.failed);

// After
const states = await CapacitorCalendar.checkAllPermissions();
const { deleted, failed } = await CapacitorCalendar.deleteEventsById({ ids });
console.log(deleted, failed);
```

## `listCalendars()` resolves `calendars`

On Android and iOS, `listCalendars()` resolves `{ calendars }` instead of `{ result }`.

```ts
// Before
const { result: calendars } = await CapacitorCalendar.listCalendars();

// After
const { calendars } = await CapacitorCalendar.listCalendars();
```

## `getDefaultCalendar(...)` resolves `calendar`

On Android and iOS, `getDefaultCalendar(...)` resolves `{ calendar }` instead of `{ result }`. The return type is the new `GetDefaultCalendarResult`.

```ts
// Before
const { result: defaultCalendar } = await CapacitorCalendar.getDefaultCalendar();

// After
const { calendar: defaultCalendar } = await CapacitorCalendar.getDefaultCalendar();
```

The reminders methods `getRemindersLists()` and `getDefaultRemindersList()` still resolve `{ result }`.

See the [CHANGELOG](https://github.com/ebarooni/capacitor-calendar/blob/main/CHANGELOG.md#900).
