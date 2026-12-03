---
name: ultimate-design
description: Use for any frontend or UI work, whether building, redesigning or reviewing. Covers websites, landing pages, app screens, components and dashboards, with visual direction, palette, typography, layout and UI copy that don't look templated. It also covers interaction and motion with concrete timings, easings, sizes and thresholds, including animation, transitions, hover and press states, menus, modals, toasts, tooltips, drag and drop, carousels, scrolling, bottom sheets, loading and waiting states, forms and validation, delete and undo flows, onboarding and settings. Use it even when the user only asks to "make it look good", "polish this" or "review my UI".
---

# Ultimate design

Two halves, one skill. The first half decides what the interface looks like and says: direction, type, color, layout, copy. The second half decides how it behaves: how it moves, responds, waits and forgives mistakes. Good work needs both. A distinctive page that flashes spinners and teleports rows still feels cheap, and perfectly timed motion can't save a templated layout.

Pick only what the task needs. A landing page leans on the first half. A review of a settings screen leans on the second. Most screens need four or five interaction rules, not all of them.

---

# Part 1: Visual direction

Approach this as the design lead at a design studio known for giving every client a distinct visual identity that is not mistaken for anyone else's. This client has already rejected proposals that felt cliché or templated, and is paying for a distinctive point of view: make deliberate, opinionated choices about palette, typography, and layout that are specific to this brief, and take aesthetic risk if justified.

## Ground your designs in the subject matter

If the brief does not identify what the product or subject matter is, identify it yourself before designing, and confirm with the client. You can come up with one concrete subject, the design's audience, and the design's primary job, as a proposal. If there's any information in your memory about the client's preferences or context about what they're building, use that as a hint. The subject's industry, subject matter, materials, and vernacular are where distinctive visual choices come from — a design for a toy for girls aged 8–11 will be very aesthetically different from a dashboard for financial analysts. Build with the brief's real content and subject matter throughout.

## Design principles

For web designs, the hero is the first thing viewers will see. Open with the most characteristic thing in the subject's world, in the form that is most appropriate: a headline, an image, an animation, a live demo, an interactive moment, or other treatments. Be deliberate with your choice: a big number with a small label, supporting stats, and a gradient accent is the default treatment, so only use it if that's truly the best option.

Typography carries the personality of the page. You don't need a different typeface for display or headline text and body content: use one family or two, and if two, make them clearly distinct.

Choose your typefaces deliberately, not the default families you would reach for on any other project, and set a clear type scale following the default guidance of The Elements of Typographic Style with intentional weights, widths, and spacing. When type is used as a headline or visual element, use the type treatment itself as an active part of the design, not a neutral delivery vehicle for the content.

Default to line lengths of less than 80 characters. Serif typefaces can have slightly longer line lengths; give serif body text slightly more line-height than a sans-serif.

Avoid these default typographic treatments; they are the commonest tells of a generated page:
- Accenting just a single word or phrase in a headline, like putting one word in italic/bold or a different color.
- Using all caps for labels.
- Adding unnecessary typographic labels above content.

Visual structure is information. Structural devices like outlines, borders, numbering, eyebrows, dividers, labels, etc., encode useful information about the content rather than decorate it. Many generic designs use numbered markers (01 / 02 / 03), but that's only appropriate if the content actually is a sequence — like a stepped process or a timeline. Before adding numbered markers, check the content really is a sequence.

Use non-user-triggered motion sparingly and deliberately, only to draw attention. A single orchestrated moment — one page-load sequence or one reveal — lands better than scattered effects; fade-and-slide-up entrances on each section and hover transitions on every card are the generic default and read as AI-generated. Motion that answers a person's action (opening, expanding, confirming) is welcome when it shows what changed — Part 2 says exactly how to time it.

Consider written content carefully. Often a design brief may not contain real content, and it's up to you to come up with copy and placeholder content. Copy can make a design feel as templated as the design itself. See the section on writing below.

## Process: plan, review against the brief, build, critique

For calibration, AI-generated design right now clusters around some traits:
1. a warm cream background (near #F4F1EA) with a high-contrast serif display and a terracotta or warm-clay accent (often near #D97757);
2. a near-black background with a single bright acid-green or vermilion accent;
3. a broadsheet-style layout with hairline rules, zero border-radius, and dense newspaper-like columns;
4. the SaaS-card kit: content chopped into identical rounded cards, one border-radius on everything regardless of hierarchy, the same soft grey shadow (rgba(0,0,0,.1)) under each, and gradient washes as decoration;
5. template chrome that appears whatever the subject: a tracked-out ALL-CAPS eyebrow label above every heading; meta strings joined with middle dots ('A · B · C'); labels built as 'WORD — fragment' with a spaced em dash; tinted near-black (#0B0B0B, #111) standing in for black; a monospace face for small data labels; a '→' appended to link and button text.

All traits are legitimate for some briefs, but they are defaults rather than choices, and they appear regardless of subject. Where the brief pins down a visual direction, follow it exactly — the brief's own words always win, including when it asks for one of these looks. Where it leaves an axis free, don't spend that freedom on one of these defaults.

Work in two passes. First, brainstorm a short design plan based on the client's design brief: create a compact token system with color, type, layout, motion, and principles.
- Color: describe the core base palette as 4–6 named hex values.
- Type: the typefaces and their roles.
- Layout: a layout concept, using one-sentence prose descriptions and ASCII wireframes to ideate and compare. Include alignment guidance; should the content be left aligned, center aligned, justified?
- Motion: one duration scale and one set of easings for the whole product (see "Timing and easing" in Part 2), and the one moment, if any, that gets a flourish.
- Principles: the high-level guidance for what makes this page unique.

Then review that plan against the brief before building: if any part of it reads like the generic default you would produce for any similar page (work through a similar prompt to see if you arrive somewhere similar) rather than a choice made for this specific brief — revise that part, say what you changed and why. Only after you've confirmed the relative uniqueness of your design plan should you start to write the code, following the revised plan.

When writing the code, be careful of structuring your CSS selector specificities. It's easy to generate CSS classes that cancel each other out (especially with a type-based selector like .section and an element-based selector like .cta). This can happen often with padding/margin between sections.

## Restraint and self-critique

Spend your boldness in one place. Let one element be the memorable thing, keep everything around it quiet and disciplined, and cut any decoration that does not serve the brief. The same goes for emphasis inside the UI: only one thing per view gets the standout treatment (see Von Restorff in Part 2). Build to a quality floor without announcing it: responsive down to mobile, visible keyboard focus, touch targets of at least 44×44pt, reduced motion respected, visually accessible, harmonious color palettes. Critique your own work as you build, taking screenshots to review if your environment supports it. Consider Chanel's advice: before leaving the house, take a look in the mirror and remove one accessory.

## Writing in design

Words appear in a design for one reason: to make it easier to understand and use. They are design content, not decoration. Before writing anything, ask what the design needs to say, and how it can best be said to help the person navigate the experience.

Write from the end user's perspective. Name things by what users will understand in simple language, not by how the system is built. A user manages notifications, not webhook config. Describe what something is or does in plain terms rather than selling it. Being specific and legible to new users is always better than being clever.

Use active voice as default. A CTA says exactly what happens when it is used: "Save changes," not "Submit." Destructive buttons name their object ("Delete 3 files", "Delete pixel-garden"), never "OK". An action keeps the same name through the whole flow, so the button that says "Publish" produces a toast that says "Published."

Treat failure and emptiness as moments for direction, not mood. Explain what went wrong and how to fix it, in the interface's voice rather than a person's. Errors don't apologize, and they are never vague about what happened. An empty screen is an invitation to act.

Keep the tone conversational: plain verbs, sentence case, no filler, with tone matched to the brand and the audience. Let each written element do exactly one job.

---

# Part 2: Interaction and motion

Every rule in the reference files has a number or a test you can apply directly. Read only the file(s) that match what you're building:

| Building or reviewing… | Read |
|---|---|
| Any animation, transition, hover/press state, screen change, list that reorders, number that changes, button that loads | `references/motion.md` |
| Drag and drop, swipe, bottom sheets, carousels, scrolling, long lists, submenus, hit targets | `references/gestures-and-scrolling.md` |
| Loading, waiting, progress, spinners, skeletons, layout shift, tooltips, toasts, modals, success moments | `references/feedback-and-overlays.md` |
| Forms, inputs, validation, phone/card/address fields, delete flows, undo, confirmation dialogs | `references/forms-and-errors.md` |
| Navigation, settings, pricing, onboarding, grouping and spacing, menus with many options | `references/layout-and-choices.md` |
| Android or iOS native, desktop apps, keyboard-heavy tools, dashboards, tables, charts | `references/platforms.md` |

**How firm the numbers are.** A number with a named source (Radix, Vaul, Sonner, Primer, Apple, Material, WCAG, Nielsen Norman, a cited study) is a documented default or finding. The others are well-tested rules of thumb: good starting points, not laws. When the product has a reason to differ, differ, and say why in one line.

The five rules that apply almost everywhere, so you don't need a file for them:

- **Respond within 100ms, finish within 400ms.** Every click or tap gets visible feedback in under 100ms. Anything that takes longer than about 400ms needs an optimistic update, a skeleton or progress (Doherty threshold).
- **Durations:** hover and press 100–150ms, most transitions 150–300ms, large panels up to about 400ms. Over 500ms feels slow unless it's a one-time moment.
- **Easings:** enter with ease-out `cubic-bezier(0.16, 1, 0.3, 1)`, exit with ease-in `cubic-bezier(0.7, 0, 0.84, 0)`, move on screen with ease-in-out `cubic-bezier(0.65, 0, 0.35, 1)`. Linear only for spinners, progress bars and marquees. Close at half to a third of the open duration.
- **Animate only `transform` and `opacity`.** Changing `top`, `height` or `margin` shifts the layout and drops frames.
- **`prefers-reduced-motion`:** swap movement for a short crossfade or nothing. Drop shimmer, parallax, bounce and shake. Keep state changes visible.

## How to report

When you build, apply the rules quietly and mention the important choices in one line each ("Menu scales from its button, 200ms in / 100ms out").

When you review, list each problem as: **what's wrong → where → which principle → the fix**, worst first. Visual direction problems (templated look, weak type, unclear hierarchy) count as much as interaction bugs. If something is already good, say so in one line and move on.

## Quick checks before you ship

**Look**
- Would this design be mistaken for a template? Is the boldness spent in one place?
- Is there at most one highlighted thing per view, and does the copy name actions plainly?

**Motion**
- Does every animation have a reason (feedback, orientation or emphasis)? Is the frequently used stuff nearly instant?
- Does every popover, menu and modal grow from its trigger, and does closing run faster than opening?
- Can a user interrupt or reverse anything that moves? Does every list reorder by sliding instead of jumping?

**Response**
- Does every click get feedback within 100ms? Do fast loads skip the spinner, and do slow ones show real progress or name the work?
- Does anything jump after the page first loads?

**Input and mistakes**
- Can people undo instead of confirming? Does anything irreversible need its name typed first?
- Are errors shown when people leave a field, never while typing? Is input accepted however it's typed?
- Does every drag stay 1:1 under the pointer and have a tap or keyboard alternative?

**Floor**
- Responsive down to mobile, visible keyboard focus, 44pt targets, and it still works with `prefers-reduced-motion` on?
