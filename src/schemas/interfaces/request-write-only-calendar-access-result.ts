import type { PermissionState } from '@capacitor/core';

/**
 * @since 9.0.0
 */
export interface RequestWriteOnlyCalendarAccessResult {
  /**
   * The permission state of calendar write access.
   *
   * @platform Android, iOS
   * @since 9.0.0
   */
  result: PermissionState;
}
