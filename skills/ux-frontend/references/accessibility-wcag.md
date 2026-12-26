# Accessibility (WCAG 2.1 AA) & Responsiveness

## 1. Semantic HTML & ARIA

- Use native interactive elements: `<button>` for actions, `<a href>` for navigation, plus `<nav>`, `<main>`, `<header>`, `<section>`, `<dialog>`.
- Never make a clickable `<div>` or `<span>` without proper role, `tabIndex={0}`, and `Enter`/`Space` keyboard handling (strongly prefer `<button>`).
- Provide `aria-label` on all icon-only buttons.
- Use `aria-live="polite"` for status updates/toasts and `aria-live="assertive"` only for critical errors.
- Bind inline validation errors to inputs using `aria-invalid="true"` and `aria-describedby`.

## 2. Keyboard Navigation & Focus Management

- Every primary user flow must be 100% operable via `Tab`, `Shift+Tab`, `Enter`, `Space`, `Esc`, and arrow keys (for menus, tabs, radio groups).
- Never remove focus outlines without providing a high-contrast replacement (`focus-visible:ring-2 focus-visible:ring-offset-2`).
- Modals, dialogs, and drawers must trap focus while open, close on `Esc`, and restore focus to the trigger element when closed.

## 3. Contrast, Touch Targets & Motion

- Minimum contrast: **4.5:1** for normal text; **3:1** for large text (>=18px bold or >=24px) and interactive borders/icons.
- Never rely on color alone to convey state (pair color with an icon or text label).
- Minimum interactive target size: **40x40px** on desktop and **44x44px** on mobile.
- Keep transitions short and functional (150ms–250ms). Always respect `prefers-reduced-motion: reduce`.

## 4. Real-World Responsiveness

- Prevent unintended page-level horizontal overflow.
- For dense data tables on mobile, convert rows into stacked cards or wrap the table in a contained horizontal scroll area with a clear scroll affordance.
- Keep frequent actions comfortably reachable on mobile and ensure form inputs use `>= 16px` font size to prevent unwanted iOS auto-zoom.
