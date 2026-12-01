import type { PermissionState } from '@capacitor/core';

/**
 * @since 9.0.0
 */
export interface RequestFullRemindersAccessResult {
  /**
   * The permission state of reminders read and write access.
   *
   * @platform iOS
   * @since 9.0.0
   */
  result: PermissionState;
}
