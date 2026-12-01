/**
 * @since 7.1.0
 */
export interface DeleteRemindersByIdResult {
  /**
   * The ids that were deleted.
   *
   * @platform iOS
   * @since 9.0.0
   */
  deleted: string[];
  /**
   * The ids that could not be deleted.
   *
   * @platform iOS
   * @since 9.0.0
   */
  failed: string[];
}
