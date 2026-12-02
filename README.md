# @ebarooni/capacitor-calendar

<p>
  <img src="https://img.shields.io/maintenance/yes/2026?style=flat-square" />
  <a href="https://www.npmjs.com/package/@ebarooni/capacitor-calendar">
    <img src="https://img.shields.io/npm/l/@ebarooni/capacitor-calendar?style=flat-square" />
  </a>
  <a href="https://www.npmjs.com/package/@ebarooni/capacitor-calendar">
    <img src="https://img.shields.io/npm/dm/@ebarooni/capacitor-calendar?style=flat-square" />
  </a>
  <a href="https://www.npmjs.com/package/@ebarooni/capacitor-calendar">
    <img src="https://img.shields.io/npm/v/@ebarooni/capacitor-calendar?style=flat-square" />
  </a>
  <a href="https://capacitorjs.com/">
    <img src="https://img.shields.io/badge/Capacitor-9.x-119EFF.svg?style=flat-square" />
  </a>
  <a href="mcp/README.md">
    <img src="https://img.shields.io/badge/MCP-161b22?style=flat&logo=modelcontextprotocol&logoColor=5FB8AF" />
  </a>
</p>

![capacitor-calendar-logo](assets/images/text-logo.png)

`@ebarooni/capacitor-calendar` connects your Capacitor app to the native calendar. On iOS and Android, create, edit, and list events, and manage calendars and permissions. iOS also supports reminders. On the web, the plugin builds a downloadable `.ics` file; it does not write to a device calendar.

## Table of Contents

- [Features and Platforms](#features-and-platforms)
- [Demo](#demo)
- [Why this plugin?](#why-this-plugin)
- [MCP Server](#mcp-server)
- [Capacitor Compatibility](#capacitor-compatibility)
- [Installation](#installation)
- [Setup](#setup)
- [Error codes](#error-codes)
- [Quick Start](#quick-start)
- [Usage Examples](#usage-examples)
- [Documentation](#documentation)
- [Changelog](#changelog)
- [Breaking Changes](#breaking-changes)
- [API](#api)
- [Contributing](#contributing)
- [License](#license)

## Features and Platforms

| Capability                                        | iOS | Android |      Web       |
| :------------------------------------------------ | :-: | :-----: | :------------: |
| Create, update, and delete events                 | ✅  |   ✅    | Create only\*  |
| Native prompts to create, edit, and delete events | ✅  |   ✅    | Create only\*  |
| List events in a date range                       | ✅  |   ✅    |       –        |
| Request calendar permissions                      | ✅  |   ✅    |       –        |
| List, create, modify, and delete calendars        | ✅  |   ✅    |       –        |
| Open the native Calendar app                      | ✅  |   ✅    | Web calendar\* |
| Calendar sources and a calendar picker prompt     | ✅  |    –    |       –        |
| Reminders and reminder lists                      | ✅  |    –    |       –        |

\* On the web, `createEvent` and `createEventWithPrompt` return a downloadable `.ics` file. They do not write to a device calendar. `openCalendar({ provider })` opens a web calendar in a new tab. See [Create and download an event on the web](#create-and-download-an-event-on-the-web).

## Demo

|               iOS               |               Android               |
| :-----------------------------: | :---------------------------------: |
| ![](./assets/demo/ios-demo.gif) | ![](./assets/demo/android-demo.gif) |

**Web:** Run the example app in a browser. Use **Create event** or **Create event with prompt** for `.ics` export. Unsupported actions are disabled.

## Why this plugin?

- **Established.** Available since Capacitor 5, with years of real-world use behind it.
- **Actively maintained.** The original author still owns the codebase and ships fixes and features.
- **Fast support.** Questions and bug reports get quick answers.
- **Lower vendor risk.** Relying on one plugin author for everything is risky. Independent, focused maintainers keep your stack resilient.

## MCP Server

`@ebarooni/capacitor-calendar` ships an official [MCP](https://modelcontextprotocol.io) server. It gives AI coding assistants accurate, grounded knowledge of the plugin.

```bash
docker run --rm -d --name capacitor-calendar-mcp -p 8080:8080 ghcr.io/ebarooni/capacitor-calendar-mcp:1.4.0
```

See [`mcp/README.md`](mcp/README.md) for client configuration and full details.

## Capacitor Compatibility

Match the npm tag to your Capacitor major. The `latest-8` package is kept in feature sync with `latest` when practical. The `latest-7` package no longer gets new features.

| Capacitor | npm tag    | Version                                                                                                                    |
| :-------- | :--------- | :------------------------------------------------------------------------------------------------------------------------- |
| `9.x`     | `latest`   | ![npm@latest](https://img.shields.io/npm/v/@ebarooni/capacitor-calendar/latest?label=npm%40latest&style=flat-square)       |
| `8.x`     | `latest-8` | ![npm@latest-8](https://img.shields.io/npm/v/@ebarooni/capacitor-calendar/latest-8?label=npm%40latest-8&style=flat-square) |
| `7.x`     | `latest-7` | ![npm@latest-7](https://img.shields.io/npm/v/@ebarooni/capacitor-calendar/latest-7?label=npm%40latest-7&style=flat-square) |

## Installation

**Capacitor 9:**

```bash
npm install @ebarooni/capacitor-calendar
# or: npm install @ebarooni/capacitor-calendar@latest
npx cap sync
```

**Capacitor 8:**

```bash
npm install @ebarooni/capacitor-calendar@latest-8
npx cap sync
```

**Capacitor 7:**

```bash
npm install @ebarooni/capacitor-calendar@latest-7
npx cap sync
```

## Setup

This plugin works with native calendar APIs, so you need to configure permissions on each platform before you request access at runtime. After setup, see [Quick Start](#quick-start) to request permissions in code.

### Android

Add these permissions to `android/app/src/main/AndroidManifest.xml`:

```xml
<uses-permission android:name="android.permission.READ_CALENDAR" />
<uses-permission android:name="android.permission.WRITE_CALENDAR" />
```

Request the matching runtime permissions before you read from or write to the calendar.

### iOS

Add the appropriate usage description keys to `ios/App/App/Info.plist`. Starting with iOS 17, Apple requires separate keys for write-only and full calendar access.

```xml
<key>NSCalendarsUsageDescription</key>
<string>This app needs access to your calendar.</string>

<key>NSCalendarsWriteOnlyAccessUsageDescription</key>
<string>This app needs permission to create calendar events.</string>

<key>NSCalendarsFullAccessUsageDescription</key>
<string>This app needs permission to read and manage your calendar events.</string>

<key>NSRemindersUsageDescription</key>
<string>This app needs access to your reminders.</string>

<key>NSRemindersFullAccessUsageDescription</key>
<string>This app needs permission to read and manage your reminders.</string>
```

> [!IMPORTANT]  
> Only include the keys your app actually needs. If you only create events, you can omit the full access and reminders entries.

### Official References

- **iOS:** [Migrating to the Latest Calendar Access Levels](https://developer.apple.com/documentation/technotes/tn3152-migrating-to-the-latest-calendar-access-levels)
- **Android:** [Calendar Provider User Permissions](https://developer.android.com/identity/providers/calendar-provider#manifest)

## Error codes

On Android and iOS, a rejected call can expose `error.code` (stable category) and `error.message` (exact cause). Compare codes with the exported `CapacitorCalendarErrorCode` enum. Not every reject has a code yet; later releases add more catalog cases.

Defined codes:

| Code           | Name                 | When                                                                              |
| :------------- | :------------------- | :-------------------------------------------------------------------------------- |
| `EB-CLDR-0001` | `InvalidArgument`    | A required argument is missing or invalid.                                        |
| `EB-CLDR-0002` | `NotFound`           | The requested calendar, event, list, reminder, or calendar source does not exist. |
| `EB-CLDR-0004` | `IoError`            | A calendar store read or write failed.                                            |
| `EB-CLDR-0005` | `NotSupported`       | The device cannot open the calendar UI, reminders UI, or target URL.              |
| `EB-CLDR-0020` | `PermissionDenied`   | Calendar access was denied.                                                       |
| `EB-CLDR-0100` | `MissingDeclaration` | Required Info.plist usage description or AndroidManifest permission is not set.   |

Android rejects a non-numeric or empty calendar or event `id` as `InvalidArgument`. iOS looks up the string in the system calendar store and may reject as `NotFound` when nothing matches.

`IoError`: Android and iOS map store failures such as failed create/delete ID retrieval and delete failures. Other calendar store errors that are not permission or launch failures also use this code. On iOS, EventKit store or system rejects use this code, except an EventKit authorization denial, which uses `PermissionDenied` (`EB-CLDR-0020`). On iOS, an unhandled permission status also uses this code. On iOS, this code also covers the edit-prompt `processFailed` outcome.

`NotSupported`: Android maps a missing calendar activity handler (`ActivityNotFoundException`, for example `openCalendar`) to this code. iOS maps launch and URL failures (`Failed to launch calendar app.`, reminders, `Unable to open URL.`). iOS also uses this code for a missing view controller and a calendar chooser that is already open.

On Android and iOS, calendar operations that fail with a permission error reject with `PermissionDenied` (`EB-CLDR-0020`). On iOS, this applies when EventKit reports `eventStoreNotAuthorized`. Permission check and request APIs still resolve `"denied"` on Android and iOS; they do not reject with `0020`.

For Android and iOS wraps of system store, launch, and permission failures, the message starts with a fixed sentence. If the OS provides a different detail, it is appended in parentheses.

## Quick Start

The sample below is for Android and iOS. For Web, see [Create and download an event on the web](#create-and-download-an-event-on-the-web).

```typescript
import { CapacitorCalendar } from '@ebarooni/capacitor-calendar';

const { result } = await CapacitorCalendar.requestFullCalendarAccess();

if (result !== 'granted') {
  throw new Error('Calendar permission denied');
}

// Create an event starting in 1 hour, lasting 1 hour
const startDate = Date.now() + 60 * 60 * 1000;
const endDate = startDate + 60 * 60 * 1000;

const { id } = await CapacitorCalendar.createEvent({
  title: 'Product review',
  location: 'Office',
  startDate,
  endDate,
  description: 'Created with @ebarooni/capacitor-calendar',
});

console.log('Event created with ID:', id);
```

> [!NOTE]  
> Dates are expected as Unix timestamps in milliseconds.

## Usage Examples

### Create and download an event on the web

On Web, `createEvent` and `createEventWithPrompt` build an `.ics` file. They do not write to a calendar store. Use `autoDownloadIcsFile` (defaults: `false` on `createEvent`, `true` on `createEventWithPrompt`) or `downloadIcsFile`. Permission APIs are unimplemented. For details, see MCP `docs://web-behavior` ([`mcp/README.md`](mcp/README.md)).

```typescript
import { CapacitorCalendar } from '@ebarooni/capacitor-calendar';

const startDate = Date.now() + 60 * 60 * 1000;
const endDate = startDate + 60 * 60 * 1000;

const { ics } = await CapacitorCalendar.createEvent({
  title: 'Team standup',
  startDate,
  endDate,
  icsFileName: 'team-standup.ics',
  autoDownloadIcsFile: true,
});
```

#### Share the file, or open a web calendar

```typescript
import { CapacitorCalendar, createIcsFile, getCalendarLinks, shareIcsFile } from '@ebarooni/capacitor-calendar';

const event = { title: 'Team standup', startDate: Date.now() + 60 * 60 * 1000, uid: 'standup-1' };

// Open the share sheet from a click. Build the file synchronously so the click still counts.
// The file downloads when the browser cannot share .ics files (for example Chrome).
await shareIcsFile(createIcsFile(event));

// Links open a web calendar with the event filled in. The user confirms there.
const { google, outlook, office365, yahoo } = getCalendarLinks(event);
window.open(google, '_blank', 'noopener');

// Cancel an event that the user imported before
const cancelFile = createIcsFile({ ...event, sequence: 1 }, { method: 'CANCEL' });

// Open the day view of a web calendar
await CapacitorCalendar.openCalendar({ provider: 'google', date: event.startDate });
```

### Open the native event editor

Use the system calendar UI to let users create or edit events (on Web: confirm dialog + ICS):

```typescript
await CapacitorCalendar.createEventWithPrompt({
  title: 'Planning session',
  location: 'Office',
  startDate: Date.now() + 24 * 60 * 60 * 1000,
  endDate: Date.now() + 25 * 60 * 60 * 1000,
});
```

> [!NOTE]  
> On Android, this method always returns null for `id`. If you need the event ID, call `listEventsInRange(...)` afterward. On Web, cancel resolves with `ics: null`.

### Modify or delete an event

The sample below is for Android and iOS. Use an `id` from `createEvent` or `listEventsInRange`:

```typescript
await CapacitorCalendar.modifyEvent({
  id: eventId,
  title: 'Updated title',
});

await CapacitorCalendar.deleteEvent({
  id: eventId,
});
```

### List events in a range

`listEventsInRange` returns events that overlap the given range, not only events that start or end inside it. Multi-day events that span the interval are included.

```typescript
const now = Date.now();
const oneWeekLater = now + 7 * 24 * 60 * 60 * 1000;

const { result: events } = await CapacitorCalendar.listEventsInRange({
  from: now,
  to: oneWeekLater,
});

console.log('Upcoming events:', events);
```

To list events on a single day, use that day's bounds:

```typescript
const startOfDay = new Date();
startOfDay.setHours(0, 0, 0, 0);
const startOfNextDay = new Date(startOfDay);
startOfNextDay.setDate(startOfNextDay.getDate() + 1);

const { result: todaysEvents } = await CapacitorCalendar.listEventsInRange({
  from: startOfDay.getTime(),
  to: startOfNextDay.getTime(),
});
```

### Working with Calendars

```typescript
// Get all calendars and default calendar
const { calendars } = await CapacitorCalendar.listCalendars();
const { calendar: defaultCalendar } = await CapacitorCalendar.getDefaultCalendar();

// Use default or fall back to first calendar
const targetCalendarId = defaultCalendar?.id ?? calendars[0]?.id;
```

> [!NOTE]  
> On iOS you can also use `selectCalendarsWithPrompt()` to let the user pick calendars via the native interface.

### Listen for calendar changes (Android and iOS)

```typescript
const handle = await CapacitorCalendar.addListener('calendarChanged', (change) => {
  if (!change.precise) {
    // Something changed, but the plugin could not find what. Read the data again.
    return;
  }
  console.log(change.created, change.updated, change.deletedIds, change.calendarsChanged);
});

const from = Date.now();
await CapacitorCalendar.startListening({ from, to: from + 30 * 24 * 60 * 60 * 1000 });

// Later:
await CapacitorCalendar.stopListening();
await handle.remove();
```

How it works:

- The plugin reads the window once as a baseline. After each change it reads the window again and compares. The listener gets only the difference. The baseline itself sends nothing.
- Only fields with a change are present. An event that moves out of the window is reported in `deletedIds`. A change outside the window is not reported.
- Changes made by this plugin also trigger the listener. Changes made while the app is stopped are not sent.
- `remindersChanged` needs `includeReminders: true` and is iOS only. It is a signal only and best effort.
- Use a window of a few months. A large window makes each check slower.
- On the web, `startListening` and `stopListening` are unimplemented.

Lifecycle:

- Call `startListening` again to change the window or options. It replaces the previous watch, keeps one native observer, and sends no difference for the change of window.
- `stopListening` stops the watch and removes the pending work and the snapshot. It does nothing when no watch is active. It keeps your listeners.
- All listeners share one observer. Each listener gets every event.
- `removeAllListeners` ends the watch. On Android it ends at once. On iOS it ends at the next calendar change, and sends nothing.
- The watch also ends when the plugin is destroyed.
- Calls to `startListening` made before `addListener` lose no events, because the observer waits for the first listener.

### Create a Reminder (iOS only)

```typescript
const { result } = await CapacitorCalendar.requestFullRemindersAccess();

if (result === 'granted') {
  await CapacitorCalendar.createReminder({
    title: 'Send launch notes',
    dueDate: Date.now() + 2 * 24 * 60 * 60 * 1000,
    notes: 'Created with @ebarooni/capacitor-calendar',
  });
}
```

## Documentation

The full documentation is generated from TypeScript definitions and is available online:

- **[Complete Documentation](https://ebarooni.github.io/capacitor-calendar/)** — Guides, examples, and full API reference (recommended)
- **[Source Definitions](src/definitions.ts)** — The TypeScript source used to generate the docs

## Changelog

See [CHANGELOG.md](CHANGELOG.md) for the latest updates and release history.

## Breaking Changes

See [BREAKING.md](BREAKING.md) for breaking changes and migration steps.

## API

<docgen-index>

- [`checkPermission(...)`](#checkpermission)
- [`checkAllPermissions()`](#checkallpermissions)
- [`requestPermission(...)`](#requestpermission)
- [`requestAllPermissions()`](#requestallpermissions)
- [`requestWriteOnlyCalendarAccess()`](#requestwriteonlycalendaraccess)
- [`requestReadOnlyCalendarAccess()`](#requestreadonlycalendaraccess)
- [`requestFullCalendarAccess()`](#requestfullcalendaraccess)
- [`startListening(...)`](#startlistening)
- [`stopListening()`](#stoplistening)
- [`addListener('calendarChanged', ...)`](#addlistenercalendarchanged-)
- [`removeAllListeners()`](#removealllisteners)
- [`requestFullRemindersAccess()`](#requestfullremindersaccess)
- [`createEventWithPrompt(...)`](#createeventwithprompt)
- [`modifyEventWithPrompt(...)`](#modifyeventwithprompt)
- [`createEvent(...)`](#createevent)
- [`modifyEvent(...)`](#modifyevent)
- [`deleteEventsById(...)`](#deleteeventsbyid)
- [`deleteEvent(...)`](#deleteevent)
- [`deleteEventWithPrompt(...)`](#deleteeventwithprompt)
- [`listEventsInRange(...)`](#listeventsinrange)
- [`getEventById(...)`](#geteventbyid)
- [`commit()`](#commit)
- [`selectCalendarsWithPrompt(...)`](#selectcalendarswithprompt)
- [`fetchAllCalendarSources()`](#fetchallcalendarsources)
- [`listCalendars()`](#listcalendars)
- [`getDefaultCalendar(...)`](#getdefaultcalendar)
- [`openCalendar(...)`](#opencalendar)
- [`createCalendar(...)`](#createcalendar)
- [`deleteCalendar(...)`](#deletecalendar)
- [`modifyCalendar(...)`](#modifycalendar)
- [`createRemindersList(...)`](#createreminderslist)
- [`deleteRemindersList(...)`](#deletereminderslist)
- [`fetchAllRemindersSources()`](#fetchallreminderssources)
- [`openReminders()`](#openreminders)
- [`getDefaultRemindersList()`](#getdefaultreminderslist)
- [`getRemindersLists()`](#getreminderslists)
- [`createReminder(...)`](#createreminder)
- [`deleteRemindersById(...)`](#deleteremindersbyid)
- [`deleteReminder(...)`](#deletereminder)
- [`modifyReminder(...)`](#modifyreminder)
- [`getReminderById(...)`](#getreminderbyid)
- [`getRemindersFromLists(...)`](#getremindersfromlists)
- [`deleteReminderWithPrompt(...)`](#deletereminderwithprompt)
- [`updateRemindersList(...)`](#updatereminderslist)
- [Interfaces](#interfaces)
- [Type Aliases](#type-aliases)
- [Enums](#enums)

</docgen-index>

<docgen-api>
<!--Update the source file JSDoc comments and rerun docgen to update the docs below-->

### checkPermission(...)

```typescript
checkPermission(options: CheckPermissionOptions) => Promise<CheckPermissionResult>
```

Retrieves the current permission state for a given scope.
On Android, `readReminders` and `writeReminders` resolve to `"prompt"`.

| Param         | Type                                                                      |
| ------------- | ------------------------------------------------------------------------- |
| **`options`** | <code><a href="#checkpermissionoptions">CheckPermissionOptions</a></code> |

**Returns:** <code>Promise&lt;<a href="#checkpermissionresult">CheckPermissionResult</a>&gt;</code>

**Since:** 0.1.0

**Platform:** Android, iOS

---

### checkAllPermissions()

```typescript
checkAllPermissions() => Promise<CheckAllPermissionsResult>
```

Retrieves the current state of all permissions.
On Android, reminder keys always resolve to `"prompt"`.

**Returns:** <code>Promise&lt;<a href="#checkallpermissionsresult">CheckAllPermissionsResult</a>&gt;</code>

**Since:** 0.1.0

**Platform:** Android, iOS

---

### requestPermission(...)

```typescript
requestPermission(options: RequestPermissionOptions) => Promise<RequestPermissionResult>
```

Requests permission for a given scope.
On Android, `readReminders` and `writeReminders` reject with `Invalid scope.`

| Param         | Type                                                                          |
| ------------- | ----------------------------------------------------------------------------- |
| **`options`** | <code><a href="#requestpermissionoptions">RequestPermissionOptions</a></code> |

**Returns:** <code>Promise&lt;<a href="#requestpermissionresult">RequestPermissionResult</a>&gt;</code>

**Since:** 0.1.0

**Platform:** Android, iOS

---

### requestAllPermissions()

```typescript
requestAllPermissions() => Promise<RequestAllPermissionsResult>
```

Requests permission for all calendar and reminder permissions.
On Android, only calendar permissions are requested; reminder keys stay `"prompt"`.

**Returns:** <code>Promise&lt;<a href="#requestallpermissionsresult">RequestAllPermissionsResult</a>&gt;</code>

**Since:** 0.1.0

**Platform:** Android, iOS

---

### requestWriteOnlyCalendarAccess()

```typescript
requestWriteOnlyCalendarAccess() => Promise<RequestWriteOnlyCalendarAccessResult>
```

Requests write access to the calendar.

**Returns:** <code>Promise&lt;<a href="#requestwriteonlycalendaraccessresult">RequestWriteOnlyCalendarAccessResult</a>&gt;</code>

**Since:** 5.4.0

**Platform:** Android, iOS

---

### requestReadOnlyCalendarAccess()

```typescript
requestReadOnlyCalendarAccess() => Promise<RequestReadOnlyCalendarAccessResult>
```

Requests read access to the calendar.

**Returns:** <code>Promise&lt;<a href="#requestreadonlycalendaraccessresult">RequestReadOnlyCalendarAccessResult</a>&gt;</code>

**Since:** 5.4.0

**Platform:** Android

---

### requestFullCalendarAccess()

```typescript
requestFullCalendarAccess() => Promise<RequestFullCalendarAccessResult>
```

Requests read and write access to the calendar.

**Returns:** <code>Promise&lt;<a href="#requestfullcalendaraccessresult">RequestFullCalendarAccessResult</a>&gt;</code>

**Since:** 5.4.0

**Platform:** Android, iOS

---

### startListening(...)

```typescript
startListening(options: StartListeningOptions) => Promise<void>
```

Starts to watch the calendar for changes in a time window.
Call `addListener('calendarChanged', ...)` to receive them.
A new call replaces the previous window.
The plugin reads the window once as a baseline. It then compares the window after each change.
Changes made by this plugin also trigger the listener.
Changes made while the app is stopped are not sent.
Needs calendar read access.

| Param         | Type                                                                    |
| ------------- | ----------------------------------------------------------------------- |
| **`options`** | <code><a href="#startlisteningoptions">StartListeningOptions</a></code> |

**Since:** 8.12.0

**Platform:** Android, iOS

---

### stopListening()

```typescript
stopListening() => Promise<void>
```

Stops to watch the calendar. Does nothing when no watch is active.
Listeners stay registered. Remove them with their handle or `removeAllListeners`.

**Since:** 8.12.0

**Platform:** Android, iOS

---

### addListener('calendarChanged', ...)

```typescript
addListener(eventName: 'calendarChanged', listenerFunc: (event: CalendarChangedEvent) => void) => Promise<PluginListenerHandle>
```

Adds a listener for calendar changes. Call `startListening` to start the events.

| Param              | Type                                                                                      |
| ------------------ | ----------------------------------------------------------------------------------------- |
| **`eventName`**    | <code>'calendarChanged'</code>                                                            |
| **`listenerFunc`** | <code>(event: <a href="#calendarchangedevent">CalendarChangedEvent</a>) =&gt; void</code> |

**Returns:** <code>Promise&lt;<a href="#pluginlistenerhandle">PluginListenerHandle</a>&gt;</code>

**Since:** 8.12.0

**Platform:** Android, iOS

---

### removeAllListeners()

```typescript
removeAllListeners() => Promise<void>
```

Removes all listeners of this plugin.

**Since:** 8.12.0

---

### requestFullRemindersAccess()

```typescript
requestFullRemindersAccess() => Promise<RequestFullRemindersAccessResult>
```

Requests read and write access to the reminders.
Resolves with `"granted"` or `"denied"` (never `"prompt"`).
A grant covers both `readReminders` and `writeReminders`.

**Returns:** <code>Promise&lt;<a href="#requestfullremindersaccessresult">RequestFullRemindersAccessResult</a>&gt;</code>

**Since:** 5.4.0

**Platform:** iOS

---

### createEventWithPrompt(...)

```typescript
createEventWithPrompt(options?: CreateEventWithPromptOptions | undefined) => Promise<CreateEventWithPromptResult>
```

Opens a calendar UI to create an event.
On Android and iOS, opens the system editor. On Android, `id` is always `null`.
On Web, shows a confirm dialog, then builds an `.ics` `File` when the user confirms.
See MCP `docs://web-behavior` for Web details.

| Param         | Type                                                                                  |
| ------------- | ------------------------------------------------------------------------------------- |
| **`options`** | <code><a href="#createeventwithpromptoptions">CreateEventWithPromptOptions</a></code> |

**Returns:** <code>Promise&lt;<a href="#createeventwithpromptresult">CreateEventWithPromptResult</a>&gt;</code>

**Since:** 0.1.0

**Platform:** Android, iOS, Web

---

### modifyEventWithPrompt(...)

```typescript
modifyEventWithPrompt(options: ModifyEventWithPromptOptions) => Promise<ModifyEventWithPromptResult>
```

Opens a system calendar interface to modify an event.
On Android always returns `null`.

| Param         | Type                                                                                  |
| ------------- | ------------------------------------------------------------------------------------- |
| **`options`** | <code><a href="#modifyeventwithpromptoptions">ModifyEventWithPromptOptions</a></code> |

**Returns:** <code>Promise&lt;<a href="#modifyeventwithpromptresult">ModifyEventWithPromptResult</a>&gt;</code>

**Since:** 6.6.0

**Platform:** Android, iOS

---

### createEvent(...)

```typescript
createEvent(options: CreateEventOptions) => Promise<CreateEventResult>
```

Creates an event in the calendar.
On Android and iOS, inserts into the system calendar and returns its `id`.
On Web, builds an `.ics` `File` as `ics` (no calendar store). See MCP `docs://web-behavior`.

| Param         | Type                                                              |
| ------------- | ----------------------------------------------------------------- |
| **`options`** | <code><a href="#createeventoptions">CreateEventOptions</a></code> |

**Returns:** <code>Promise&lt;<a href="#createeventresult">CreateEventResult</a>&gt;</code>

**Since:** 0.4.0

**Platform:** Android, iOS, Web

---

### modifyEvent(...)

```typescript
modifyEvent(options: ModifyEventOptions) => Promise<void>
```

Modifies an event.
Fields that you omit keep their current values.

| Param         | Type                                                              |
| ------------- | ----------------------------------------------------------------- |
| **`options`** | <code><a href="#modifyeventoptions">ModifyEventOptions</a></code> |

**Since:** 6.6.0

**Platform:** Android, iOS

---

### deleteEventsById(...)

```typescript
deleteEventsById(options: DeleteEventsByIdOptions) => Promise<DeleteEventsByIdResult>
```

Deletes multiple events.

| Param         | Type                                                                        |
| ------------- | --------------------------------------------------------------------------- |
| **`options`** | <code><a href="#deleteeventsbyidoptions">DeleteEventsByIdOptions</a></code> |

**Returns:** <code>Promise&lt;<a href="#deleteeventsbyidresult">DeleteEventsByIdResult</a>&gt;</code>

**Since:** 0.11.0

**Platform:** Android, iOS

---

### deleteEvent(...)

```typescript
deleteEvent(options: DeleteEventOptions) => Promise<void>
```

Deletes an event.

| Param         | Type                                                              |
| ------------- | ----------------------------------------------------------------- |
| **`options`** | <code><a href="#deleteeventoptions">DeleteEventOptions</a></code> |

**Since:** 7.1.0

**Platform:** Android, iOS

---

### deleteEventWithPrompt(...)

```typescript
deleteEventWithPrompt(options: DeleteEventWithPromptOptions) => Promise<DeleteEventWithPromptResult>
```

Opens a dialog to delete an event.

| Param         | Type                                                                                  |
| ------------- | ------------------------------------------------------------------------------------- |
| **`options`** | <code><a href="#deleteeventwithpromptoptions">DeleteEventWithPromptOptions</a></code> |

**Returns:** <code>Promise&lt;<a href="#deleteeventwithpromptresult">DeleteEventWithPromptResult</a>&gt;</code>

**Since:** 7.1.0

**Platform:** Android, iOS

---

### listEventsInRange(...)

```typescript
listEventsInRange(options: ListEventsInRangeOptions) => Promise<ListEventsInRangeResult>
```

Retrieves events that overlap a date range.

An event is included when its time interval intersects `[from, to]`, including
multi-day events that span the range without starting or ending inside it.
Pass `calendarIds` to search only some calendars.

| Param         | Type                                                                          |
| ------------- | ----------------------------------------------------------------------------- |
| **`options`** | <code><a href="#listeventsinrangeoptions">ListEventsInRangeOptions</a></code> |

**Returns:** <code>Promise&lt;<a href="#listeventsinrangeresult">ListEventsInRangeResult</a>&gt;</code>

**Since:** 0.10.0

**Platform:** Android, iOS

---

### getEventById(...)

```typescript
getEventById(options: GetEventByIdOptions) => Promise<GetEventByIdResult>
```

Retrieves an event by id.

For a recurring event, the result is the first occurrence on iOS and the series master on Android.

| Param         | Type                                                                |
| ------------- | ------------------------------------------------------------------- |
| **`options`** | <code><a href="#geteventbyidoptions">GetEventByIdOptions</a></code> |

**Returns:** <code>Promise&lt;<a href="#geteventbyidresult">GetEventByIdResult</a>&gt;</code>

**Since:** 8.11.0

**Platform:** Android, iOS

---

### commit()

```typescript
commit() => Promise<void>
```

Saves pending calendar changes.

**Since:** 7.1.0

**Platform:** iOS

---

### selectCalendarsWithPrompt(...)

```typescript
selectCalendarsWithPrompt(options?: SelectCalendarsWithPromptOptions | undefined) => Promise<SelectCalendarsWithPromptResult>
```

Opens a system interface to choose one or multiple calendars.

Calendar access is expected. Call `requestFullCalendarAccess()` first.
Without authorization the chooser can look empty.

On confirm, `result` contains the calendars the user selected.
On cancel, `result` is an empty array.

If a chooser is already presented, a new call is rejected; the in-flight
call continues until the user confirms or cancels.

| Param         | Type                                                                                          |
| ------------- | --------------------------------------------------------------------------------------------- |
| **`options`** | <code><a href="#selectcalendarswithpromptoptions">SelectCalendarsWithPromptOptions</a></code> |

**Returns:** <code>Promise&lt;<a href="#selectcalendarswithpromptresult">SelectCalendarsWithPromptResult</a>&gt;</code>

**Since:** 0.2.0

**Platform:** iOS

---

### fetchAllCalendarSources()

```typescript
fetchAllCalendarSources() => Promise<FetchAllCalendarSourcesResult>
```

Retrieves a list of calendar sources.

Requires calendar access. Without authorization, `result` is typically
an empty array. This method does not reject solely for missing permission.

**Returns:** <code>Promise&lt;<a href="#fetchallcalendarsourcesresult">FetchAllCalendarSourcesResult</a>&gt;</code>

**Since:** 6.6.0

**Platform:** iOS

---

### listCalendars()

```typescript
listCalendars() => Promise<ListCalendarsResult>
```

Retrieves a list of all available calendars.

Requires calendar read access. On Android, missing permission typically
rejects. On iOS, missing authorization typically returns an empty `calendars`.

**Returns:** <code>Promise&lt;<a href="#listcalendarsresult">ListCalendarsResult</a>&gt;</code>

**Since:** 7.1.0

**Platform:** Android, iOS

---

### getDefaultCalendar(...)

```typescript
getDefaultCalendar(options?: GetDefaultCalendarOptions | undefined) => Promise<GetDefaultCalendarResult>
```

Retrieves the default calendar.

Requires calendar read access. On Android, missing permission typically
rejects. On iOS, missing authorization typically yields `calendar: null`.

The system default is the primary calendar on Android and
`defaultCalendarForNewEvents` on iOS. When neither exists and
`useFallbackCalendar` is true, the first available calendar is returned.
Otherwise the method returns `null` when there is no system default.

| Param         | Type                                                                            |
| ------------- | ------------------------------------------------------------------------------- |
| **`options`** | <code><a href="#getdefaultcalendaroptions">GetDefaultCalendarOptions</a></code> |

**Returns:** <code>Promise&lt;<a href="#getdefaultcalendarresult">GetDefaultCalendarResult</a>&gt;</code>

**Since:** 0.3.0

**Platform:** Android, iOS

---

### openCalendar(...)

```typescript
openCalendar(options?: OpenCalendarOptions | undefined) => Promise<void>
```

Opens the calendar app.
On Web, opens a web calendar in a new tab when `provider` is set, and rejects otherwise.

| Param         | Type                                                                |
| ------------- | ------------------------------------------------------------------- |
| **`options`** | <code><a href="#opencalendaroptions">OpenCalendarOptions</a></code> |

**Since:** 7.1.0

**Platform:** Android, iOS, Web

---

### createCalendar(...)

```typescript
createCalendar(options: CreateCalendarOptions) => Promise<CreateCalendarResult>
```

Creates a calendar.

`title` is required. `color` is optional and defaults to `#007AFF`.
On Android, `accountName` and `ownerAccount` are required at runtime.

| Param         | Type                                                                    |
| ------------- | ----------------------------------------------------------------------- |
| **`options`** | <code><a href="#createcalendaroptions">CreateCalendarOptions</a></code> |

**Returns:** <code>Promise&lt;<a href="#createcalendarresult">CreateCalendarResult</a>&gt;</code>

**Since:** 5.2.0

**Platform:** Android, iOS

---

### deleteCalendar(...)

```typescript
deleteCalendar(options: DeleteCalendarOptions) => Promise<void>
```

Deletes a calendar by id.

| Param         | Type                                                                    |
| ------------- | ----------------------------------------------------------------------- |
| **`options`** | <code><a href="#deletecalendaroptions">DeleteCalendarOptions</a></code> |

**Since:** 5.2.0

**Platform:** Android, iOS

---

### modifyCalendar(...)

```typescript
modifyCalendar(options: ModifyCalendarOptions) => Promise<void>
```

Modifies a calendar with options.

| Param         | Type                                                                    |
| ------------- | ----------------------------------------------------------------------- |
| **`options`** | <code><a href="#modifycalendaroptions">ModifyCalendarOptions</a></code> |

**Since:** 7.2.0

**Platform:** Android, iOS

---

### createRemindersList(...)

```typescript
createRemindersList(options: CreateRemindersListOptions) => Promise<CreateRemindersListResult>
```

Creates a new reminders list.

| Param         | Type                                                                              |
| ------------- | --------------------------------------------------------------------------------- |
| **`options`** | <code><a href="#createreminderslistoptions">CreateRemindersListOptions</a></code> |

**Returns:** <code>Promise&lt;<a href="#createreminderslistresult">CreateRemindersListResult</a>&gt;</code>

**Since:** 8.1.0

**Platform:** iOS

---

### deleteRemindersList(...)

```typescript
deleteRemindersList(options: DeleteRemindersListOptions) => Promise<void>
```

Deletes a reminders list.

| Param         | Type                                                                              |
| ------------- | --------------------------------------------------------------------------------- |
| **`options`** | <code><a href="#deletereminderslistoptions">DeleteRemindersListOptions</a></code> |

**Since:** 8.2.0

**Platform:** iOS

---

### fetchAllRemindersSources()

```typescript
fetchAllRemindersSources() => Promise<FetchAllCalendarSourcesResult>
```

Retrieves a list of calendar sources.

**Returns:** <code>Promise&lt;<a href="#fetchallcalendarsourcesresult">FetchAllCalendarSourcesResult</a>&gt;</code>

**Since:** 6.6.0

**Platform:** iOS

---

### openReminders()

```typescript
openReminders() => Promise<void>
```

Opens the reminders app.

**Since:** 7.1.0

**Platform:** iOS

---

### getDefaultRemindersList()

```typescript
getDefaultRemindersList() => Promise<GetDefaultRemindersListResult>
```

Retrieves the default reminders list.

**Returns:** <code>Promise&lt;<a href="#getdefaultreminderslistresult">GetDefaultRemindersListResult</a>&gt;</code>

**Since:** 7.1.0

**Platform:** iOS

---

### getRemindersLists()

```typescript
getRemindersLists() => Promise<GetRemindersListsResult>
```

Retrieves all available reminders lists.

**Returns:** <code>Promise&lt;<a href="#getreminderslistsresult">GetRemindersListsResult</a>&gt;</code>

**Since:** 7.1.0

**Platform:** iOS

---

### createReminder(...)

```typescript
createReminder(options: CreateReminderOptions) => Promise<CreateReminderResult>
```

Creates a reminder.

| Param         | Type                                                                    |
| ------------- | ----------------------------------------------------------------------- |
| **`options`** | <code><a href="#createreminderoptions">CreateReminderOptions</a></code> |

**Returns:** <code>Promise&lt;<a href="#createreminderresult">CreateReminderResult</a>&gt;</code>

**Since:** 0.5.0

**Platform:** iOS

---

### deleteRemindersById(...)

```typescript
deleteRemindersById(options: DeleteRemindersByIdOptions) => Promise<DeleteRemindersByIdResult>
```

Deletes multiple reminders.

| Param         | Type                                                                              |
| ------------- | --------------------------------------------------------------------------------- |
| **`options`** | <code><a href="#deleteremindersbyidoptions">DeleteRemindersByIdOptions</a></code> |

**Returns:** <code>Promise&lt;<a href="#deleteremindersbyidresult">DeleteRemindersByIdResult</a>&gt;</code>

**Since:** 5.3.0

**Platform:** iOS

---

### deleteReminder(...)

```typescript
deleteReminder(options: DeleteReminderOptions) => Promise<void>
```

Deletes a reminder.

| Param         | Type                                                                    |
| ------------- | ----------------------------------------------------------------------- |
| **`options`** | <code><a href="#deletereminderoptions">DeleteReminderOptions</a></code> |

**Since:** 7.1.0

**Platform:** iOS

---

### modifyReminder(...)

```typescript
modifyReminder(options: ModifyReminderOptions) => Promise<void>
```

Modifies a reminder.

| Param         | Type                                                                    |
| ------------- | ----------------------------------------------------------------------- |
| **`options`** | <code><a href="#modifyreminderoptions">ModifyReminderOptions</a></code> |

**Since:** 6.7.0

**Platform:** iOS

---

### getReminderById(...)

```typescript
getReminderById(options: GetReminderByIdOptions) => Promise<GetReminderByIdResult>
```

Retrieves a reminder by id.

| Param         | Type                                                                      |
| ------------- | ------------------------------------------------------------------------- |
| **`options`** | <code><a href="#getreminderbyidoptions">GetReminderByIdOptions</a></code> |

**Returns:** <code>Promise&lt;<a href="#getreminderbyidresult">GetReminderByIdResult</a>&gt;</code>

**Since:** 7.1.0

**Platform:** iOS

---

### getRemindersFromLists(...)

```typescript
getRemindersFromLists(options: GetRemindersFromListsOptions) => Promise<GetRemindersFromListsResult>
```

Retrieves reminders from multiple lists.

| Param         | Type                                                                                  |
| ------------- | ------------------------------------------------------------------------------------- |
| **`options`** | <code><a href="#getremindersfromlistsoptions">GetRemindersFromListsOptions</a></code> |

**Returns:** <code>Promise&lt;<a href="#getremindersfromlistsresult">GetRemindersFromListsResult</a>&gt;</code>

**Since:** 5.3.0

**Platform:** iOS

---

### deleteReminderWithPrompt(...)

```typescript
deleteReminderWithPrompt(options: DeleteReminderWithPromptOptions) => Promise<DeleteReminderWithPromptResult>
```

Opens a dialog to delete a reminder.

| Param         | Type                                                                                        |
| ------------- | ------------------------------------------------------------------------------------------- |
| **`options`** | <code><a href="#deletereminderwithpromptoptions">DeleteReminderWithPromptOptions</a></code> |

**Returns:** <code>Promise&lt;<a href="#deletereminderwithpromptresult">DeleteReminderWithPromptResult</a>&gt;</code>

**Since:** 7.2.0

**Platform:** iOS

---

### updateRemindersList(...)

```typescript
updateRemindersList(options: UpdateRemindersListOptions) => Promise<UpdateRemindersListResult>
```

Updates a reminders list.

| Param         | Type                                                                              |
| ------------- | --------------------------------------------------------------------------------- |
| **`options`** | <code><a href="#updatereminderslistoptions">UpdateRemindersListOptions</a></code> |

**Returns:** <code>Promise&lt;<a href="#updatereminderslistresult">UpdateRemindersListResult</a>&gt;</code>

**Since:** 8.2.0

**Platform:** iOS

---

### Interfaces

#### CheckPermissionResult

| Prop         | Type                                                        | Description                                  | Since | Platform     |
| ------------ | ----------------------------------------------------------- | -------------------------------------------- | ----- | ------------ |
| **`result`** | <code><a href="#permissionstate">PermissionState</a></code> | The permission state of the requested scope. | 9.0.0 | Android, iOS |

#### CheckPermissionOptions

Options for {@link CalendarAccess#checkPermission}.

| Prop        | Type                                                                        | Description                                                                                                                                     | Since | Platform     |
| ----------- | --------------------------------------------------------------------------- | ----------------------------------------------------------------------------------------------------------------------------------------------- | ----- | ------------ |
| **`scope`** | <code><a href="#calendarpermissionscope">CalendarPermissionScope</a></code> | The permission scope to check. On Android, `readReminders` and `writeReminders` resolve to `"prompt"` (reminders are not supported on Android). | 8.3.1 | Android, iOS |

#### CheckAllPermissionsResult

The current permission state of each permission scope.

| Prop                 | Type                                                        | Description                                                                         | Since | Platform     |
| -------------------- | ----------------------------------------------------------- | ----------------------------------------------------------------------------------- | ----- | ------------ |
| **`readCalendar`**   | <code><a href="#permissionstate">PermissionState</a></code> | The current permission state of calendar read access.                               | 9.0.0 | Android, iOS |
| **`writeCalendar`**  | <code><a href="#permissionstate">PermissionState</a></code> | The current permission state of calendar write access.                              | 9.0.0 | Android, iOS |
| **`readReminders`**  | <code><a href="#permissionstate">PermissionState</a></code> | The current permission state of reminders read access. Always `prompt` on Android.  | 9.0.0 | Android, iOS |
| **`writeReminders`** | <code><a href="#permissionstate">PermissionState</a></code> | The current permission state of reminders write access. Always `prompt` on Android. | 9.0.0 | Android, iOS |

#### RequestPermissionResult

| Prop         | Type                                                        | Description                                  | Since | Platform     |
| ------------ | ----------------------------------------------------------- | -------------------------------------------- | ----- | ------------ |
| **`result`** | <code><a href="#permissionstate">PermissionState</a></code> | The permission state of the requested scope. | 9.0.0 | Android, iOS |

#### RequestPermissionOptions

Options for {@link CalendarAccess#requestPermission}.

| Prop        | Type                                                                        | Description                      | Since | Platform     |
| ----------- | --------------------------------------------------------------------------- | -------------------------------- | ----- | ------------ |
| **`scope`** | <code><a href="#calendarpermissionscope">CalendarPermissionScope</a></code> | The permission scope to request. | 8.3.1 | Android, iOS |

#### RequestAllPermissionsResult

The permission state after the request of each permission scope.

| Prop                 | Type                                                        | Description                                                                                   | Since | Platform     |
| -------------------- | ----------------------------------------------------------- | --------------------------------------------------------------------------------------------- | ----- | ------------ |
| **`readCalendar`**   | <code><a href="#permissionstate">PermissionState</a></code> | The permission state after the request of calendar read access.                               | 9.0.0 | Android, iOS |
| **`writeCalendar`**  | <code><a href="#permissionstate">PermissionState</a></code> | The permission state after the request of calendar write access.                              | 9.0.0 | Android, iOS |
| **`readReminders`**  | <code><a href="#permissionstate">PermissionState</a></code> | The permission state after the request of reminders read access. Always `prompt` on Android.  | 9.0.0 | Android, iOS |
| **`writeReminders`** | <code><a href="#permissionstate">PermissionState</a></code> | The permission state after the request of reminders write access. Always `prompt` on Android. | 9.0.0 | Android, iOS |

#### RequestWriteOnlyCalendarAccessResult

| Prop         | Type                                                        | Description                                    | Since | Platform     |
| ------------ | ----------------------------------------------------------- | ---------------------------------------------- | ----- | ------------ |
| **`result`** | <code><a href="#permissionstate">PermissionState</a></code> | The permission state of calendar write access. | 9.0.0 | Android, iOS |

#### RequestReadOnlyCalendarAccessResult

| Prop         | Type                                                        | Description                                   | Since | Platform |
| ------------ | ----------------------------------------------------------- | --------------------------------------------- | ----- | -------- |
| **`result`** | <code><a href="#permissionstate">PermissionState</a></code> | The permission state of calendar read access. | 9.0.0 | Android  |

#### RequestFullCalendarAccessResult

| Prop         | Type                                                        | Description                                             | Since | Platform     |
| ------------ | ----------------------------------------------------------- | ------------------------------------------------------- | ----- | ------------ |
| **`result`** | <code><a href="#permissionstate">PermissionState</a></code> | The permission state of calendar read and write access. | 9.0.0 | Android, iOS |

#### StartListeningOptions

| Prop                   | Type                  | Description                                                                                                                                                                      | Default            | Since  | Platform |
| ---------------------- | --------------------- | -------------------------------------------------------------------------------------------------------------------------------------------------------------------------------- | ------------------ | ------ | -------- |
| **`from`**             | <code>number</code>   | The start of the window to watch, in milliseconds since the epoch. Events still in progress at this time are watched.                                                            |                    | 8.12.0 |          |
| **`to`**               | <code>number</code>   | The end of the window to watch, in milliseconds since the epoch. Use a window of a few months. A large window makes each check slower.                                           |                    | 8.12.0 |          |
| **`calendarIds`**      | <code>string[]</code> | Ids of the calendars whose events are watched. When omitted or empty, all calendars are watched. Rejects if an id does not match a calendar.                                     |                    | 8.12.0 |          |
| **`includeEvents`**    | <code>boolean</code>  | Whether `created` and `updated` hold the full events. Defaults to `true`. When `false`, those fields are omitted. `precise` is then `false` when events were created or updated. | <code>true</code>  | 8.12.0 |          |
| **`includeReminders`** | <code>boolean</code>  | Whether to report reminder changes with `remindersChanged`. Defaults to `false`. Needs reminders access. No reminders are sent, only a signal.                                   | <code>false</code> | 8.12.0 | iOS      |

#### PluginListenerHandle

| Prop         | Type                                      |
| ------------ | ----------------------------------------- |
| **`remove`** | <code>() =&gt; Promise&lt;void&gt;</code> |

#### CalendarChangedEvent

Sent to `calendarChanged` listeners. Only fields that have a change are present.

| Prop                   | Type                         | Description                                                                                                                                                                                                                                                                                                          | Since  | Platform |
| ---------------------- | ---------------------------- | -------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------- | ------ | -------- |
| **`created`**          | <code>CalendarEvent[]</code> | Events that are new in the watched window. Not present when `includeEvents` is `false`.                                                                                                                                                                                                                              | 8.12.0 |          |
| **`updated`**          | <code>CalendarEvent[]</code> | Events in the watched window that changed. A moved event is listed here, with its new `startDate`. Not present when `includeEvents` is `false`.                                                                                                                                                                      | 8.12.0 |          |
| **`deletedIds`**       | <code>string[]</code>        | Ids of events that were deleted or left the watched window.                                                                                                                                                                                                                                                          | 8.12.0 |          |
| **`calendarsChanged`** | <code>boolean</code>         | `true` when a calendar was added, removed or edited.                                                                                                                                                                                                                                                                 | 8.12.0 |          |
| **`remindersChanged`** | <code>boolean</code>         | `true` when reminders probably changed. This is a signal only. No reminders are sent. Best effort. It is set only when `includeReminders` is `true`, reminders access is granted and no event or calendar change was found. It is never set on Android.                                                              | 8.12.0 | iOS      |
| **`precise`**          | <code>boolean</code>         | `true` when the lists above are complete for the watched window. `false` when something changed but the change could not be found, or when an occurrence of a repeating event was removed from the window while the series stays (its id is not in `deletedIds`). Then read the data again with `listEventsInRange`. | 8.12.0 |          |

#### CalendarEvent

| Prop                                 | Type                                                                                                                                                                                                                                          | Description                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                | Since | Platform     |
| ------------------------------------ | --------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------- | ---------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------- | ----- | ------------ |
| **`alerts`**                         | <code>number[]</code>                                                                                                                                                                                                                         | Alert times in minutes relative to the event start.                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                        | 7.1.0 | Android, iOS |
| **`attendees`**                      | <code>{ email: string \| null; name: string \| null; role: <a href="#attendeerole">AttendeeRole</a> \| null; status: <a href="#attendeestatus">AttendeeStatus</a> \| null; type: <a href="#attendeetype">AttendeeType</a> \| null; }[]</code> |                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                            | 7.1.0 | Android, iOS |
| **`availability`**                   | <code><a href="#eventavailability">EventAvailability</a> \| null</code>                                                                                                                                                                       |                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                            | 7.1.0 | Android, iOS |
| **`birthdayContactIdentifier`**      | <code>string \| null</code>                                                                                                                                                                                                                   |                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                            | 7.1.0 | iOS          |
| **`calendarId`**                     | <code>string \| null</code>                                                                                                                                                                                                                   |                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                            | 7.1.0 | Android, iOS |
| **`calendarItemExternalIdentifier`** | <code>string \| null</code>                                                                                                                                                                                                                   | A stable external id for this calendar item. On iOS this is set when the system provides it. On Android and web it is always `null`. Use `masterId` on Android for the series master id. Do not treat this field as the same as `masterId`. They identify different things on different platforms. For non-detached occurrences of a series, this value is shared across those occurrences. On one device, `id` is often already shared for them. This field is mainly useful as a stable id across devices. Detached exceptions usually get a new identifier. You cannot find the original series from this value. Use `isDetached` and `isPartOfSeries` instead. Do not pass this value where the plugin expects an event `id`.                                                                          | 8.6.0 | iOS          |
| **`color`**                          | <code>string \| null</code>                                                                                                                                                                                                                   |                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                            | 7.1.0 | Android, iOS |
| **`creationDate`**                   | <code>number \| null</code>                                                                                                                                                                                                                   |                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                            | 7.1.0 | iOS          |
| **`description`**                    | <code>string \| null</code>                                                                                                                                                                                                                   |                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                            | 7.1.0 | Android, iOS |
| **`duration`**                       | <code>string \| null</code>                                                                                                                                                                                                                   |                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                            | 7.1.0 | Android      |
| **`endDate`**                        | <code>number</code>                                                                                                                                                                                                                           |                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                            | 7.1.0 | Android, iOS |
| **`id`**                             | <code>string</code>                                                                                                                                                                                                                           |                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                            | 7.1.0 | Android, iOS |
| **`isAllDay`**                       | <code>boolean</code>                                                                                                                                                                                                                          |                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                            | 7.1.0 | Android, iOS |
| **`isDetached`**                     | <code>boolean \| null</code>                                                                                                                                                                                                                  |                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                            | 7.1.0 | iOS          |
| **`isPartOfSeries`**                 | <code>boolean</code>                                                                                                                                                                                                                          | Whether this event belongs to a recurring series. `true` for series occurrences and detached exceptions. `false` for one-off events. Detached exceptions also set `isDetached` (iOS only).                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                 | 8.6.0 | Android, iOS |
| **`lastModifiedDate`**               | <code>number \| null</code>                                                                                                                                                                                                                   |                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                            | 7.1.0 | iOS          |
| **`location`**                       | <code>string \| null</code>                                                                                                                                                                                                                   |                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                            | 7.1.0 | Android, iOS |
| **`masterId`**                       | <code>string \| null</code>                                                                                                                                                                                                                   | The id of the series master for this listed occurrence. On Android this is always a string. On iOS and web it is always `null`. iOS has no public master event id. Use `calendarItemExternalIdentifier` on iOS instead. Do not treat this field as the same as `calendarItemExternalIdentifier`. They identify different things on different platforms. If this row is the master or a one-shot event, `masterId` equals `id`. If this row is an exception, `id` is the exception and `masterId` is the series master. To modify or delete the whole series, pass `masterId` as the `id` option. You still need `span` and `instanceDate` when those APIs require them. In rare sync cases, an exception may temporarily report `masterId` equal to `id` until the platform links it to the series master. | 8.6.0 | Android      |
| **`organizer`**                      | <code>string \| null</code>                                                                                                                                                                                                                   |                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                            | 7.1.0 | Android, iOS |
| **`seriesStartDate`**                | <code>number</code>                                                                                                                                                                                                                           | Start time of the recurring series, in milliseconds since the epoch. Equals `startDate` for one-off events. On iOS, equals `startDate` when the series start is not available for a detached exception.                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                    | 8.6.0 | Android, iOS |
| **`startDate`**                      | <code>number</code>                                                                                                                                                                                                                           |                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                            | 7.1.0 | Android, iOS |
| **`status`**                         | <code><a href="#eventstatus">EventStatus</a> \| null</code>                                                                                                                                                                                   |                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                            | 7.1.0 | Android, iOS |
| **`timezone`**                       | <code>string \| null</code>                                                                                                                                                                                                                   |                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                            | 7.1.0 | Android, iOS |
| **`title`**                          | <code>string</code>                                                                                                                                                                                                                           |                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                            | 7.1.0 | Android, iOS |
| **`url`**                            | <code>string \| null</code>                                                                                                                                                                                                                   |                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                            | 7.1.0 | iOS          |

#### RequestFullRemindersAccessResult

| Prop         | Type                                                        | Description                                              | Since | Platform |
| ------------ | ----------------------------------------------------------- | -------------------------------------------------------- | ----- | -------- |
| **`result`** | <code><a href="#permissionstate">PermissionState</a></code> | The permission state of reminders read and write access. | 9.0.0 | iOS      |

#### CreateEventWithPromptResult

| Prop      | Type                        | Description                                                                                                                                             | Since | Platform     |
| --------- | --------------------------- | ------------------------------------------------------------------------------------------------------------------------------------------------------- | ----- | ------------ |
| **`ics`** | <code>File \| null</code>   | An `.ics` file (`text/calendar`) with one `VEVENT`. Always `null` on Android and iOS. On Web, set when the user confirms; `null` when the user cancels. | 8.8.0 | Web          |
| **`id`**  | <code>string \| null</code> | The identifier of the created event. Always `null` on Android and Web. Present on iOS when the user saves.                                              | 0.1.0 | Android, iOS |

#### CreateEventWithPromptOptions

| Prop                      | Type                                                                | Description                                                                                                                                                                                      | Default            | Since  | Platform          |
| ------------------------- | ------------------------------------------------------------------- | ------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------ | ------------------ | ------ | ----------------- |
| **`alerts`**              | <code>number[]</code>                                               | Alert times in minutes relative to the event start. Use negative numbers for reminders before the start, and positive numbers for reminders after the start. On iOS only 2 alerts are supported. |                    | 7.1.0  | iOS, Web          |
| **`autoDownloadIcsFile`** | <code>boolean</code>                                                | Start a browser download of the ICS file.                                                                                                                                                        | <code>true</code>  | 8.8.0  | Web               |
| **`availability`**        | <code><a href="#eventavailability">EventAvailability</a></code>     |                                                                                                                                                                                                  |                    | 7.1.0  | Android, iOS, Web |
| **`calendarId`**          | <code>string</code>                                                 |                                                                                                                                                                                                  |                    | 0.1.0  | iOS               |
| **`description`**         | <code>string</code>                                                 |                                                                                                                                                                                                  |                    | 7.1.0  | Android, iOS, Web |
| **`endDate`**             | <code>number</code>                                                 |                                                                                                                                                                                                  |                    | 0.1.0  | Android, iOS, Web |
| **`icsFileName`**         | <code>string</code>                                                 | Download filename for the `.ics` file. When omitted, a name is derived from `title` (fallback `event.ics`). If the value has no `.ics` extension, `.ics` is appended.                            |                    | 8.8.0  | Web               |
| **`invitees`**            | <code>string[]</code>                                               | An array of emails to invite.                                                                                                                                                                    |                    | 7.1.0  | Android           |
| **`isAllDay`**            | <code>boolean</code>                                                |                                                                                                                                                                                                  |                    | 0.1.0  | Android, iOS, Web |
| **`location`**            | <code>string</code>                                                 |                                                                                                                                                                                                  |                    | 0.1.0  | Android, iOS, Web |
| **`promptMessage`**       | <code>string</code>                                                 | Confirm dialog message. When omitted, the dialog uses the event title and time summary.                                                                                                          |                    | 8.8.0  | Web               |
| **`skipPrompt`**          | <code>boolean</code>                                                | Skip the confirm dialog and build the `.ics` file at once. Use it when the browser blocks `window.confirm` (for example in some iframes), or when you show your own prompt.                      | <code>false</code> | 8.12.0 | Web               |
| **`recurrence`**          | <code><a href="#eventrecurrencerule">EventRecurrenceRule</a></code> | Rules for creating a recurring event.                                                                                                                                                            |                    | 7.3.0  | Android, iOS, Web |
| **`startDate`**           | <code>number</code>                                                 |                                                                                                                                                                                                  |                    | 0.1.0  | Android, iOS, Web |
| **`title`**               | <code>string</code>                                                 |                                                                                                                                                                                                  |                    | 0.1.0  | Android, iOS, Web |
| **`url`**                 | <code>string</code>                                                 |                                                                                                                                                                                                  |                    | 0.1.0  | iOS, Web          |

#### EventRecurrenceRule

| Prop                 | Type                                                                | Description                                                                                                                                                             | Default        | Since | Platform          |
| -------------------- | ------------------------------------------------------------------- | ----------------------------------------------------------------------------------------------------------------------------------------------------------------------- | -------------- | ----- | ----------------- |
| **`byMonth`**        | <code>number[]</code>                                               | Limits a yearly recurrence to specific months of the year. The values should be between 1 and 12.                                                                       |                | 7.1.0 | Android, iOS, Web |
| **`byMonthDay`**     | <code>number[]</code>                                               | Limits a monthly recurrence to specific days of the month. The values should be between 1 and 31.                                                                       |                | 7.1.0 | Android, iOS, Web |
| **`byWeekDay`**      | <code>number[]</code>                                               | Limits a weekly recurrence to specific weekdays. The values should be between 1 and 7. 1 means Monday and 7 means Sunday.                                               |                | 7.3.0 | Android, iOS, Web |
| **`count`**          | <code>number</code>                                                 | The total number of occurrences. If set, the recurrence ends after this many occurrences. If `count` is provided, `end` is ignored.                                     |                | 7.3.0 | Android, iOS, Web |
| **`daysOfTheYear`**  | <code>number[]</code>                                               | Limits a yearly recurrence to specific days of the year (1 to 366).                                                                                                     |                | 7.3.0 | iOS, Web          |
| **`end`**            | <code>number</code>                                                 | End date of the recurrence series as a Unix timestamp in milliseconds.                                                                                                  |                | 7.1.0 | Android, iOS, Web |
| **`frequency`**      | <code><a href="#recurrencefrequency">RecurrenceFrequency</a></code> | How often the event repeats.                                                                                                                                            |                | 7.3.0 | Android, iOS, Web |
| **`interval`**       | <code>number</code>                                                 | The interval between recurrences. Use in combination with `frequency`. For example, a weekly event with an interval of 2, results in the event occurring every 2 weeks. | <code>1</code> | 7.3.0 | Android, iOS, Web |
| **`weeksOfTheYear`** | <code>number[]</code>                                               | Limits a yearly recurrence to specific ISO week numbers (1 to 53).                                                                                                      |                | 7.3.0 | iOS, Web          |

#### ModifyEventWithPromptResult

| Prop         | Type                                                                | Description                                                       | Since | Platform     |
| ------------ | ------------------------------------------------------------------- | ----------------------------------------------------------------- | ----- | ------------ |
| **`result`** | <code><a href="#eventeditaction">EventEditAction</a> \| null</code> | The action the user took in the editor. Always `null` on Android. | 9.0.0 | Android, iOS |

#### ModifyEventWithPromptOptions

| Prop               | Type                                                                | Description                                                                                                                                                                                      | Since  | Platform     |
| ------------------ | ------------------------------------------------------------------- | ------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------ | ------ | ------------ |
| **`alerts`**       | <code>number[]</code>                                               | Alert times in minutes relative to the event start. Use negative numbers for reminders before the start, and positive numbers for reminders after the start. On iOS only 2 alerts are supported. | 7.1.0  | iOS          |
| **`availability`** | <code><a href="#eventavailability">EventAvailability</a></code>     |                                                                                                                                                                                                  | 7.1.0  | Android, iOS |
| **`calendarId`**   | <code>string</code>                                                 |                                                                                                                                                                                                  | 0.1.0  | iOS          |
| **`description`**  | <code>string</code>                                                 |                                                                                                                                                                                                  | 7.1.0  | Android, iOS |
| **`endDate`**      | <code>number</code>                                                 |                                                                                                                                                                                                  | 0.1.0  | Android, iOS |
| **`id`**           | <code>string</code>                                                 | The ID of the event to be modified.                                                                                                                                                              | 7.1.0  | Android, iOS |
| **`instanceDate`** | <code>number</code>                                                 | The start time of the occurrence to modify, in milliseconds since the epoch. Use `startDate` from `listEventsInRange`. If omitted, the first occurrence of a recurring series is the target.     | 8.11.0 | iOS          |
| **`invitees`**     | <code>string[]</code>                                               | An array of emails to invite.                                                                                                                                                                    | 7.1.0  | Android      |
| **`isAllDay`**     | <code>boolean</code>                                                |                                                                                                                                                                                                  | 0.1.0  | Android, iOS |
| **`location`**     | <code>string</code>                                                 |                                                                                                                                                                                                  | 0.1.0  | Android, iOS |
| **`recurrence`**   | <code><a href="#eventrecurrencerule">EventRecurrenceRule</a></code> | Rules for creating a recurring event.                                                                                                                                                            | 7.3.0  | Android, iOS |
| **`startDate`**    | <code>number</code>                                                 |                                                                                                                                                                                                  | 0.1.0  | Android, iOS |
| **`title`**        | <code>string</code>                                                 |                                                                                                                                                                                                  | 0.1.0  | Android, iOS |
| **`url`**          | <code>string</code>                                                 |                                                                                                                                                                                                  | 0.1.0  | iOS          |

#### CreateEventResult

| Prop      | Type                        | Description                                                                                                      | Since | Platform     |
| --------- | --------------------------- | ---------------------------------------------------------------------------------------------------------------- | ----- | ------------ |
| **`ics`** | <code>File \| null</code>   | An `.ics` file (`text/calendar`) with one `VEVENT`. Always `null` on Android and iOS.                            | 8.5.0 | Web          |
| **`id`**  | <code>string \| null</code> | The identifier of the created event. Always `null` on Web. Present on Android and iOS after a successful create. | 0.4.0 | Android, iOS |

#### CreateEventOptions

| Prop                      | Type                                                                | Description                                                                                                                                                                                               | Default            | Since  | Platform          |
| ------------------------- | ------------------------------------------------------------------- | --------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------- | ------------------ | ------ | ----------------- |
| **`alerts`**              | <code>number[]</code>                                               | Alert times in minutes relative to the event start. Use negative numbers for alerts before the start, and positive numbers for alerts after the start.                                                    |                    | 7.1.0  | Android, iOS, Web |
| **`attendees`**           | <code>EventGuest[]</code>                                           | The event guests.                                                                                                                                                                                         |                    | 7.1.0  | Android, Web      |
| **`autoDownloadIcsFile`** | <code>boolean</code>                                                | Start a browser download of the ICS file.                                                                                                                                                                 | <code>false</code> | 8.8.0  | Web               |
| **`availability`**        | <code><a href="#eventavailability">EventAvailability</a></code>     |                                                                                                                                                                                                           |                    | 7.1.0  | Android, iOS, Web |
| **`calendarId`**          | <code>string</code>                                                 |                                                                                                                                                                                                           |                    | 0.1.0  | Android, iOS      |
| **`color`**               | <code>string</code>                                                 |                                                                                                                                                                                                           |                    | 7.1.0  | Android           |
| **`commit`**              | <code>boolean</code>                                                | Whether to save immediately (`true`) or batch changes for later (`false`).                                                                                                                                | <code>true</code>  | 7.1.0  | iOS               |
| **`description`**         | <code>string</code>                                                 |                                                                                                                                                                                                           |                    | 7.1.0  | Android, iOS, Web |
| **`duration`**            | <code>string</code>                                                 | Duration of the event in RFC2445 format. On Web, used when `endDate` is omitted; `endDate` wins if both are set.                                                                                          |                    | 7.1.0  | Android, Web      |
| **`endDate`**             | <code>number</code>                                                 |                                                                                                                                                                                                           |                    | 0.1.0  | Android, iOS, Web |
| **`icsFileName`**         | <code>string</code>                                                 | Download filename for the `.ics` file. When omitted, a name is derived from `title` (fallback `event.ics`). If the value has no `.ics` extension, `.ics` is appended.                                     |                    | 8.5.0  | Web               |
| **`isAllDay`**            | <code>boolean</code>                                                |                                                                                                                                                                                                           |                    | 0.1.0  | Android, iOS, Web |
| **`location`**            | <code>string</code>                                                 |                                                                                                                                                                                                           |                    | 0.1.0  | Android, iOS, Web |
| **`organizer`**           | <code>string</code>                                                 | Email of the event organizer.                                                                                                                                                                             |                    | 7.1.0  | Android, Web      |
| **`recurrence`**          | <code><a href="#eventrecurrencerule">EventRecurrenceRule</a></code> | Rules for creating a recurring event.                                                                                                                                                                     |                    | 7.3.0  | Android, iOS, Web |
| **`sequence`**            | <code>number</code>                                                 | Sequence number of the event in the `.ics` file. Raise it each time you re-issue the same `uid`, so calendar apps update the event. Calendar apps ignore a lower number for the same `uid`.               |                    | 8.12.0 | Web               |
| **`startDate`**           | <code>number</code>                                                 |                                                                                                                                                                                                           |                    | 0.1.0  | Android, iOS, Web |
| **`title`**               | <code>string</code>                                                 |                                                                                                                                                                                                           |                    | 0.4.0  | Android, iOS, Web |
| **`uid`**                 | <code>string</code>                                                 | Stable id of the event in the `.ics` file. When omitted, a new random id is made for each file. Reuse the same `uid` with a higher `sequence` to update or cancel an event that the user imported before. |                    | 8.12.0 | Web               |
| **`url`**                 | <code>string</code>                                                 |                                                                                                                                                                                                           |                    | 0.1.0  | iOS, Web          |

#### EventGuest

| Prop        | Type                | Since |
| ----------- | ------------------- | ----- |
| **`name`**  | <code>string</code> | 7.1.0 |
| **`email`** | <code>string</code> | 7.1.0 |

#### ModifyEventOptions

| Prop               | Type                                                                | Description                                                                                                                                                                                                                                                                                                                                   | Default                           | Since  | Platform     |
| ------------------ | ------------------------------------------------------------------- | --------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------- | --------------------------------- | ------ | ------------ |
| **`alerts`**       | <code>number[]</code>                                               | Alert times in minutes relative to the event start. Use negative numbers for alerts before the start, and positive numbers for alerts after the start.                                                                                                                                                                                        |                                   | 7.1.0  | Android, iOS |
| **`attendees`**    | <code>EventGuest[]</code>                                           | The event guests.                                                                                                                                                                                                                                                                                                                             |                                   | 7.1.0  | Android      |
| **`availability`** | <code><a href="#eventavailability">EventAvailability</a></code>     |                                                                                                                                                                                                                                                                                                                                               |                                   | 7.1.0  | Android, iOS |
| **`calendarId`**   | <code>string</code>                                                 |                                                                                                                                                                                                                                                                                                                                               |                                   | 0.1.0  | Android, iOS |
| **`color`**        | <code>string</code>                                                 |                                                                                                                                                                                                                                                                                                                                               |                                   | 7.1.0  | Android      |
| **`description`**  | <code>string</code>                                                 |                                                                                                                                                                                                                                                                                                                                               |                                   | 7.1.0  | Android, iOS |
| **`duration`**     | <code>string</code>                                                 | Duration of the event in RFC2445 format.                                                                                                                                                                                                                                                                                                      |                                   | 7.1.0  | Android      |
| **`endDate`**      | <code>number</code>                                                 |                                                                                                                                                                                                                                                                                                                                               |                                   | 0.1.0  | Android, iOS |
| **`id`**           | <code>string</code>                                                 | The ID of the event to be modified.                                                                                                                                                                                                                                                                                                           |                                   | 7.1.0  | Android, iOS |
| **`instanceDate`** | <code>number</code>                                                 | The start time of the occurrence to modify, in milliseconds since the epoch. Use `startDate` from `listEventsInRange`. If omitted, the first occurrence of a recurring series is the target. The call rejects when `recurrence` is also set and `span` is `THIS_EVENT`. Use `THIS_AND_FUTURE_EVENTS` to change the rule from this occurrence. |                                   | 8.11.0 | iOS          |
| **`isAllDay`**     | <code>boolean</code>                                                |                                                                                                                                                                                                                                                                                                                                               |                                   | 0.1.0  | Android, iOS |
| **`location`**     | <code>string</code>                                                 |                                                                                                                                                                                                                                                                                                                                               |                                   | 0.1.0  | Android, iOS |
| **`recurrence`**   | <code><a href="#eventrecurrencerule">EventRecurrenceRule</a></code> | Rules for creating a recurring event.                                                                                                                                                                                                                                                                                                         |                                   | 7.3.0  | Android, iOS |
| **`organizer`**    | <code>string</code>                                                 | Email of the event organizer.                                                                                                                                                                                                                                                                                                                 |                                   | 7.1.0  | Android      |
| **`span`**         | <code><a href="#eventspan">EventSpan</a></code>                     | The span of modifications.                                                                                                                                                                                                                                                                                                                    | <code>EventSpan.THIS_EVENT</code> |        | iOS          |
| **`startDate`**    | <code>number</code>                                                 |                                                                                                                                                                                                                                                                                                                                               |                                   | 0.1.0  | Android, iOS |
| **`title`**        | <code>string</code>                                                 |                                                                                                                                                                                                                                                                                                                                               |                                   | 0.4.0  | Android, iOS |
| **`url`**          | <code>string</code>                                                 |                                                                                                                                                                                                                                                                                                                                               |                                   | 0.1.0  | iOS          |

#### DeleteEventsByIdResult

| Prop          | Type                  | Description                        | Since | Platform     |
| ------------- | --------------------- | ---------------------------------- | ----- | ------------ |
| **`deleted`** | <code>string[]</code> | The ids that were deleted.         | 9.0.0 | Android, iOS |
| **`failed`**  | <code>string[]</code> | The ids that could not be deleted. | 9.0.0 | Android, iOS |

#### DeleteEventsByIdOptions

| Prop         | Type                                            | Description                                                                                                                                                                                                                      | Default                           | Since | Platform     |
| ------------ | ----------------------------------------------- | -------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------- | --------------------------------- | ----- | ------------ |
| **`commit`** | <code>boolean</code>                            | Whether to save the deletion to the event store immediately. Pass `false` to batch multiple changes and commit them together using `CapacitorCalendar.commit()`, which is more efficient than committing each save individually. | <code>true</code>                 | 8.3.0 | iOS          |
| **`ids`**    | <code>string[]</code>                           |                                                                                                                                                                                                                                  |                                   | 7.1.0 |              |
| **`span`**   | <code><a href="#eventspan">EventSpan</a></code> | How much of a recurring series to delete. On Android, `THIS_EVENT` cannot target a single recurring occurrence here — use `deleteEvent` with `instanceDate`. Those ids are reported in `failed`.                                 | <code>EventSpan.THIS_EVENT</code> | 7.1.0 | Android, iOS |

#### DeleteEventOptions

| Prop               | Type                                            | Description                                                                                                                                                                                                                                                                                                                                           | Default                           | Since | Platform     |
| ------------------ | ----------------------------------------------- | ----------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------- | --------------------------------- | ----- | ------------ |
| **`commit`**       | <code>boolean</code>                            | Whether to save the deletion to the event store immediately. Pass `false` to batch multiple changes and commit them together using `CapacitorCalendar.commit()`, which is more efficient than committing each save individually.                                                                                                                      | <code>true</code>                 | 8.3.0 | iOS          |
| **`id`**           | <code>string</code>                             | The ID of the event to delete.                                                                                                                                                                                                                                                                                                                        |                                   | 7.1.0 | Android, iOS |
| **`instanceDate`** | <code>number</code>                             | The start time of the occurrence to delete, in milliseconds since the epoch. Use `startDate` from `listEventsInRange`. On Android, required for `THIS_EVENT` on recurring events. If omitted with `THIS_AND_FUTURE_EVENTS`, the whole series is deleted. On iOS, optional since 8.11.0. If omitted, the first occurrence of the series is the target. |                                   | 8.3.0 | Android, iOS |
| **`span`**         | <code><a href="#eventspan">EventSpan</a></code> | How much of a recurring series to delete.                                                                                                                                                                                                                                                                                                             | <code>EventSpan.THIS_EVENT</code> | 7.1.0 | Android, iOS |

#### DeleteEventWithPromptResult

| Prop          | Type                 | Description                          | Since | Platform     |
| ------------- | -------------------- | ------------------------------------ | ----- | ------------ |
| **`deleted`** | <code>boolean</code> | Whether the user confirmed deletion. | 9.0.0 | Android, iOS |

#### DeleteEventWithPromptOptions

| Prop                    | Type                                            | Description                                                                                                                                                                                                                                                                                                                                           | Default                           | Since | Platform     |
| ----------------------- | ----------------------------------------------- | ----------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------- | --------------------------------- | ----- | ------------ |
| **`cancelButtonText`**  | <code>string</code>                             | Text to show on the cancel button.                                                                                                                                                                                                                                                                                                                    | <code>'Cancel'</code>             | 7.1.0 | Android, iOS |
| **`commit`**            | <code>boolean</code>                            | Whether to save the deletion to the event store immediately. Pass `false` to batch multiple changes and commit them together using `CapacitorCalendar.commit()`, which is more efficient than committing each save individually.                                                                                                                      | <code>true</code>                 | 8.3.0 | iOS          |
| **`confirmButtonText`** | <code>string</code>                             | Text to show on the confirm button.                                                                                                                                                                                                                                                                                                                   | <code>'Delete'</code>             | 7.1.0 | Android, iOS |
| **`id`**                | <code>string</code>                             | The ID of the event to delete.                                                                                                                                                                                                                                                                                                                        |                                   | 7.1.0 | Android, iOS |
| **`instanceDate`**      | <code>number</code>                             | The start time of the occurrence to delete, in milliseconds since the epoch. Use `startDate` from `listEventsInRange`. On Android, required for `THIS_EVENT` on recurring events. If omitted with `THIS_AND_FUTURE_EVENTS`, the whole series is deleted. On iOS, optional since 8.11.0. If omitted, the first occurrence of the series is the target. |                                   | 8.3.0 | Android, iOS |
| **`message`**           | <code>string</code>                             | Message of the dialog.                                                                                                                                                                                                                                                                                                                                |                                   | 7.1.0 | Android, iOS |
| **`span`**              | <code><a href="#eventspan">EventSpan</a></code> | How much of a recurring series to delete.                                                                                                                                                                                                                                                                                                             | <code>EventSpan.THIS_EVENT</code> | 7.1.0 | Android, iOS |
| **`title`**             | <code>string</code>                             | Title of the dialog.                                                                                                                                                                                                                                                                                                                                  |                                   | 7.1.0 | Android, iOS |

#### ListEventsInRangeResult

| Prop         | Type                         | Description                              | Since | Platform     |
| ------------ | ---------------------------- | ---------------------------------------- | ----- | ------------ |
| **`result`** | <code>CalendarEvent[]</code> | Events that overlap the requested range. | 8.6.0 | Android, iOS |

#### ListEventsInRangeOptions

| Prop              | Type                  | Description                                                                                                                                                                             | Since  |
| ----------------- | --------------------- | --------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------- | ------ |
| **`from`**        | <code>number</code>   | The start of the range, in milliseconds since the epoch. Events still in progress at this time are included.                                                                            | 7.1.0  |
| **`to`**          | <code>number</code>   | The end of the range, in milliseconds since the epoch. Events that begin at or after this time are typically excluded; prefer the next day's start when querying a single calendar day. | 7.1.0  |
| **`calendarIds`** | <code>string[]</code> | Ids of the calendars to search. When omitted or empty, all calendars are searched. Rejects if an id does not match a calendar.                                                          | 8.11.0 |

#### GetEventByIdResult

| Prop        | Type                                                            | Description                                             | Since  | Platform     |
| ----------- | --------------------------------------------------------------- | ------------------------------------------------------- | ------ | ------------ |
| **`event`** | <code><a href="#calendarevent">CalendarEvent</a> \| null</code> | The event for the given id, or `null` when none exists. | 8.11.0 | Android, iOS |

#### GetEventByIdOptions

| Prop     | Type                | Description   | Since  |
| -------- | ------------------- | ------------- | ------ |
| **`id`** | <code>string</code> | The event id. | 8.11.0 |

#### SelectCalendarsWithPromptResult

| Prop         | Type                    | Description                                                               | Since | Platform |
| ------------ | ----------------------- | ------------------------------------------------------------------------- | ----- | -------- |
| **`result`** | <code>Calendar[]</code> | Calendars the user confirmed in the chooser. Empty when the user cancels. | 8.4.0 | iOS      |

#### Calendar

| Prop                             | Type                                                                | Description                                                                                                                                           | Since | Platform     |
| -------------------------------- | ------------------------------------------------------------------- | ----------------------------------------------------------------------------------------------------------------------------------------------------- | ----- | ------------ |
| **`id`**                         | <code>string</code>                                                 |                                                                                                                                                       | 7.1.0 | Android, iOS |
| **`title`**                      | <code>string \| null</code>                                         | Display title of the calendar. May be `null` when the platform does not provide a title.                                                              | 7.1.0 | Android, iOS |
| **`internalTitle`**              | <code>string \| null</code>                                         | Internal name of the calendar (`CalendarContract.Calendars.NAME`).                                                                                    | 7.1.0 | Android      |
| **`color`**                      | <code>string \| null</code>                                         | Hex color string, or null when none is available. Format: `#RRGGBB` when opaque; `#RRGGBBAA` when alpha is below fully opaque.                        | 7.1.0 | Android, iOS |
| **`colorName`**                  | <code><a href="#systemcolorname">SystemColorName</a> \| null</code> | Named color if the stored color matches one of the system colors; otherwise null. May be null in dark mode or for custom hex. Always null on Android. | 8.8.0 | Android, iOS |
| **`isImmutable`**                | <code>boolean \| null</code>                                        |                                                                                                                                                       | 7.1.0 | iOS          |
| **`allowsContentModifications`** | <code>boolean \| null</code>                                        | Whether events can be added to or changed in this calendar.                                                                                           | 7.1.0 | Android, iOS |
| **`type`**                       | <code><a href="#calendartype">CalendarType</a> \| null</code>       |                                                                                                                                                       | 7.1.0 | iOS          |
| **`isSubscribed`**               | <code>boolean \| null</code>                                        |                                                                                                                                                       | 7.1.0 | iOS          |
| **`source`**                     | <code><a href="#calendarsource">CalendarSource</a> \| null</code>   |                                                                                                                                                       | 7.1.0 | iOS          |
| **`visible`**                    | <code>boolean \| null</code>                                        | Indicates if the events from this calendar should be shown.                                                                                           | 7.1.0 | Android      |
| **`accountName`**                | <code>string \| null</code>                                         | The account under which the calendar is registered.                                                                                                   | 7.1.0 | Android      |
| **`ownerAccount`**               | <code>string \| null</code>                                         | The owner of the calendar.                                                                                                                            | 7.1.0 | Android      |
| **`maxReminders`**               | <code>number \| null</code>                                         | Maximum number of reminders allowed per event.                                                                                                        | 7.1.0 | Android      |
| **`location`**                   | <code>string \| null</code>                                         |                                                                                                                                                       | 7.1.0 | Android      |

#### CalendarSource

| Prop        | Type                                                              | Since | Platform |
| ----------- | ----------------------------------------------------------------- | ----- | -------- |
| **`type`**  | <code><a href="#calendarsourcetype">CalendarSourceType</a></code> | 7.1.0 | iOS      |
| **`id`**    | <code>string</code>                                               | 7.1.0 | iOS      |
| **`title`** | <code>string</code>                                               | 7.1.0 | iOS      |

#### SelectCalendarsWithPromptOptions

| Prop               | Type                                                                                | Description                | Default                                                | Since |
| ------------------ | ----------------------------------------------------------------------------------- | -------------------------- | ------------------------------------------------------ | ----- |
| **`displayStyle`** | <code><a href="#calendarchooserdisplaystyle">CalendarChooserDisplayStyle</a></code> |                            | <code>CalendarChooserDisplayStyle.ALL_CALENDARS</code> | 7.1.0 |
| **`multiple`**     | <code>boolean</code>                                                                | Allow multiple selections. | <code>false</code>                                     | 7.1.0 |

#### FetchAllCalendarSourcesResult

| Prop         | Type                          | Description                                        | Since | Platform |
| ------------ | ----------------------------- | -------------------------------------------------- | ----- | -------- |
| **`result`** | <code>CalendarSource[]</code> | All calendar sources (accounts) known to EventKit. | 8.4.0 | iOS      |

#### ListCalendarsResult

| Prop            | Type                    | Description              | Since | Platform     |
| --------------- | ----------------------- | ------------------------ | ----- | ------------ |
| **`calendars`** | <code>Calendar[]</code> | All available calendars. | 9.0.0 | Android, iOS |

#### GetDefaultCalendarResult

| Prop           | Type                                                  | Description                                               | Since | Platform     |
| -------------- | ----------------------------------------------------- | --------------------------------------------------------- | ----- | ------------ |
| **`calendar`** | <code><a href="#calendar">Calendar</a> \| null</code> | The default calendar, or `null` when there is no default. | 9.0.0 | Android, iOS |

#### GetDefaultCalendarOptions

| Prop                      | Type                 | Description                                                                 | Default            | Since | Platform     |
| ------------------------- | -------------------- | --------------------------------------------------------------------------- | ------------------ | ----- | ------------ |
| **`useFallbackCalendar`** | <code>boolean</code> | When there is no system default calendar, use the first available calendar. | <code>false</code> | 8.4.0 | Android, iOS |

#### OpenCalendarOptions

| Prop           | Type                                                                        | Description                                                                                                                                              | Default                 | Since  | Platform     |
| -------------- | --------------------------------------------------------------------------- | -------------------------------------------------------------------------------------------------------------------------------------------------------- | ----------------------- | ------ | ------------ |
| **`date`**     | <code>number</code>                                                         | The date to open the calendar at, in milliseconds since the epoch.                                                                                       | <code>Date.now()</code> | 7.1.0  | Android, iOS |
| **`provider`** | <code><a href="#calendardayviewprovider">CalendarDayViewProvider</a></code> | Web calendar to open in a new browser tab, at the day of `date`. Without it, `openCalendar` rejects on Web, because browsers cannot open a calendar app. |                         | 8.12.0 | Web          |

#### CreateCalendarResult

| Prop     | Type                | Description                               | Since | Platform     |
| -------- | ------------------- | ----------------------------------------- | ----- | ------------ |
| **`id`** | <code>string</code> | Identifier of the newly created calendar. | 8.4.0 | Android, iOS |

#### CreateCalendarOptions

| Prop               | Type                                                                        | Description                                                                                                                                                                                                                | Default              | Since | Platform     |
| ------------------ | --------------------------------------------------------------------------- | -------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------- | -------------------- | ----- | ------------ |
| **`title`**        | <code>string</code>                                                         |                                                                                                                                                                                                                            |                      | 5.2.0 | Android, iOS |
| **`color`**        | <code><a href="#systemcolorname">SystemColorName</a> \| `#${string}`</code> | Named color (`blue`, …) or hex `#RRGGBB` / `#RRGGBBAA`. When omitted, Android and iOS use `#007AFF`. On Android, only hex is accepted; named colors reject with `Invalid color format.`                                    | <code>#007AFF</code> | 5.2.0 | Android, iOS |
| **`sourceId`**     | <code>string</code>                                                         | The EventKit source (account) where the calendar should be created. If provided, it must match an existing source from `fetchAllCalendarSources()`. If omitted, iCloud is used when available, otherwise the local source. |                      | 5.2.0 | iOS          |
| **`accountName`**  | <code>string</code>                                                         | The account under which the calendar is registered. Required on Android. Typically an email address.                                                                                                                       |                      | 7.1.0 | Android      |
| **`ownerAccount`** | <code>string</code>                                                         | The owner of the calendar. Required on Android. Typically an email address.                                                                                                                                                |                      | 7.1.0 | Android      |

#### DeleteCalendarOptions

| Prop     | Type                | Since | Platform     |
| -------- | ------------------- | ----- | ------------ |
| **`id`** | <code>string</code> | 7.1.0 | Android, iOS |

#### ModifyCalendarOptions

| Prop        | Type                                                                        | Description                                                                                                                                                                         | Since | Platform     |
| ----------- | --------------------------------------------------------------------------- | ----------------------------------------------------------------------------------------------------------------------------------------------------------------------------------- | ----- | ------------ |
| **`id`**    | <code>string</code>                                                         |                                                                                                                                                                                     | 7.2.0 | Android, iOS |
| **`title`** | <code>string</code>                                                         | Display title of the calendar. On Android this updates both `CALENDAR_DISPLAY_NAME` (`title`) and `Calendars.NAME` (`internalTitle`).                                               | 7.2.0 | Android, iOS |
| **`color`** | <code><a href="#systemcolorname">SystemColorName</a> \| `#${string}`</code> | Named color (`blue`, …) or hex `#RRGGBB` / `#RRGGBBAA`. If omitted, the color is left unchanged. On Android, only hex is accepted; named colors reject with `Invalid color format.` | 7.2.0 | Android, iOS |

#### CreateRemindersListResult

| Prop     | Type                | Description                                     | Since | Platform |
| -------- | ------------------- | ----------------------------------------------- | ----- | -------- |
| **`id`** | <code>string</code> | Identifier of the newly created reminders list. | 8.1.0 | iOS      |

#### CreateRemindersListOptions

| Prop           | Type                                                                        | Description                                                                                                                                                                                                                 | Default           | Since | Platform |
| -------------- | --------------------------------------------------------------------------- | --------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------- | ----------------- | ----- | -------- |
| **`color`**    | <code><a href="#systemcolorname">SystemColorName</a> \| `#${string}`</code> | Named color (`blue`, …) or hex `#RRGGBB` / `#RRGGBBAA`. When omitted, the platform chooses the list color.                                                                                                                  |                   | 8.1.0 | iOS      |
| **`commit`**   | <code>boolean</code>                                                        | Whether to save the list immediately. Pass `false` to batch changes and commit them with `CapacitorCalendar.commit()`.                                                                                                      | <code>true</code> | 8.1.0 | iOS      |
| **`sourceId`** | <code>string</code>                                                         | The calendar source (account) where the list should be created. If provided, it should match a source from `fetchAllCalendarSources()`. If omitted or unmatched, iCloud is used when available, otherwise the local source. |                   | 8.1.0 | iOS      |
| **`title`**    | <code>string</code>                                                         | The title of the list.                                                                                                                                                                                                      |                   | 8.1.0 | iOS      |

#### DeleteRemindersListOptions

| Prop         | Type                 | Description                                                                                                                                                                                                                      | Default           | Since | Platform |
| ------------ | -------------------- | -------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------- | ----------------- | ----- | -------- |
| **`commit`** | <code>boolean</code> | Whether to save the deletion to the event store immediately. Pass `false` to batch multiple changes and commit them together using `CapacitorCalendar.commit()`, which is more efficient than committing each save individually. | <code>true</code> | 8.2.0 | iOS      |
| **`id`**     | <code>string</code>  | Identifier of the reminders list to delete.                                                                                                                                                                                      |                   | 8.2.0 | iOS      |

#### GetDefaultRemindersListResult

| Prop                | Type                                                  | Description                                             | Since | Platform |
| ------------------- | ----------------------------------------------------- | ------------------------------------------------------- | ----- | -------- |
| **`remindersList`** | <code><a href="#calendar">Calendar</a> \| null</code> | The default reminders list, or `null` when none exists. | 9.0.0 | iOS      |

#### GetRemindersListsResult

| Prop                 | Type                    | Description                    | Since | Platform |
| -------------------- | ----------------------- | ------------------------------ | ----- | -------- |
| **`remindersLists`** | <code>Calendar[]</code> | All available reminders lists. | 9.0.0 | iOS      |

#### CreateReminderResult

| Prop     | Type                | Description                               | Since | Platform |
| -------- | ------------------- | ----------------------------------------- | ----- | -------- |
| **`id`** | <code>string</code> | Identifier of the newly created reminder. | 0.5.0 | iOS      |

#### CreateReminderOptions

| Prop                 | Type                                                      | Description                                                                                                                                                                                                                                    | Default           | Since | Platform |
| -------------------- | --------------------------------------------------------- | ---------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------- | ----------------- | ----- | -------- |
| **`alerts`**         | <code>number[]</code>                                     | Alert times in minutes relative to the reminder start. Use negative numbers for alerts before the start, and positive numbers for alerts after the start. On iOS only 2 alerts are supported.                                                  |                   | 7.1.0 |          |
| **`commit`**         | <code>boolean</code>                                      | Whether to save immediately (`true`) or batch changes for later (`false`). Pass `false` to batch multiple changes and commit them together using `CapacitorCalendar.commit()`, which is more efficient than committing each save individually. | <code>true</code> | 8.7.0 | iOS      |
| **`completionDate`** | <code>number</code>                                       |                                                                                                                                                                                                                                                |                   | 7.1.0 |          |
| **`dueDate`**        | <code>number</code>                                       | When the reminder should be completed, in milliseconds since the epoch. On iOS, if `startDate` is omitted, it is set to this value.                                                                                                            |                   | 7.1.0 |          |
| **`isCompleted`**    | <code>boolean</code>                                      |                                                                                                                                                                                                                                                |                   | 7.1.0 |          |
| **`listId`**         | <code>string</code>                                       |                                                                                                                                                                                                                                                |                   | 7.1.0 |          |
| **`location`**       | <code>string</code>                                       |                                                                                                                                                                                                                                                |                   | 7.1.0 |          |
| **`notes`**          | <code>string</code>                                       |                                                                                                                                                                                                                                                |                   | 7.1.0 |          |
| **`priority`**       | <code>number</code>                                       | Priority: `0` none, `1` highest through `9` lowest.                                                                                                                                                                                            |                   | 7.1.0 |          |
| **`recurrence`**     | <code><a href="#recurrencerule">RecurrenceRule</a></code> |                                                                                                                                                                                                                                                |                   | 7.1.0 | iOS      |
| **`startDate`**      | <code>number</code>                                       | When the reminder starts, in milliseconds since the epoch. Relative `alerts` use this date.                                                                                                                                                    |                   | 7.1.0 |          |
| **`title`**          | <code>string</code>                                       |                                                                                                                                                                                                                                                |                   | 7.1.0 |          |
| **`url`**            | <code>string</code>                                       |                                                                                                                                                                                                                                                |                   | 7.1.0 |          |

#### RecurrenceRule

| Prop            | Type                                                                | Description                                                                        | Since | Platform |
| --------------- | ------------------------------------------------------------------- | ---------------------------------------------------------------------------------- | ----- | -------- |
| **`frequency`** | <code><a href="#recurrencefrequency">RecurrenceFrequency</a></code> | How often the reminder repeats.                                                    | 7.1.0 | iOS      |
| **`interval`**  | <code>number</code>                                                 | How often it repeats (e.g. 1 for every occurrence, 2 for every second occurrence). | 7.1.0 | iOS      |
| **`end`**       | <code>number</code>                                                 | End of the recurrence series as a Unix timestamp in milliseconds.                  | 7.1.0 | iOS      |

#### DeleteRemindersByIdResult

| Prop          | Type                  | Description                        | Since | Platform |
| ------------- | --------------------- | ---------------------------------- | ----- | -------- |
| **`deleted`** | <code>string[]</code> | The ids that were deleted.         | 9.0.0 | iOS      |
| **`failed`**  | <code>string[]</code> | The ids that could not be deleted. | 9.0.0 | iOS      |

#### DeleteRemindersByIdOptions

| Prop      | Type                  | Since |
| --------- | --------------------- | ----- |
| **`ids`** | <code>string[]</code> | 7.1.0 |

#### DeleteReminderOptions

| Prop         | Type                 | Description                                                                                                                                                                                                                                    | Default           | Since | Platform |
| ------------ | -------------------- | ---------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------- | ----------------- | ----- | -------- |
| **`commit`** | <code>boolean</code> | Whether to save immediately (`true`) or batch changes for later (`false`). Pass `false` to batch multiple changes and commit them together using `CapacitorCalendar.commit()`, which is more efficient than committing each save individually. | <code>true</code> | 8.7.0 | iOS      |
| **`id`**     | <code>string</code>  |                                                                                                                                                                                                                                                |                   | 7.1.0 |          |

#### ModifyReminderOptions

| Prop                 | Type                                                              | Description                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                     | Default           | Since | Platform |
| -------------------- | ----------------------------------------------------------------- | ------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------- | ----------------- | ----- | -------- |
| **`alerts`**         | <code>number[] \| null</code>                                     | Alert times in minutes relative to the reminder start. Use negative numbers for alerts before the start, and positive numbers for alerts after the start. Omit or pass `undefined` to leave existing alerts unchanged. Pass `null` or an empty array `[]` to clear alerts. On iOS, when both `startDate` and `dueDate` are cleared in the same call, alerts are cleared even if `alerts` is set. When clearing dates across separate batched calls, pass `alerts: null` or `[]` explicitly. On iOS only 2 alerts are supported. |                   | 7.1.0 |          |
| **`commit`**         | <code>boolean</code>                                              | Whether to save immediately (`true`) or batch changes for later (`false`). Pass `false` to batch multiple changes and commit them together using `CapacitorCalendar.commit()`, which is more efficient than committing each save individually.                                                                                                                                                                                                                                                                                  | <code>true</code> | 8.7.0 | iOS      |
| **`completionDate`** | <code>number \| null</code>                                       | When the reminder was completed, in milliseconds since the epoch. Omit or pass `undefined` to leave the existing value unchanged. Since 8.7.0, pass `null` to clear. Clearing this date does not mark the reminder incomplete; set `isCompleted` to `false` for that.                                                                                                                                                                                                                                                           |                   | 7.1.0 |          |
| **`dueDate`**        | <code>number \| null</code>                                       | When the reminder is due, in milliseconds since the epoch. On iOS, if `startDate` is omitted and the reminder has no start, it is set to this value. Omit or pass `undefined` to leave the existing value unchanged. Since 8.7.0, pass `null` to clear. Clearing only `dueDate` leaves an existing start unchanged (including a start previously copied from due). Pass `startDate: null` together with `dueDate: null` to remove scheduling.                                                                                   |                   | 7.1.0 |          |
| **`id`**             | <code>string</code>                                               |                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                 |                   | 7.1.0 |          |
| **`isCompleted`**    | <code>boolean</code>                                              |                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                 |                   | 7.1.0 |          |
| **`listId`**         | <code>string</code>                                               |                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                 |                   | 7.1.0 |          |
| **`location`**       | <code>string \| null</code>                                       | Location for the reminder. Omit or pass `undefined` to leave the existing value unchanged. Since 8.7.0, pass `null` to clear.                                                                                                                                                                                                                                                                                                                                                                                                   |                   | 7.1.0 |          |
| **`notes`**          | <code>string \| null</code>                                       | Notes for the reminder. Omit or pass `undefined` to leave the existing value unchanged. Since 8.7.0, pass `null` to clear.                                                                                                                                                                                                                                                                                                                                                                                                      |                   | 7.1.0 |          |
| **`priority`**       | <code>number</code>                                               | Priority: `0` none, `1` highest through `9` lowest. Omit to leave the existing value unchanged.                                                                                                                                                                                                                                                                                                                                                                                                                                 |                   | 7.1.0 |          |
| **`recurrence`**     | <code><a href="#recurrencerule">RecurrenceRule</a> \| null</code> | Recurrence rule for the reminder. Omit or pass `undefined` to leave the existing value unchanged. Since 8.7.0, pass `null` to clear.                                                                                                                                                                                                                                                                                                                                                                                            |                   | 7.1.0 | iOS      |
| **`startDate`**      | <code>number \| null</code>                                       | When the reminder starts, in milliseconds since the epoch. Relative `alerts` use this date. Omit or pass `undefined` to leave the existing value unchanged. Since 8.7.0, pass `null` to clear. If a due date remains, clearing start sets start to the due date (it does not keep the previous start). Pass `dueDate: null` as well to remove scheduling.                                                                                                                                                                       |                   | 7.1.0 |          |
| **`title`**          | <code>string</code>                                               |                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                 |                   | 7.1.0 |          |
| **`url`**            | <code>string \| null</code>                                       | URL associated with the reminder. Omit or pass `undefined` to leave the existing value unchanged. Since 8.7.0, pass `null` to clear.                                                                                                                                                                                                                                                                                                                                                                                            |                   | 7.1.0 |          |

#### GetReminderByIdResult

| Prop         | Type                                                  | Description                                                | Since | Platform |
| ------------ | ----------------------------------------------------- | ---------------------------------------------------------- | ----- | -------- |
| **`result`** | <code><a href="#reminder">Reminder</a> \| null</code> | The reminder for the given id, or `null` when none exists. | 7.1.0 | iOS      |

#### Reminder

| Prop                 | Type                          | Description                                         | Since | Platform |
| -------------------- | ----------------------------- | --------------------------------------------------- | ----- | -------- |
| **`id`**             | <code>string</code>           |                                                     | 7.1.0 |          |
| **`title`**          | <code>string \| null</code>   |                                                     | 7.1.0 |          |
| **`listId`**         | <code>string \| null</code>   |                                                     | 7.1.0 |          |
| **`isCompleted`**    | <code>boolean</code>          |                                                     | 7.1.0 |          |
| **`priority`**       | <code>number \| null</code>   | Priority: `0` none, `1` highest through `9` lowest. | 7.1.0 |          |
| **`notes`**          | <code>string \| null</code>   |                                                     | 7.1.0 |          |
| **`location`**       | <code>string \| null</code>   |                                                     | 7.1.0 |          |
| **`url`**            | <code>string \| null</code>   |                                                     | 7.1.0 |          |
| **`startDate`**      | <code>number \| null</code>   |                                                     | 7.1.0 |          |
| **`dueDate`**        | <code>number \| null</code>   |                                                     | 7.1.0 |          |
| **`completionDate`** | <code>number \| null</code>   |                                                     | 7.1.0 |          |
| **`recurrence`**     | <code>RecurrenceRule[]</code> |                                                     | 7.1.0 | iOS      |
| **`alerts`**         | <code>number[]</code>         |                                                     | 7.1.0 |          |

#### GetReminderByIdOptions

| Prop     | Type                | Since |
| -------- | ------------------- | ----- |
| **`id`** | <code>string</code> | 7.1.0 |

#### GetRemindersFromListsResult

| Prop         | Type                    | Description                         | Since | Platform |
| ------------ | ----------------------- | ----------------------------------- | ----- | -------- |
| **`result`** | <code>Reminder[]</code> | Reminders from the requested lists. | 5.3.0 | iOS      |

#### GetRemindersFromListsOptions

| Prop          | Type                  | Since |
| ------------- | --------------------- | ----- |
| **`listIds`** | <code>string[]</code> | 7.1.0 |

#### DeleteReminderWithPromptResult

| Prop          | Type                 | Description                          | Since | Platform |
| ------------- | -------------------- | ------------------------------------ | ----- | -------- |
| **`deleted`** | <code>boolean</code> | Whether the user confirmed deletion. | 7.2.0 | iOS      |

#### DeleteReminderWithPromptOptions

| Prop                    | Type                | Description                         | Default               | Since |
| ----------------------- | ------------------- | ----------------------------------- | --------------------- | ----- |
| **`id`**                | <code>string</code> |                                     |                       | 7.2.0 |
| **`title`**             | <code>string</code> | Title of the dialog.                |                       | 7.2.0 |
| **`message`**           | <code>string</code> | Message of the dialog.              |                       | 7.2.0 |
| **`confirmButtonText`** | <code>string</code> | Text to show on the confirm button. | <code>'Delete'</code> | 7.2.0 |
| **`cancelButtonText`**  | <code>string</code> | Text to show on the cancel button.  | <code>'Cancel'</code> | 7.2.0 |

#### UpdateRemindersListResult

| Prop     | Type                | Description                               | Since | Platform |
| -------- | ------------------- | ----------------------------------------- | ----- | -------- |
| **`id`** | <code>string</code> | Identifier of the updated reminders list. | 8.2.0 | iOS      |

#### UpdateRemindersListOptions

| Prop         | Type                                                                        | Description                                                                                                              | Default           | Since | Platform |
| ------------ | --------------------------------------------------------------------------- | ------------------------------------------------------------------------------------------------------------------------ | ----------------- | ----- | -------- |
| **`color`**  | <code><a href="#systemcolorname">SystemColorName</a> \| `#${string}`</code> | Named color (`blue`, …) or hex `#RRGGBB` / `#RRGGBBAA`. If omitted, the color is left unchanged.                         |                   | 8.2.0 | iOS      |
| **`commit`** | <code>boolean</code>                                                        | Whether to save the update immediately. Pass `false` to batch changes and commit them with `CapacitorCalendar.commit()`. | <code>true</code> | 8.2.0 | iOS      |
| **`id`**     | <code>string</code>                                                         | The identifier of the list to update.                                                                                    |                   | 8.2.0 | iOS      |
| **`title`**  | <code>string</code>                                                         | The new title of the list. If omitted, the title is left unchanged.                                                      |                   | 8.2.0 | iOS      |

### Type Aliases

#### PermissionState

<code>'prompt' | 'prompt-with-rationale' | 'granted' | 'denied'</code>

#### RecurrenceFrequency

<code>'daily' | 'weekly' | 'monthly' | 'yearly'</code>

#### EventEditAction

<code>'canceled' | 'saved' | 'deleted'</code>

#### SystemColorName

Named iOS system color.

<code>'blue' | 'brown' | 'gray' | 'green' | 'indigo' | 'orange' | 'pink' | 'purple' | 'red' | 'teal' | 'yellow'</code>

#### CalendarDayViewProvider

Web calendar services that `openCalendar` can open at a day view.
Yahoo <a href="#calendar">Calendar</a> has no day view link.

<code>'google' | 'outlook' | 'office365'</code>

#### RemindersList

A reminders list on iOS.

Same shape as {@link <a href="#calendar">Calendar</a>} today. Android-only calendar fields
(`visible`, `accountName`, `ownerAccount`, `maxReminders`, `internalTitle`,
`location`) are always `null` on reminder list payloads.

<code>
  <a href="#calendar">Calendar</a>
</code>

### Enums

#### CalendarPermissionScope

| Members               | Value                         | Description                                                                                                                                                                                                                      | Since | Platform     |
| --------------------- | ----------------------------- | -------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------- | ----- | ------------ |
| **`READ_CALENDAR`**   | <code>'readCalendar'</code>   | Permission required for reading calendar events.                                                                                                                                                                                 | 7.1.0 | Android, iOS |
| **`READ_REMINDERS`**  | <code>'readReminders'</code>  | Permission required for reading reminders. On Android, reminders are not supported. `checkPermission` and `checkAllPermissions` return `"prompt"` for this scope. `requestPermission` rejects with `Invalid scope.`.             | 7.1.0 | iOS          |
| **`WRITE_CALENDAR`**  | <code>'writeCalendar'</code>  | Permission required for adding or modifying calendar events.                                                                                                                                                                     | 7.1.0 | Android, iOS |
| **`WRITE_REMINDERS`** | <code>'writeReminders'</code> | Permission required for adding or modifying reminders. On Android, reminders are not supported. `checkPermission` and `checkAllPermissions` return `"prompt"` for this scope. `requestPermission` rejects with `Invalid scope.`. | 7.1.0 | iOS          |

#### AttendeeRole

| Members               | Value                         | Since | Platform     |
| --------------------- | ----------------------------- | ----- | ------------ |
| **`UNKNOWN`**         | <code>'unknown'</code>        | 7.1.0 | Android, iOS |
| **`REQUIRED`**        | <code>'required'</code>       | 7.1.0 | iOS          |
| **`OPTIONAL`**        | <code>'optional'</code>       | 7.1.0 | iOS          |
| **`CHAIR`**           | <code>'chair'</code>          | 7.1.0 | iOS          |
| **`NON_PARTICIPANT`** | <code>'nonParticipant'</code> | 7.1.0 | Android, iOS |
| **`ATTENDEE`**        | <code>'attendee'</code>       | 7.1.0 | Android      |
| **`ORGANIZER`**       | <code>'organizer'</code>      | 7.1.0 | Android      |
| **`PERFORMER`**       | <code>'performer'</code>      | 7.1.0 | Android      |
| **`SPEAKER`**         | <code>'speaker'</code>        | 7.1.0 | Android      |

#### AttendeeStatus

| Members          | Value                    | Since | Platform     |
| ---------------- | ------------------------ | ----- | ------------ |
| **`NONE`**       | <code>'none'</code>      | 7.1.0 | Android      |
| **`ACCEPTED`**   | <code>'accepted'</code>  | 7.1.0 | Android, iOS |
| **`DECLINED`**   | <code>'declined'</code>  | 7.1.0 | Android, iOS |
| **`INVITED`**    | <code>'invited'</code>   | 7.1.0 | Android      |
| **`UNKNOWN`**    | <code>'unknown'</code>   | 7.1.0 | iOS          |
| **`PENDING`**    | <code>'pending'</code>   | 7.1.0 | iOS          |
| **`TENTATIVE`**  | <code>'tentative'</code> | 7.1.0 | Android, iOS |
| **`DELEGATED`**  | <code>'delegated'</code> | 7.1.0 | iOS          |
| **`COMPLETED`**  | <code>'completed'</code> | 7.1.0 | iOS          |
| **`IN_PROCESS`** | <code>'inProcess'</code> | 7.1.0 | iOS          |

#### AttendeeType

| Members        | Value                   | Since | Platform     |
| -------------- | ----------------------- | ----- | ------------ |
| **`UNKNOWN`**  | <code>'unknown'</code>  | 7.1.0 | Android, iOS |
| **`PERSON`**   | <code>'person'</code>   | 7.1.0 | iOS          |
| **`ROOM`**     | <code>'room'</code>     | 7.1.0 | iOS          |
| **`RESOURCE`** | <code>'resource'</code> | 7.1.0 | Android, iOS |
| **`GROUP`**    | <code>'group'</code>    | 7.1.0 | iOS          |
| **`REQUIRED`** | <code>'required'</code> | 7.1.0 | Android      |
| **`NONE`**     | <code>'none'</code>     | 7.1.0 | Android      |
| **`OPTIONAL`** | <code>'optional'</code> | 7.1.0 | Android      |

#### EventAvailability

| Members             | Value           | Since | Platform     |
| ------------------- | --------------- | ----- | ------------ |
| **`NOT_SUPPORTED`** | <code>-1</code> | 7.1.0 | iOS          |
| **`BUSY`**          |                 | 7.1.0 | Android, iOS |
| **`FREE`**          |                 | 7.1.0 | Android, iOS |
| **`TENTATIVE`**     |                 | 7.1.0 | Android, iOS |
| **`UNAVAILABLE`**   |                 | 7.1.0 | iOS          |

#### EventStatus

| Members         | Value                    | Since | Platform     |
| --------------- | ------------------------ | ----- | ------------ |
| **`NONE`**      | <code>'none'</code>      | 7.1.0 | iOS          |
| **`CONFIRMED`** | <code>'confirmed'</code> | 7.1.0 | Android, iOS |
| **`TENTATIVE`** | <code>'tentative'</code> | 7.1.0 | Android, iOS |
| **`CANCELED`**  | <code>'canceled'</code>  | 7.1.0 | Android, iOS |

#### EventSpan

| Members                      | Description                                                     | Since |
| ---------------------------- | --------------------------------------------------------------- | ----- |
| **`THIS_EVENT`**             | Only the identified event or occurrence.                        | 7.1.0 |
| **`THIS_AND_FUTURE_EVENTS`** | The identified occurrence and future occurrences in the series. | 7.1.0 |

#### CalendarType

| Members            | Since |
| ------------------ | ----- |
| **`LOCAL`**        | 7.1.0 |
| **`CAL_DAV`**      | 7.1.0 |
| **`EXCHANGE`**     | 7.1.0 |
| **`SUBSCRIPTION`** | 7.1.0 |
| **`BIRTHDAY`**     | 7.1.0 |

#### CalendarSourceType

| Members          | Since |
| ---------------- | ----- |
| **`LOCAL`**      | 7.1.0 |
| **`EXCHANGE`**   | 7.1.0 |
| **`CAL_DAV`**    | 7.1.0 |
| **`MOBILE_ME`**  | 7.1.0 |
| **`SUBSCRIBED`** | 7.1.0 |
| **`BIRTHDAYS`**  | 7.1.0 |

#### CalendarChooserDisplayStyle

| Members                       | Since |
| ----------------------------- | ----- |
| **`ALL_CALENDARS`**           | 0.2.0 |
| **`WRITABLE_CALENDARS_ONLY`** | 0.2.0 |

</docgen-api>

## Contributing

See [CONTRIBUTING.md](CONTRIBUTING.md) for guidelines.

## License

This project is licensed under the **MIT License**. See [LICENSE](LICENSE) for details.
