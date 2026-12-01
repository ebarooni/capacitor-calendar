import type { PermissionState } from '@capacitor/core';

/**
 * @since 9.0.0
 */
export interface RequestPermissionResult {
  /**
   * The permission state of the requested scope.
   *
   * @platform Android, iOS
   * @since 9.0.0
   */
  result: PermissionState;
}
