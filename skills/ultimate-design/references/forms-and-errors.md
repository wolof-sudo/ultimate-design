# Forms, input and mistakes

Rules for anything people type into, and for what happens when they get it wrong.

Contents: accepting input (Postel's law, Tesler's law, chunking) · validation (inline validation) · mistakes (undo over confirm, poka-yoke for the irreversible)

## Accepting input

**Postel's law.** Be liberal in what you accept and strict in what you send. Accept phone numbers typed as "613.555 0199", "(613) 555-0199" or "+1 613 555 0199", strip everything but the digits, then show it back in one clean format. Accept dates like "tom 5pm" or "next fri". Reject input only when the meaning is wrong, never because of spaces, dashes, dots or case. Store one normalized format.

**Tesler's law.** Every task has some complexity that can't be removed. The only question is whether the app carries it or the person does (Larry Tesler). Move it to the app: fill city and state from the ZIP code as soon as the fifth digit is typed, detect the card type from the first digits, default the country from the locale, and accept pasted addresses. Always let people change what was filled in.

**Chunking.** Break long numbers into groups. Card numbers go 4 4 4 4 (Amex is 4 6 5), phone numbers follow the local format, and codes go in groups of 3 or 4. Insert the spaces automatically as people type so nothing typed earlier moves, keep the caret where it should be, accept pasted numbers with or without spaces, and strip the spaces before you validate. Use `font-variant-numeric: tabular-nums` so the digits line up.

Constrain at the source too. Use the right `type` and `inputmode` (`tel`, `email`, `numeric`), the right `autocomplete` tokens, and disable options that can't work instead of warning about them afterwards.

## Validation

**Inline validation.** Tick each rule off as people type instead of waiting for submit. Show the rules up front (8+ characters, a number, a symbol) and mark each one the moment it's met, with a small spring pop (0.6 to 1.15 to 1 over about 260ms). Never show red while someone is still typing in a field for the first time. Check for errors when they leave the field, then check live so the error clears as soon as it's fixed. Show messages in space you already saved so nothing shifts, never clear what they typed, and tie the message to the field with `aria-describedby`. Error text says what went wrong and how to fix it, without apologizing.

## Mistakes

Decide first: **can this be undone?**

**If yes: do it, then offer Undo.** Don't ask "are you sure?" for things that can be undone. Do the action right away and show an Undo in a snackbar, with one action and a 4 to 10 second timeout (Material). Keep the real delete pending until the snackbar is gone, so Undo actually works. People click through confirmations they see all the time, so a confirm dialog on a reversible action only trains them to ignore dialogs.

**If no: poka-yoke.** Make big mistakes hard to make. For anything that can't be undone, like deleting a repo or an account or sending money, use a confirm dialog that names the action on the button ("Delete pixel-garden", not "OK"). For the most destructive cases, ask people to type the object's name and keep the button disabled until it matches exactly (GitHub does this).
