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

## Changed result type names

The JSON does not change. The meaning of these type names changes. Each name is now the full resolved value, with a `result` property.

| Type                          | Before                                             | After                                                          |
| :---------------------------- | :------------------------------------------------- | :------------------------------------------------------------- |
| `CheckAllPermissionsResult`   | `Record<CalendarPermissionScope, PermissionState>` | `{ result: Record<CalendarPermissionScope, PermissionState> }` |
| `RequestAllPermissionsResult` | `Record<CalendarPermissionScope, PermissionState>` | `{ result: Record<CalendarPermissionScope, PermissionState> }` |
| `DeleteEventsByIdResult`      | `{ deleted: string[]; failed: string[] }`          | `{ result: { deleted: string[]; failed: string[] } }`          |
| `DeleteRemindersByIdResult`   | `{ deleted: string[]; failed: string[] }`          | `{ result: { deleted: string[]; failed: string[] } }`          |

`CheckAllPermissionsResult` and `RequestAllPermissionsResult` are now interfaces in their own files. They are still exported from the package root.

### Migration

If you typed a variable with one of these names, type it with the inner value instead:

```ts
// Before
const states: CheckAllPermissionsResult = (await CapacitorCalendar.checkAllPermissions()).result;

// After
const states: CheckAllPermissionsResult['result'] = (await CapacitorCalendar.checkAllPermissions()).result;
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
