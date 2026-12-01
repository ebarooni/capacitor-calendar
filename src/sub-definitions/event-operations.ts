import type { CreateEventOptions } from '../schemas/interfaces/create-event-options';
import type { CreateEventResult } from '../schemas/interfaces/create-event-result';
import type { CreateEventWithPromptOptions } from '../schemas/interfaces/create-event-with-prompt-options';
import type { CreateEventWithPromptResult } from '../schemas/interfaces/create-event-with-prompt-result';
import type { DeleteEventOptions } from '../schemas/interfaces/delete-event-options';
import type { DeleteEventWithPromptOptions } from '../schemas/interfaces/delete-event-with-prompt-options';
import type { DeleteEventWithPromptResult } from '../schemas/interfaces/delete-event-with-prompt-result';
import type { DeleteEventsByIdOptions } from '../schemas/interfaces/delete-events-by-id-options';
import type { DeleteEventsByIdResult } from '../schemas/interfaces/delete-events-by-id-result';
import type { GetEventByIdOptions } from '../schemas/interfaces/get-event-by-id-options';
import type { GetEventByIdResult } from '../schemas/interfaces/get-event-by-id-result';
import type { ListEventsInRangeOptions } from '../schemas/interfaces/list-events-in-range-options';
import type { ListEventsInRangeResult } from '../schemas/interfaces/list-events-in-range-result';
import type { ModifyEventOptions } from '../schemas/interfaces/modify-event-options';
import type { ModifyEventWithPromptOptions } from '../schemas/interfaces/modify-event-with-prompt-options';
import type { ModifyEventWithPromptResult } from '../schemas/interfaces/modify-event-with-prompt-result';

export interface EventOperations {
  /**
   * Opens a calendar UI to create an event.
   * On Android and iOS, opens the system editor. On Android, `id` is always `null`.
   * On Web, shows a confirm dialog, then builds an `.ics` `File` when the user confirms.
   * See MCP `docs://web-behavior` for Web details.
   *
   * @example
   * const options = {
   *   title: 'Test event',
   *   startDate: Date.now(),
   * }
   * await CapacitorCalendar.createEventWithPrompt(options)
   *
   * @throws {Error} `Frequency must be provided.` — when `recurrence` is set without `frequency` (Android, iOS).
   * @throws {Error} `Invalid frequency.` — when `recurrence.frequency` is not a supported value (Android, iOS).
   *
   * @platform Android, iOS, Web
   * @since 0.1.0
   */
  createEventWithPrompt(options?: CreateEventWithPromptOptions): Promise<CreateEventWithPromptResult>;
  /**
   * Opens a system calendar interface to modify an event.
   * On Android always returns `null`.
   *
   * @example
   * const options = {
   *   id: 'EVENT_ID',
   *   title: 'New title',
   * }
   * await CapacitorCalendar.modifyEventWithPrompt(options);
   *
   * @throws {Error} `Event not found.` — when no event exists for `id`, or no occurrence starts at `instanceDate` (iOS).
   * @throws {Error} `Frequency must be provided.` — when `recurrence` is set without `frequency`.
   * @throws {Error} `Invalid frequency.` — when `recurrence.frequency` is not a supported value.
   *
   * @platform Android, iOS
   * @since 6.6.0
   */
  modifyEventWithPrompt(options: ModifyEventWithPromptOptions): Promise<ModifyEventWithPromptResult>;
  /**
   * Creates an event in the calendar.
   * On Android and iOS, inserts into the system calendar and returns its `id`.
   * On Web, builds an `.ics` `File` as `ics` (no calendar store). See MCP `docs://web-behavior`.
   *
   * @example
   * const { id, ics } = await CapacitorCalendar.createEvent({
   *   title: 'Team standup',
   *   startDate: Date.now(),
   *   icsFileName: 'team-standup.ics',
   *   autoDownloadIcsFile: true,
   * });
   *
   * @throws {Error} `Frequency must be provided.` — when `recurrence` is set without `frequency` (Android, iOS).
   * @throws {Error} `Invalid frequency.` — when `recurrence.frequency` is not a supported value (Android, iOS).
   *
   * @platform Android, iOS, Web
   * @since 0.4.0
   */
  createEvent(options: CreateEventOptions): Promise<CreateEventResult>;
  /**
   * Modifies an event.
   * Fields that you omit keep their current values.
   *
   * @throws {Error} `Event not found.` — when no event exists for `id`, or no occurrence starts at `instanceDate` (iOS).
   * @throws {Error} `Frequency must be provided.` — when `recurrence` is set without `frequency`.
   * @throws {Error} `Invalid frequency.` — when `recurrence.frequency` is not a supported value.
   * @throws {Error} `Recurrence cannot be changed for a single occurrence. Use THIS_AND_FUTURE_EVENTS.` — when `recurrence` is set with `instanceDate` and `THIS_EVENT` on a recurring event (iOS).
   *
   * @platform Android, iOS
   * @since 6.6.0
   */
  modifyEvent(options: ModifyEventOptions): Promise<void>;
  /**
   * Deletes multiple events.
   *
   * @deprecated Use `deleteEvent(...)`.
   * @platform Android, iOS
   * @since 0.11.0
   */
  deleteEventsById(options: DeleteEventsByIdOptions): Promise<DeleteEventsByIdResult>;
  /**
   * Deletes an event.
   *
   * @throws {Error} `Event not found.` — when no event exists for `id`, or no occurrence starts at `instanceDate` (iOS).
   * @platform Android, iOS
   * @since 7.1.0
   */
  deleteEvent(options: DeleteEventOptions): Promise<void>;
  /**
   * Opens a dialog to delete an event.
   *
   * @throws {Error} `Event not found.` — when no event exists for `id`, or no occurrence starts at `instanceDate` (iOS).
   * @platform Android, iOS
   * @since 7.1.0
   */
  deleteEventWithPrompt(options: DeleteEventWithPromptOptions): Promise<DeleteEventWithPromptResult>;
  /**
   * Retrieves events that overlap a date range.
   *
   * An event is included when its time interval intersects `[from, to]`, including
   * multi-day events that span the range without starting or ending inside it.
   * Pass `calendarIds` to search only some calendars.
   *
   * @example
   * const startOfDay = new Date();
   * startOfDay.setHours(0, 0, 0, 0);
   * const startOfNextDay = new Date(startOfDay);
   * startOfNextDay.setDate(startOfNextDay.getDate() + 1);
   *
   * const { result } = await CapacitorCalendar.listEventsInRange({
   *   from: startOfDay.getTime(),
   *   to: startOfNextDay.getTime(),
   * });
   *
   * @platform Android, iOS
   * @since 0.10.0
   */
  listEventsInRange(options: ListEventsInRangeOptions): Promise<ListEventsInRangeResult>;
  /**
   * Retrieves an event by id.
   *
   * For a recurring event, the result is the first occurrence on iOS and the series master on Android.
   *
   * @example
   * const { event } = await CapacitorCalendar.getEventById({ id: eventId });
   *
   * @platform Android, iOS
   * @since 8.11.0
   */
  getEventById(options: GetEventByIdOptions): Promise<GetEventByIdResult>;
}
