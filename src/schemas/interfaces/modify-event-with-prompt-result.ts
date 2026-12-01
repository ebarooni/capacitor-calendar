import type { EventEditAction } from '../types/event-edit-action';

/**
 * @since 9.0.0
 */
export interface ModifyEventWithPromptResult {
  /**
   * The action the user took in the editor.
   * Always `null` on Android.
   *
   * @platform Android, iOS
   * @since 9.0.0
   */
  result: EventEditAction | null;
}
