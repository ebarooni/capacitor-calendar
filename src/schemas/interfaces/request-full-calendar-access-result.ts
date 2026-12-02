import type { PermissionState } from '@capacitor/core';

/**
 * @since 9.0.0
 */
export interface RequestFullCalendarAccessResult {
  /**
   * The permission state of calendar read and write access.
   *
   * @platform Android, iOS
   * @since 9.0.0
   */
  result: PermissionState;
}
