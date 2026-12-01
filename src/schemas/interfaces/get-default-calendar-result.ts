import type { Calendar } from './calendar';

/**
 * @since 9.0.0
 */
export interface GetDefaultCalendarResult {
  /**
   * The default calendar, or `null` when there is no default.
   *
   * @platform Android, iOS
   * @since 9.0.0
   */
  calendar: Calendar | null;
}
