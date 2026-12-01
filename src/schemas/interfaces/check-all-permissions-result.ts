import type { PermissionState } from '@capacitor/core';

/**
 * The current permission state of each permission scope.
 *
 * @since 7.1.0
 */
export interface CheckAllPermissionsResult {
  /**
   * The current permission state of calendar read access.
   *
   * @platform Android, iOS
   * @since 9.0.0
   */
  readCalendar: PermissionState;
  /**
   * The current permission state of calendar write access.
   *
   * @platform Android, iOS
   * @since 9.0.0
   */
  writeCalendar: PermissionState;
  /**
   * The current permission state of reminders read access.
   * Always `prompt` on Android.
   *
   * @platform Android, iOS
   * @since 9.0.0
   */
  readReminders: PermissionState;
  /**
   * The current permission state of reminders write access.
   * Always `prompt` on Android.
   *
   * @platform Android, iOS
   * @since 9.0.0
   */
  writeReminders: PermissionState;
}
