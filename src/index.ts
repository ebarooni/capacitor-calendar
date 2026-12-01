import { registerPlugin } from '@capacitor/core';

import type { CapacitorCalendarPlugin } from './definitions';
import { AttendeeRole } from './schemas/enums/attendee-role';
import { AttendeeStatus } from './schemas/enums/attendee-status';
import { AttendeeType } from './schemas/enums/attendee-type';
import { CalendarChooserDisplayStyle } from './schemas/enums/calendar-chooser-display-style';
import { CalendarPermissionScope } from './schemas/enums/calendar-permission-scope';
import { CalendarSourceType } from './schemas/enums/calendar-source-type';
import { CalendarType } from './schemas/enums/calendar-type';
import { CapacitorCalendarErrorCode } from './schemas/enums/capacitor-calendar-error-code';
import { EventAvailability } from './schemas/enums/event-availability';
import { EventSpan } from './schemas/enums/event-span';
import { EventStatus } from './schemas/enums/event-status';
import { ReminderRecurrenceFrequency } from './schemas/enums/reminder-recurrence-frequency';
import type { Calendar } from './schemas/interfaces/calendar';
import type { CalendarChangedEvent } from './schemas/interfaces/calendar-changed-event';
import type { CalendarEvent } from './schemas/interfaces/calendar-event';
import type { CalendarLinks } from './schemas/interfaces/calendar-links';
import type { CalendarSource } from './schemas/interfaces/calendar-source';
import type { CheckAllPermissionsResult } from './schemas/interfaces/check-all-permissions-result';
import type { CheckPermissionOptions } from './schemas/interfaces/check-permission-options';
import type { CheckPermissionResult } from './schemas/interfaces/check-permission-result';
import type { CreateCalendarOptions } from './schemas/interfaces/create-calendar-options';
import type { CreateCalendarResult } from './schemas/interfaces/create-calendar-result';
import type { CreateEventOptions } from './schemas/interfaces/create-event-options';
import type { CreateEventResult } from './schemas/interfaces/create-event-result';
import type { CreateEventWithPromptOptions } from './schemas/interfaces/create-event-with-prompt-options';
import type { CreateEventWithPromptResult } from './schemas/interfaces/create-event-with-prompt-result';
import type { CreateIcsFileOptions } from './schemas/interfaces/create-ics-file-options';
import type { CreateReminderOptions } from './schemas/interfaces/create-reminder-options';
import type { CreateReminderResult } from './schemas/interfaces/create-reminder-result';
import type { CreateRemindersListOptions } from './schemas/interfaces/create-reminders-list-options';
import type { CreateRemindersListResult } from './schemas/interfaces/create-reminders-list-result';
import type { DeleteCalendarOptions } from './schemas/interfaces/delete-calendar-options';
import type { DeleteEventOptions } from './schemas/interfaces/delete-event-options';
import type { DeleteEventWithPromptOptions } from './schemas/interfaces/delete-event-with-prompt-options';
import type { DeleteEventWithPromptResult } from './schemas/interfaces/delete-event-with-prompt-result';
import type { DeleteEventsByIdOptions } from './schemas/interfaces/delete-events-by-id-options';
import type { DeleteEventsByIdResult } from './schemas/interfaces/delete-events-by-id-result';
import type { DeleteReminderOptions } from './schemas/interfaces/delete-reminder-options';
import type { DeleteReminderWithPromptOptions } from './schemas/interfaces/delete-reminder-with-prompt-options';
import type { DeleteReminderWithPromptResult } from './schemas/interfaces/delete-reminder-with-prompt-result';
import type { DeleteRemindersByIdOptions } from './schemas/interfaces/delete-reminders-by-id-options';
import type { DeleteRemindersByIdResult } from './schemas/interfaces/delete-reminders-by-id-result';
import type { DeleteRemindersListOptions } from './schemas/interfaces/delete-reminders-list-options';
import type { EventGuest } from './schemas/interfaces/event-guest';
import type { EventRecurrenceRule } from './schemas/interfaces/event-recurrence-rule';
import type { FetchAllCalendarSourcesResult } from './schemas/interfaces/fetch-all-calendar-sources-result';
import type { GetDefaultCalendarOptions } from './schemas/interfaces/get-default-calendar-options';
import type { GetDefaultCalendarResult } from './schemas/interfaces/get-default-calendar-result';
import type { GetDefaultRemindersListResult } from './schemas/interfaces/get-default-reminders-list-result';
import type { GetEventByIdOptions } from './schemas/interfaces/get-event-by-id-options';
import type { GetEventByIdResult } from './schemas/interfaces/get-event-by-id-result';
import type { GetReminderByIdOptions } from './schemas/interfaces/get-reminder-by-id-options';
import type { GetReminderByIdResult } from './schemas/interfaces/get-reminder-by-id-result';
import type { GetRemindersFromListsOptions } from './schemas/interfaces/get-reminders-from-lists-options';
import type { GetRemindersFromListsResult } from './schemas/interfaces/get-reminders-from-lists-result';
import type { GetRemindersListsResult } from './schemas/interfaces/get-reminders-lists-result';
import type { ListCalendarsResult } from './schemas/interfaces/list-calendars-result';
import type { ListEventsInRangeOptions } from './schemas/interfaces/list-events-in-range-options';
import type { ListEventsInRangeResult } from './schemas/interfaces/list-events-in-range-result';
import type { ModifyCalendarOptions } from './schemas/interfaces/modify-calendar-options';
import type { ModifyEventOptions } from './schemas/interfaces/modify-event-options';
import type { ModifyEventWithPromptOptions } from './schemas/interfaces/modify-event-with-prompt-options';
import type { ModifyEventWithPromptResult } from './schemas/interfaces/modify-event-with-prompt-result';
import type { ModifyReminderOptions } from './schemas/interfaces/modify-reminder-options';
import type { OpenCalendarOptions } from './schemas/interfaces/open-calendar-options';
import type { RecurrenceRule } from './schemas/interfaces/recurrence-rule';
import type { Reminder } from './schemas/interfaces/reminder';
import type { ReminderRecurrenceRule } from './schemas/interfaces/reminder-recurrence-rule';
import type { RemindersList } from './schemas/interfaces/reminders-list';
import type { RequestAllPermissionsResult } from './schemas/interfaces/request-all-permissions-result';
import type { RequestFullCalendarAccessResult } from './schemas/interfaces/request-full-calendar-access-result';
import type { RequestFullRemindersAccessResult } from './schemas/interfaces/request-full-reminders-access-result';
import type { RequestPermissionOptions } from './schemas/interfaces/request-permission-options';
import type { RequestPermissionResult } from './schemas/interfaces/request-permission-result';
import type { RequestReadOnlyCalendarAccessResult } from './schemas/interfaces/request-read-only-calendar-access-result';
import type { RequestWriteOnlyCalendarAccessResult } from './schemas/interfaces/request-write-only-calendar-access-result';
import type { SelectCalendarsWithPromptOptions } from './schemas/interfaces/select-calendars-with-prompt-options';
import type { SelectCalendarsWithPromptResult } from './schemas/interfaces/select-calendars-with-prompt-result';
import type { ShareIcsFileOptions } from './schemas/interfaces/share-ics-file-options';
import type { StartListeningOptions } from './schemas/interfaces/start-listening-options';
import type { UpdateRemindersListOptions } from './schemas/interfaces/update-reminders-list-options';
import type { UpdateRemindersListResult } from './schemas/interfaces/update-reminders-list-result';
import type { CalendarDayViewProvider } from './schemas/types/calendar-day-view-provider';
import type { CalendarLinkProvider } from './schemas/types/calendar-link-provider';
import type { EventEditAction } from './schemas/types/event-edit-action';
import type { RecurrenceFrequency } from './schemas/types/recurrence-frequency';
import type { SystemColorName } from './schemas/types/system-color-name';
import { getCalendarDayLink, getCalendarLinks } from './web/calendar-links';
import { createIcsFile } from './web/create-ics-file';
import { downloadIcsFile } from './web/download-ics-file';
import { shareIcsFile } from './web/share-ics-file';

const CapacitorCalendar = registerPlugin<CapacitorCalendarPlugin>('CapacitorCalendar', {
  web: () => import('./web').then((m) => new m.CapacitorCalendarWeb()),
});

export * from './definitions';
export type {
  Calendar,
  CalendarChangedEvent,
  CalendarDayViewProvider,
  CalendarEvent,
  CalendarLinkProvider,
  CalendarLinks,
  CalendarSource,
  CheckAllPermissionsResult,
  CheckPermissionOptions,
  CheckPermissionResult,
  CreateCalendarOptions,
  CreateCalendarResult,
  CreateEventOptions,
  CreateEventResult,
  CreateEventWithPromptOptions,
  CreateEventWithPromptResult,
  CreateIcsFileOptions,
  CreateReminderOptions,
  CreateReminderResult,
  CreateRemindersListOptions,
  CreateRemindersListResult,
  DeleteCalendarOptions,
  DeleteEventOptions,
  DeleteEventWithPromptOptions,
  DeleteEventWithPromptResult,
  DeleteEventsByIdOptions,
  DeleteEventsByIdResult,
  DeleteReminderOptions,
  DeleteReminderWithPromptOptions,
  DeleteReminderWithPromptResult,
  DeleteRemindersByIdOptions,
  DeleteRemindersByIdResult,
  DeleteRemindersListOptions,
  EventEditAction,
  EventGuest,
  EventRecurrenceRule,
  FetchAllCalendarSourcesResult,
  GetDefaultCalendarOptions,
  GetDefaultCalendarResult,
  GetDefaultRemindersListResult,
  GetEventByIdOptions,
  GetEventByIdResult,
  GetReminderByIdOptions,
  GetReminderByIdResult,
  GetRemindersFromListsOptions,
  GetRemindersFromListsResult,
  GetRemindersListsResult,
  ListCalendarsResult,
  ListEventsInRangeOptions,
  ListEventsInRangeResult,
  ModifyCalendarOptions,
  ModifyEventOptions,
  ModifyEventWithPromptOptions,
  ModifyEventWithPromptResult,
  ModifyReminderOptions,
  OpenCalendarOptions,
  RecurrenceRule,
  Reminder,
  ReminderRecurrenceRule,
  RemindersList,
  RequestAllPermissionsResult,
  RequestFullCalendarAccessResult,
  RequestFullRemindersAccessResult,
  RequestPermissionOptions,
  RequestPermissionResult,
  RequestReadOnlyCalendarAccessResult,
  RequestWriteOnlyCalendarAccessResult,
  SelectCalendarsWithPromptOptions,
  SelectCalendarsWithPromptResult,
  ShareIcsFileOptions,
  StartListeningOptions,
  SystemColorName,
  UpdateRemindersListOptions,
  UpdateRemindersListResult,
};
export {
  CalendarPermissionScope,
  CapacitorCalendarErrorCode,
  EventAvailability,
  EventSpan,
  CalendarChooserDisplayStyle,
  CalendarType,
  CalendarSourceType,
  ReminderRecurrenceFrequency,
  RecurrenceFrequency,
  EventStatus,
  AttendeeRole,
  AttendeeType,
  AttendeeStatus,
  CapacitorCalendar,
  downloadIcsFile,
  createIcsFile,
  getCalendarLinks,
  getCalendarDayLink,
  shareIcsFile,
};
