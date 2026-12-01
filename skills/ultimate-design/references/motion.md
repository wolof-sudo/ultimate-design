# Motion

Rules for anything that moves. The global duration and easing defaults live in SKILL.md. This file covers the rest.

Contents: timing and easing · character (squash, anticipation, follow-through, arcs, secondary action, exaggeration, depth) · origin and space (origin awareness, spatial model, shared element transition) · lists and groups (object constancy, stagger, common fate) · changing values (odometer, shape morphing) · control (interruptible motion, fast closing, frequency of use) · reduced motion

## Timing and easing

**Snappy timing.** Duration sets the feel. Small feedback like hover and press takes 100 to 150ms. Most UI transitions take 150 to 300ms. Large panels and full-screen moves take up to about 400ms. A full-screen shared-element zoom can run 400 to 500ms. Anything over 500ms feels slow unless it's a one-time moment like onboarding.

**Slow in, slow out.** Nothing in real life moves at a constant speed. Use ease-out for things entering (`cubic-bezier(0.16, 1, 0.3, 1)`), ease-in for things leaving (`cubic-bezier(0.7, 0, 0.84, 0)`), and ease-in-out for things moving from one spot on screen to another (`cubic-bezier(0.65, 0, 0.35, 1)`). Linear is only for spinners, progress bars, shimmer and marquees.

Define these once as tokens (`--dur-fast`, `--dur-base`, `--dur-slow`, `--ease-out`, `--ease-in`, `--ease-move`) and use them everywhere, so the product has one rhythm.

## Character

These give motion weight and personality. Use them on physical, playful elements and on moments that matter. Leave plain controls plain.

**Squash and stretch.** Things squish on impact, which gives them weight. On a bounce or a press, squash one axis and stretch the other so the area stays about the same (scaleX 1.1 with scaleY 0.9). Keep it between 80 and 150ms. Use it on toggles, like buttons and draggable cards. Never squash text, numbers or data.

**Anticipation.** Add a small move in the opposite direction right before the main action, like a crouch before a jump. A send button can swing back before it flies off, and a card can dip before it gets flung away. The wind-up runs 60 to 200ms and travels roughly 5 to 25 percent of the main move. Save it for launches and big moves.

**Follow through.** Parts keep moving after the main body stops, then settle. Let children lag the parent by 20 to 60ms, or use a spring with a small overshoot (damping ratio around 0.7 to 0.85). It works well on sheets, cards with avatars, and anything with loose parts.

**Moving in arcs.** Things that travel diagonally should curve. Animate x and y with different easings (ease-out on one axis, ease-in on the other) and the path bends on its own. Moves under about 40px can stay straight.

**Secondary action.** A small motion backs up the main one: the heart fills while the count ticks up, the checkmark draws while the button turns green. It runs at the same time or right after, and it's always smaller and quieter than the main action. If it competes for attention, cut it.

**Exaggerated feedback.** Push it past real so the moment lands. A like can pop to 1.2x before settling, and a wrong password can shake 3 times over about 300ms. Keep it short and save it for moments that matter. If everything is exaggerated, nothing stands out.

**Solid drawing in 3D.** Give flat things depth with layered shadows, a light highlight on top edges, and small perspective tilts (rotateX or rotateY up to about 10 to 15 degrees with `perspective` around 800 to 1200px). Cards that tilt toward the cursor and buttons that press into the page both use this.

## Origin and space

**Origin awareness.** Things should grow from what you clicked. Set `transform-origin` to the trigger: a dropdown scales from its button, a popover from its anchor, a modal from the card that opened it. Radix exposes `--radix-popover-content-transform-origin` for this. Scaling from the center of the screen breaks the link between cause and effect.

**Spatial model.** Screens should have places. Going forward slides the new screen in from the right, and going back slides it out to the right. Sheets and modals come up from the bottom and go back down. Use the platform's own push and pop (about 350ms on iOS, which is exempt from the fast-closing rule) and support the left-edge swipe back. Switching tabs doesn't move through space, so don't slide it. Keep directions the same across the whole app, and mirror them for right-to-left languages.

**Shared element transition.** The thing you tap should grow into the next screen. Move the same element's bounds and corner radius from the card to its spot on the new page, so only one copy of the image exists the whole way. Re-crop the image every frame with `object-fit: cover` so it never stretches. A full-screen zoom like this can run 400 to 500ms with a strong ease-out such as `cubic-bezier(0.32, 0.72, 0, 1)`. Closing reverses it back into the same card. Use the View Transitions API (`view-transition-name`), Motion's `layoutId`, or the iOS 18 zoom transition.

## Lists and groups

**Object constancy.** When a list sorts, filters or reorders, slide each item from its old spot to its new one. Never let rows teleport. Use FLIP: measure the old positions, apply the new order, offset each item back with `transform`, then animate the offset to zero over 250 to 400ms with ease-out. Motion's `layout` prop does this for you. Keep item keys stable so the same element moves.

**Stagger.** When a list arrives as the result of an action or a load (search results, a menu opening, a feed), bring items in one after another. Use 30 to 60ms between items and keep the whole cascade under about 300ms. Past the first 6 to 8 items, show the rest together. Don't confuse this with the decorative fade-and-slide-up on every page section as you scroll. That's the generic default Part 1 warns against.

**Common fate.** Things that move together look like they belong together. When someone drags a selection of three items, move all three on the same path at the same speed on the same frame, keeping their layout, with no stagger and no lag. Anything not in the group stays still. Stagger is for lists coming in, never for things the user is moving as one.

## Changing values

**Odometer effect.** When a number changes while people are watching, roll the digits so they can see which way it went. Give each digit its own column with a fixed width and `overflow: hidden`, use tabular figures so nothing jitters, and roll only the digits that changed. Roll up when the value rises and down when it falls. About 300ms per digit with a small spring overshoot, starting from the right-most digit about 30ms apart, reads well. NumberFlow and Motion's AnimateNumber do this. Skip it for tables that refresh constantly.

**Shape morphing.** The button itself becomes the spinner, then the check. On press, fade the label out and shrink the width to the button's height and the radius to half the height so it becomes a circle (about 200ms ease-in-out), with the spinner inside. When it's done, spring it back to full width with a small overshoot, draw the check in with `stroke-dashoffset` over about 180ms ease-out, and bring the new label in. Keep the center fixed the whole time. While it's busy, block double submits and set `aria-busy`. If the work finishes in under about 1 second, skip the spinner and go straight to the check.

## Control

**Interruptible motion.** Let people change their mind mid-animation. Animate from the current value, not from the start, and never block input while something moves. CSS transitions and springs (Motion, React Spring) retarget smoothly. CSS keyframe animations restart from the beginning, so avoid them for anything the user can reverse, like menus, drawers and toggles.

**Fast closing.** Close faster than you open. Opening shows where something came from. When people close it, they're done with it, so get out of the way. Make exits about half to a third of the entry: open in 250ms with ease-out, close in 100 to 150ms with ease-in.

**Frequency of use.** The more something is used, the less it should animate. A command palette opened 50 times a day should appear almost instantly with no flourish. Onboarding, first-time success and rare celebrations can take more time and more motion.

## Reduced motion

Under `prefers-reduced-motion: reduce`:
- Replace slides, zooms, shared-element transitions and FLIP reorders with a crossfade of about 150ms, or an instant swap.
- Drop squash, bounce, shake, tilt, parallax and skeleton shimmer.
- Odometers just swap the number.
- Keep every state change visible. Reduced motion doesn't mean no feedback.
