# UX Audit Checklist

When auditing an existing screen or component, structure findings by severity (**Critical**, **Major**, **Polish**) across these 6 dimensions:

## 1. Clarity & Hierarchy (3-Second Test)
- [ ] Is the screen's purpose and primary action obvious within 3 seconds?
- [ ] Is there at most 1 primary CTA competing for attention?
- [ ] Can any decorative element, border, or copy be removed without losing clarity?

## 2. User Flow & Cognitive Load
- [ ] Are steps and input fields reduced to the minimum required?
- [ ] Are secondary options progressively disclosed instead of cluttering the initial view?
- [ ] Does the user always know where they are and how to go back?

## 3. State Coverage
- [ ] Are loading states (skeletons / pending buttons) handled without Layout Shift?
- [ ] Is the empty state helpful (distinguishing initial empty vs. empty search results)?
- [ ] Are errors explained in plain language with a clear recovery action?
- [ ] Are long strings, zero values, and missing media handled gracefully?

## 4. Forms & Feedback
- [ ] Do all fields have visible `<label>` elements and actionable validation messages?
- [ ] Do destructive actions have explicit confirmation or Undo?
- [ ] Does every asynchronous action provide immediate, clear feedback?

## 5. Accessibility & Keyboard
- [ ] Is the full flow keyboard-accessible with visible focus rings?
- [ ] Do contrast ratios meet >= 4.5:1 and mobile touch targets meet >= 44px?
- [ ] Is HTML semantic, with `aria-label` on icon-only controls?

## 6. Design System Consistency
- [ ] Does it reuse existing repository components, spacing, typography, and color tokens?
- [ ] Is UX copy terminology consistent across headings, buttons, and notifications?
