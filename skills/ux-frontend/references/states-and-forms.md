# UI States & Form UX

## 1. Mandatory States for Every Screen / Component

Never ship only the happy path. Explicitly handle:

1. **Loading:**
   - Use skeletons that match the final content dimensions to prevent Cumulative Layout Shift (CLS).
   - For action buttons, disable the button while pending, preserve its width, and show a spinner with a progressive verb (e.g., "Saving...").
2. **Empty State:**
   - Distinguish between "no items created yet" and "no results match current filters/search".
   - Briefly explain why it is empty and provide a clear next step (a direct CTA or a "Clear filters" button).
3. **Error State:**
   - Explain what failed in plain, human language (never expose raw error codes or stack traces).
   - Always provide a recovery path: "Try again" button, inline correction, or support action.
4. **Content Edge Cases:**
   - Very long strings: `truncate` with tooltip or controlled wrapping (`break-words`).
   - Missing images/avatars: consistent fallback with initials or neutral placeholder icon.
   - Numeric extremes: `0`, negative numbers, long decimals, and millions.
   - Extreme list sizes: 1 item, empty list, and hundreds/thousands of items (pagination or virtualization).
5. **Feedback & Destructive Actions:**
   - Confirm async actions with non-intrusive toasts or Optimistic UI with automatic rollback on failure.
   - Destructive actions require explicit confirmation with an action-named destructive button (e.g., "Delete account") or an immediate "Undo" option.

## 2. Form UX Rules

- **Always-visible labels:** use explicit `<label>` elements linked via `htmlFor`/`id`. Use `placeholder` solely for format examples.
- **Single-column layout:** improves vertical scan speed; group fields horizontally only for natural pairs (e.g., City/State, Start/End date, Expiry/CVV).
- **Smart validation timing:**
  - Validate on `onBlur` or form submit (do not show errors prematurely while the user is typing for the first time).
  - Once a field displays an error, revalidate on `onChange` so the error clears immediately as the user fixes it.
- **Actionable error messages:** state how to fix the issue (e.g., "Use at least 8 characters including 1 number" instead of "Invalid password").
- **Preserve user input:** never wipe form values after a server error.
- **Keyboard & autofill ergonomics:** set proper `type`, `inputMode`, `autoComplete`, and `enterKeyHint` attributes.
- **Required vs. optional clarity:** if most fields are required, mark only the optional ones with "(optional)".
