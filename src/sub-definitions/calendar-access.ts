import type { CheckAllPermissionsResult } from '../schemas/interfaces/check-all-permissions-result';
import type { CheckPermissionOptions } from '../schemas/interfaces/check-permission-options';
import type { CheckPermissionResult } from '../schemas/interfaces/check-permission-result';
import type { RequestAllPermissionsResult } from '../schemas/interfaces/request-all-permissions-result';
import type { RequestFullCalendarAccessResult } from '../schemas/interfaces/request-full-calendar-access-result';
import type { RequestPermissionOptions } from '../schemas/interfaces/request-permission-options';
import type { RequestPermissionResult } from '../schemas/interfaces/request-permission-result';
import type { RequestReadOnlyCalendarAccessResult } from '../schemas/interfaces/request-read-only-calendar-access-result';
import type { RequestWriteOnlyCalendarAccessResult } from '../schemas/interfaces/request-write-only-calendar-access-result';

/**
 * @since 7.1.0
 */
export interface CalendarAccess {
  /**
   * Retrieves the current permission state for a given scope.
   * On Android, `readReminders` and `writeReminders` resolve to `"prompt"`.
   *
   * @example
   * CapacitorCalendar.checkPermission({ scope: CalendarPermissionScope.READ_CALENDAR });
   *
   * @throws {Error} `Scope must be provided.` — when `scope` is missing.
   * @throws {Error} `Invalid scope.` — when `scope` is invalid.
   * @throws {Error} `Unhandled permission state.` — when the native status cannot be mapped.
   *
   * @platform Android, iOS
   * @since 0.1.0
   */
  checkPermission(options: CheckPermissionOptions): Promise<CheckPermissionResult>;

  /**
   * Retrieves the current state of all permissions.
   * On Android, reminder keys always resolve to `"prompt"`.
   *
   * @throws {Error} `Unhandled permission state.` — when a native status cannot be mapped.
   *
   * @platform Android, iOS
   * @since 0.1.0
   */
  checkAllPermissions(): Promise<CheckAllPermissionsResult>;

  /**
   * Requests permission for a given scope.
   * On Android, `readReminders` and `writeReminders` reject with `Invalid scope.`
   *
   * @example
   * CapacitorCalendar.requestPermission({ scope: CalendarPermissionScope.READ_CALENDAR });
   *
   * @throws {Error} `Scope must be provided.` — when `scope` is missing.
   * @throws {Error} `Invalid scope.` — when `scope` is invalid, or a reminders scope on Android.
   *
   * @deprecated Use {@link requestWriteOnlyCalendarAccess},
   * {@link requestReadOnlyCalendarAccess} (Android),
   * {@link requestFullCalendarAccess} (also for read on iOS),
   * or {@link requestFullRemindersAccess} instead.
   *
   * @platform Android, iOS
   * @since 0.1.0
   */
  requestPermission(options: RequestPermissionOptions): Promise<RequestPermissionResult>;

  /**
   * Requests permission for all calendar and reminder permissions.
   * On Android, only calendar permissions are requested; reminder keys stay `"prompt"`.
   *
   * @deprecated Use {@link requestFullCalendarAccess} or {@link requestFullRemindersAccess} instead.
   * @platform Android, iOS
   * @since 0.1.0
   */
  requestAllPermissions(): Promise<RequestAllPermissionsResult>;

  /**
   * Requests write access to the calendar.
   *
   * @permissions
   * | Platform  | Required |
   * |-----------|---------------------|
   * | iOS 17+   | `NSCalendarsWriteOnlyAccessUsageDescription` |
   * | iOS 16    | `NSCalendarsUsageDescription` |
   * | Android   | `android.permission.WRITE_CALENDAR` |
   *
   * @platform Android, iOS
   * @since 5.4.0
   */
  requestWriteOnlyCalendarAccess(): Promise<RequestWriteOnlyCalendarAccessResult>;

  /**
   * Requests read access to the calendar.
   *
   * @permissions
   * | Platform  | Required |
   * |-----------|---------------------|
   * | Android   | `android.permission.READ_CALENDAR` |
   *
   * @platform Android
   * @since 5.4.0
   */
  requestReadOnlyCalendarAccess(): Promise<RequestReadOnlyCalendarAccessResult>;

  /**
   * Requests read and write access to the calendar.
   *
   * @permissions
   * | Platform  | Required |
   * |-----------|---------------------|
   * | iOS 17+   | `NSCalendarsFullAccessUsageDescription` |
   * | iOS 16    | `NSCalendarsUsageDescription` |
   * | Android   | `android.permission.READ_CALENDAR` & `android.permission.WRITE_CALENDAR` |
   *
   * @platform Android, iOS
   * @since 5.4.0
   */
  requestFullCalendarAccess(): Promise<RequestFullCalendarAccessResult>;
}
