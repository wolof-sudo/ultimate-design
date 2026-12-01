# Gestures and scrolling

Rules for anything people drag, swipe, flick, scroll or aim at.

Contents: dragging (direct manipulation, elevation) · flinging and edges (fling, inertial scrolling, rubber banding) · carousels and rows (scroll snap, illusion of completeness) · long lists (sticky headers) · aiming (Fitts's law, menu aim)

## Dragging

**Direct manipulation.** Whatever you drag stays under your finger. While the pointer is down, move the element by exactly the pointer's change in position every frame, 1 to 1, with no easing, spring or lerp in between. Keep the point you grabbed under the pointer instead of snapping the element's center to it. Use pointer events with `setPointerCapture` and move it with `transform`. Springs and momentum only start after release, from the release velocity. Give every drag a single-tap or keyboard alternative (WCAG 2.2, 2.5.7).

**Elevation.** Things you pick up should lift off the page. On grab, scale to about 1.03 to 1.06 (past 1.08 it reads as a zoom), tilt 2 to 4 degrees, and grow the shadow to something deep like `0 24px 40px rgba(0,0,0,.6), 0 8px 14px rgba(0,0,0,.4)`, on a spring that lands in about 150ms. Show a gap or placeholder where it will drop. On release, reverse it and ease into the slot over about 160ms. On dark interfaces a shadow barely shows, so also lighten the lifted surface, the way Material's dark theme does. When several items are dragged together, move them as one (see Common fate in `motion.md`).

## Flinging and edges

**Fling.** A quick flick should close a sheet even if it barely moved. Close on distance or speed, whichever comes first: past about 25% of the sheet's height, or released downward faster than about 0.4px per ms (Vaul's defaults). Otherwise spring it back up. Continue the close animation from the release velocity so it doesn't stall. Keep a visible close button too, since not everyone swipes. Show a drag handle so people know it can be swiped.

**Inertial scrolling.** Flick something and it should keep gliding, then slow to a stop. On release, keep the release velocity (measured over the last 50 to 100ms of pointer movement) and decay it exponentially, fastest at the moment of release, with no ease-in. Apple's scroll views lose velocity at 0.998 per ms (normal) or 0.99 per ms (fast). To find where it will land, Apple's formula is `velocity / 1000 * rate / (1 - rate)`, with velocity in points per second. Motion's inertia defaults are power 0.8 and timeConstant 700. Native scrolling already does this, so only build it for custom surfaces like maps, canvases and carousels.

**Rubber banding.** When someone drags past the edge, stretch instead of stopping dead. Move the content by a shrinking fraction of the drag, for example `offset = (1 - 1 / (drag * 0.55 / size + 1)) * size`, then spring back on release. A hard wall feels broken. Resistance tells people they hit the end.

## Carousels and rows

**Scroll snap.** A flicked carousel should always land on a whole card. Put `scroll-snap-type: x mandatory` on the track and `scroll-snap-align: start` (or `center`) on each card. Add `scroll-snap-stop: always` when each card is a step people shouldn't skip, like photos in a post. Move the counter and the page dots by exactly one per card. For vertical content taller than the screen, use `proximity` instead of `mandatory`, or parts of it can become impossible to reach.

**Illusion of completeness.** If a row ends exactly at the screen edge, people think that's all there is. Size the items so the last one is cut off, with about half of it showing (3.5 cards across instead of 3). Don't add a fade over it, because the cut edge is the cue. The same goes for vertical pages: if a section ends right at the fold, people stop scrolling.

## Long lists

**Sticky headers.** Pin the section title to the top so people always know where they are in a long list. Use `position: sticky; top: 0` on each section header so the next header pushes the current one off, like iOS Contacts. Give stuck headers a solid background so rows don't show through, and keep them short so they don't eat the screen on mobile. Add an index strip on the right when the list is alphabetical and longer than a few screens.

## Aiming

**Fitts's law.** Bigger, closer targets are faster to hit. Make touch targets at least 44 by 44pt (Apple) or 48 by 48dp (Material), even when the visible icon is smaller, by padding the hit area. Put frequent actions near where the pointer or thumb already is. On desktop, screen edges and corners are the easiest targets of all.

**Menu aim.** When the cursor cuts diagonally from a menu row to its submenu, it crosses other rows. Don't swap the submenu while the cursor is moving inside the triangle between its tip and the submenu's near top and bottom corners. If the cursor stops or leaves the triangle, switch after a short delay (Ben Kamens' menu-aim uses 300ms). Floating UI's `safePolygon` handles this for hover menus. On touch there is no hover, so submenus open on tap.
