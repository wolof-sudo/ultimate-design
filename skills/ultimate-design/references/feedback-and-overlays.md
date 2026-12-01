# Feedback, waiting and overlays

Rules for how the interface answers, waits, and layers things on top of the page.

Contents: response time (Doherty threshold) · waiting (which indicator when, spinner delay, skeleton screens, labor illusion, progress) · stability (visual stability) · noticing (change blindness, feedforward, signifiers) · overlays (scrim, hover delay and tooltips, toast stacking) · endings (peak-end rule)

## Response time

**Doherty threshold.** Respond within 400ms or it feels slow, and show some feedback within 100ms. If the real work takes longer, update the UI right away (optimistic updates), show a skeleton, or show progress. Never leave a click with no visible response.

## Waiting

**Which indicator when.** Nielsen's limits: 0.1 seconds feels instant, 1 second keeps people's flow, and 10 seconds is about as long as they'll stay focused. That gives one ladder:

| Expected wait | Show |
|---|---|
| Under ~300ms | Nothing, and the result just appears |
| ~300ms to ~1s | A small inline spinner, or a pressed or busy state on the button |
| ~1s to ~10s, whole page or view | A skeleton of the real layout |
| ~1s to ~10s, one small module | A spinner in that module |
| Over ~10s | A progress bar with percent, amount done, an estimate, and Cancel |

**Spinner delay.** Fast loads shouldn't flash a spinner. Wait about 300ms before showing one (GitHub Primer's `Spinner` with `delay="short"` does exactly this), so anything faster just appears. Once a spinner is showing, keep it up for at least about 300 to 500ms so it doesn't blink on and off (the spin-delay library uses 500ms delay and 200ms minimum by default). Keep the old content in place while the new content loads instead of blanking the screen.

**Skeleton screens.** When a whole page is loading, show its shape instead of a spinner. Draw the skeleton from the same sizes as the real layout so nothing moves when content arrives, then fade content into the exact slots over about 160ms with ease-out. Run one shimmer band across all the shapes at once, linear, left to right. Under reduced motion, drop the shimmer.

**Labor illusion.** Show the work while people wait and the wait feels worth it. In Buell and Norton's study (Harvard, 2011), people rated a service higher when they could see it working, even when it took longer. Name each real step as it happens ("Checking United", "Checking Air Canada"), about one per second, and fill results in as they arrive. Only show work that is really happening, and never add a delay to something that is already fast.

**Visibility of system status.** Past about 10 seconds, show a progress bar with the percent, the amount done and an estimate ("about 5s left"), and let people cancel. Round the estimate and update the text in steps, not every frame. Progress should never move backwards, and progress that speeds up near the end feels shorter (Harrison et al., 2007).

## Stability

**Visual stability.** Don't let things jump while people aim. Save the space for anything that loads late (images, banners, ads, embeds) with a fixed width and height, `aspect-ratio` or `min-height`, and drop the content into that slot when it arrives. Never insert content above something the user is about to tap. Google counts a Cumulative Layout Shift of 0.1 or less as good and over 0.25 as poor.

## Noticing

**Change blindness.** People miss changes that happen away from where they're looking, like a cart count in the corner. Carry the eye there: fly a small copy of the item from the button to the cart (about 400ms, speeding up as it goes, shrinking to about 0.4), then give the target one pop (1 to 1.16 and back over about 200ms). One pop is enough. If you can't move the eye, put the feedback right where they tapped. Announce the change with an `aria-live` region for screen readers.

**Feedforward.** Show the result before people commit. Word's Live Preview restyles the selected text as you hover over each font, and only applies it on click. Drop zones should highlight while something is dragged over them, sliders should show the value live, and buttons should say what will happen ("Delete 3 files", not "OK"). Undo the preview the moment the pointer leaves.

**Signifiers.** Give a small hint so people know what's possible (Don Norman). Drag handles on sheets, chevrons on rows that open, a cut-off last card on a row that scrolls. When a tap misses a gesture, answer it with a hint instead of nothing. From iOS 5.1 to iOS 7, tapping the lock screen camera made the screen jump up and bounce, showing that it slides up. Hints should be small and short (about 300 to 500ms) and never block the screen.

## Overlays

**Scrim.** Dim everything behind a modal so there's only one place to look. Material uses black at 32% opacity. Dark interfaces need more, around 60 to 75%, because a dark page barely changes at 32%. Fade the scrim in with the dialog (about 200ms) and out faster. Clicking the scrim can close a dialog that doesn't hold unsaved work. Lock page scroll behind it. Don't put a scrim behind menus, popovers or toasts, since they don't block the page. The modal itself grows from its trigger (see Origin awareness in `motion.md`).

**Hover delay and tooltips.** The first tooltip should wait. After that, the rest should open instantly as people skim. Wait about 500 to 700ms before the first one (Radix defaults to 700ms), then open neighbouring tooltips with no delay as long as the cursor moves between them within about 300ms (Radix's `skipDelayDuration`). Close on leave right away. Never put anything people need only in a tooltip, since touch screens can't hover.

**Toast stacking.** When toasts pile up, stack them behind the newest so they don't cover the page. Follow Sonner's defaults: at most 3 visible, the newest in front, each older one moved up 14px and scaled down 5% per step, with its text hidden. Expand the stack on hover with 14px gaps and pause the timers while it's open. Toasts last about 4 seconds, are 356px wide, and use an `aria-live="polite"` region. Never place them over the main action. A toast's wording matches the button that caused it ("Publish" leads to "Published").

## Endings

**Peak-end rule.** People judge an experience by its best or worst moment and by how it ends. Give the end of a flow a real moment, like a checkmark that draws in, a short success animation, or a clear summary. Also find the most frustrating step and fix it first, because people remember that one too. This is where an exaggerated or celebratory animation belongs. It doesn't belong on everyday actions.
