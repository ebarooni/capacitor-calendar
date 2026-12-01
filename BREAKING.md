# Breaking Changes

Breaking changes by release, with migration steps.
See [CHANGELOG.md](CHANGELOG.md) for the full release history.

## Contents

- [Version 9.x.x](#version-9xx)
  - [9.0.0](#900)
- [Version 8.x.x](#version-8xx)
  - [8.8.0](#880)
  - [8.7.0](#870)

# Version 9.x.x

## 9.0.0

### Capacitor 9

The plugin now needs Capacitor 9. The peer dependency is `@capacitor/core >= 9.0.0`.

- iOS: the minimum deployment target is iOS 16.0.
- Android: `minSdkVersion` is 26 and `compileSdkVersion` is 37. The plugin uses AGP 9.4.1 and Gradle 9.8.2.
- Swift Package Manager: the plugin depends on `https://github.com/ionic-team/capacitor.git` (product `Capacitor` of package `capacitor`), not on `capacitor-swift-pm`. The `Cordova` product is no longer a dependency.

#### Migration

1. Update your app to Capacitor 9. Follow the [Capacitor 9 update guide](https://capacitorjs.com/docs/updating/9-0).
2. Run `npm install @ebarooni/capacitor-calendar@latest` and `npx cap sync`.
3. To stay on Capacitor 8, install `@ebarooni/capacitor-calendar@latest-8`.

### Named result interfaces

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

### Flat results for permission maps and bulk deletes

On Android and iOS, these methods resolve their values at the top level. The `result` wrapper is gone.

| Method                     | Before                                                                       | After                                                            |
| :------------------------- | :--------------------------------------------------------------------------- | :--------------------------------------------------------------- |
| `checkAllPermissions()`    | `{ result: { readCalendar, writeCalendar, readReminders, writeReminders } }` | `{ readCalendar, writeCalendar, readReminders, writeReminders }` |
| `requestAllPermissions()`  | `{ result: { readCalendar, writeCalendar, readReminders, writeReminders } }` | `{ readCalendar, writeCalendar, readReminders, writeReminders }` |
| `deleteEventsById(...)`    | `{ result: { deleted, failed } }`                                            | `{ deleted, failed }`                                            |
| `deleteRemindersById(...)` | `{ result: { deleted, failed } }`                                            | `{ deleted, failed }`                                            |

The type names `CheckAllPermissionsResult`, `RequestAllPermissionsResult`, `DeleteEventsByIdResult` and `DeleteRemindersByIdResult` still describe the same object. That object is now the resolved value. `CheckAllPermissionsResult` and `RequestAllPermissionsResult` are interfaces with one property per scope, not `Record` type aliases. They are still exported from the package root.

#### Migration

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

### `listCalendars()` resolves `calendars`

On Android and iOS, `listCalendars()` resolves `{ calendars }` instead of `{ result }`.

```ts
// Before
const { result: calendars } = await CapacitorCalendar.listCalendars();

// After
const { calendars } = await CapacitorCalendar.listCalendars();
```

### `getDefaultCalendar(...)` resolves `calendar`

On Android and iOS, `getDefaultCalendar(...)` resolves `{ calendar }` instead of `{ result }`. The return type is the new `GetDefaultCalendarResult`.

```ts
// Before
const { result: defaultCalendar } = await CapacitorCalendar.getDefaultCalendar();

// After
const { calendar: defaultCalendar } = await CapacitorCalendar.getDefaultCalendar();
```

The reminders methods `getRemindersLists()` and `getDefaultRemindersList()` still resolve `{ result }`.

See [CHANGELOG.md](CHANGELOG.md#900).

# Version 8.x.x

## 8.8.0

### Invalid reminders-list `color` rejects

On iOS, `createRemindersList(...)` and `updateRemindersList(...)` used to ignore unrecognized `color` strings (create left EventKit’s color unset; update left the list color unchanged).

Invalid values now reject with `Invalid color format.`, same as calendar color parsing. Valid input is a known system name (`blue`, …) or hex `#RRGGBB` / `#RRGGBBAA`.

#### Before

```ts
// Unknown name was ignored (create: no color set; update: color unchanged)
await CapacitorCalendar.createRemindersList({ title: 'Groceries', color: 'navy' });
```

#### After

```ts
// Rejects with Invalid color format.
await CapacitorCalendar.createRemindersList({ title: 'Groceries', color: 'navy' });

// Valid: system name or hex
await CapacitorCalendar.createRemindersList({ title: 'Groceries', color: 'indigo' });
await CapacitorCalendar.createRemindersList({ title: 'Groceries', color: '#007AFF' });
```

#### Migration

1. Pass only a `SystemColorName` or a valid hex string (`#RRGGBB` / `#RRGGBBAA`) for `color`.
2. Catch `Invalid color format.` if you previously relied on silent ignore.

Omitting `color` on create still leaves the list color unset so the platform chooses it.

See [CHANGELOG.md](CHANGELOG.md#880).

### Calendar `color` TypeScript type

`CreateCalendarOptions.color` and `ModifyCalendarOptions.color` are now a `SystemColorName` or hex `#RRGGBB` / `#RRGGBBAA` instead of unbound `string`. Reminders-list create/update use the same inline union (no `RemindersListColor` / `SystemOrHexColor` aliases). Runtime hex write and omit-on-create (`#007AFF`) are unchanged. On iOS, named colors are newly accepted for calendars; on Android, named colors still reject with `Invalid color format.`

#### Migration

1. Pass a `SystemColorName` or hex template literal (`#RRGGBB` / `#RRGGBBAA`), or narrow/cast unbound `string` values.
2. On Android, keep using hex only for calendar color write.

See [CHANGELOG.md](CHANGELOG.md#880).

## 8.7.0

### Reminder recurrence `frequency` is a string

On iOS, reminder recurrence frequency used EventKit integer raw values (`0`–`3`) in these places:

- `modifyReminder(...)` input
- `getReminderById(...)` / `getRemindersFromLists(...)` read-back

The public TypeScript contract already used string `RecurrenceFrequency` (`'daily' | 'weekly' | 'monthly' | 'yearly'`). Create had been migrated earlier; modify and read-back now match.

#### Before

```ts
await CapacitorCalendar.modifyReminder({
  id,
  recurrence: {
    frequency: 1, // or ReminderRecurrenceFrequency.WEEKLY
    interval: 1,
  },
});

const { result } = await CapacitorCalendar.getReminderById({ id });
result?.recurrence[0]?.frequency; // 0 | 1 | 2 | 3
```

#### After

```ts
await CapacitorCalendar.modifyReminder({
  id,
  recurrence: {
    frequency: 'weekly',
    interval: 1,
  },
});

const { result } = await CapacitorCalendar.getReminderById({ id });
result?.recurrence[0]?.frequency; // 'daily' | 'weekly' | 'monthly' | 'yearly'
```

#### Migration

1. Replace numeric frequencies and `ReminderRecurrenceFrequency.*` with string literals (`'daily'`, `'weekly'`, `'monthly'`, `'yearly'`).
2. Update any read-back checks that compared frequency to `0`–`3` or to `ReminderRecurrenceFrequency` enum members.
3. Prefer `RecurrenceRule` / `RecurrenceFrequency`. `ReminderRecurrenceFrequency` and `ReminderRecurrenceRule` remain deprecated.

Passing a non-string frequency (for example `0`) now rejects with `Invalid frequency.`
