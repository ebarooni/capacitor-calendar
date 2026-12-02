import type { RemindersList } from './reminders-list';

/**
 * @since 7.1.0
 */
export interface GetRemindersListsResult {
  /**
   * All available reminders lists.
   *
   * @platform iOS
   * @since 9.0.0
   */
  remindersLists: RemindersList[];
}
