import type { PermissionState } from '@capacitor/core';

/**
 * @since 9.0.0
 */
export interface RequestReadOnlyCalendarAccessResult {
  /**
   * The permission state of calendar read access.
   *
   * @platform Android
   * @since 9.0.0
   */
  result: PermissionState;
}
