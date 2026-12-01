import type { PermissionState } from '@capacitor/core';

import type { CalendarPermissionScope } from '../enums/calendar-permission-scope';

/**
 * @since 7.1.0
 */
export interface RequestAllPermissionsResult {
  /**
   * The permission state of each scope.
   *
   * @platform Android, iOS
   * @since 9.0.0
   */
  result: Record<CalendarPermissionScope, PermissionState>;
}
