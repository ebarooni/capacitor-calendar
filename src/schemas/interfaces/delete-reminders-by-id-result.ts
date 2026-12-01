/**
 * @since 7.1.0
 */
export interface DeleteRemindersByIdResult {
  /**
   * The ids that were deleted and the ids that failed.
   *
   * @platform iOS
   * @since 9.0.0
   */
  result: {
    /**
     * Ids that were deleted.
     */
    deleted: string[];
    /**
     * Ids that could not be deleted.
     */
    failed: string[];
  };
}
