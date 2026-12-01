/**
 * @since 7.1.0
 */
export interface DeleteEventsByIdResult {
  /**
   * The ids that were deleted.
   *
   * @platform Android, iOS
   * @since 9.0.0
   */
  deleted: string[];
  /**
   * The ids that could not be deleted.
   *
   * @platform Android, iOS
   * @since 9.0.0
   */
  failed: string[];
}
