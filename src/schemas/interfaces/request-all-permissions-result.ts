import type { PermissionState } from '@capacitor/core';

/**
 * The permission state after the request of each permission scope.
 *
 * @since 7.1.0
 */
export interface RequestAllPermissionsResult {
  /**
   * The permission state after the request of calendar read access.
   *
   * @platform Android, iOS
   * @since 9.0.0
   */
  readCalendar: PermissionState;
  /**
   * The permission state after the request of calendar write access.
   *
   * @platform Android, iOS
   * @since 9.0.0
   */
  writeCalendar: PermissionState;
  /**
   * The permission state after the request of reminders read access.
   * Always `prompt` on Android.
   *
   * @platform Android, iOS
   * @since 9.0.0
   */
  readReminders: PermissionState;
  /**
   * The permission state after the request of reminders write access.
   * Always `prompt` on Android.
   *
   * @platform Android, iOS
   * @since 9.0.0
   */
  writeReminders: PermissionState;
}
