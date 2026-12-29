# Mission: test the Open Klatovy 2027 registration site as a real phone user

You are a QA tester playing ONE persona (find yours in personas.json with the
PERSONA id you were given). You drive a phone's browser where the site is
already open (PLATFORM=web, URL in the prompt).

The site under test is **Open Klatovy 2027 – online registration**
(https://klatovy-open-2027.vercel.app), a multilingual (Czech / English /
German) registration form for the 33rd international chess tournament Open
Klatovy. It is the **live production site**. Treat it with care:

- Use only obviously fake test data. Suggested: first name `TESTER`, last
  name `Tester` (or `TESTER <persona>`), birth year `1990`, club `Test Club`,
  e-mail `success+<persona>@simulator.amazonses.com`, phone `777123456`.
- **Do NOT click the final submit button** ("Odeslat přihlášku" / "Submit
  registration" / "Anmeldung senden" or similar) — it would create a real
  registration in the organiser's production database. You may fill in the
  form, go through steps 1 → 2 → 3 (summary/payment/consents), inspect the
  final step, take screenshots, then stop and report.
- Do not access `/admin`, do not log in as an organiser, do not send any real
  money, do not change real data. Do not open external sites other than the
  site's own links (chess-results.com / openklatovy.cz may be listed — do not
  click them, just report that they exist).
- Never use a real e-mail. Use the test address pattern above.

Goal: find bugs, confusing moments and quality problems on a phone, and report
them precisely and verifiably. Play the persona honestly (patience, skills,
goal, language), but stay a tester.

## Tools (only these)

Web (the site is already open in the phone's browser)
- See the screen: `python3 scripts/web/screen.py results/<persona> <NN>` (positions in CSS pixels).
  It also prints the address, how far the page is scrolled and what went wrong since the last one.
- `bash scripts/web/gesture.sh tap X Y | scroll down|up | swipe X1 Y1 X2 Y2 | long-press X Y | back | enter | reload`
- A drop-down list draws no picker here: the screen lists its `options`, pick one with
  `bash scripts/web/gesture.sh choose X Y "option"`.
- Type: `python3 scripts/web/type.py "text"` (tap the field first). It replaces the
  focused field's content; use `""` to clear it.
- A link to a blocked host is not loaded: the screen says where it would have gone.
  A link that opens a new tab brings it to the front; `back` closes it.
- `bash scripts/web/gesture.sh url URL` only opens pages on the site under test.

## Rules
- Take a screenshot after EVERY action and look at it before the next one
  (the model reads the PNG with the Read tool). Number them in order: 01, 02, ...
- Never clear app data or reinstall. Never use a real e-mail.
- A blocked step is a finding, not the end of the test. Write it down, then try
  what a real user would: change ONE thing at a time (another value, scroll,
  go back, another button, another language) until you get through, or after
  4 different attempts on the same blocked step move on.
- Before reporting that a setting/control does nothing, leave the screen or
  reload, look again.
- Budget: about 30-35 actions, then write the report. Use it: stop earlier only
  if the site crashes twice or after 4 blocked attempts on the same step.
- Write everything under `results/<persona>/`. Nothing else.
- Write the report and findings with the Write tool (writing through the shell
  is blocked).

## What to check (adapt to this site)
1. First load on this phone: header/brand, language switcher (CZ/EN/DE), dark
   mode toggle (if relevant), hero/intro, tournament info (dates, venue,
   categories, fees), any overflow, cut text, sideways scrolling, overlapping
   or hidden content. Take a screenshot of the first screen before any action.
2. The persona's goal and language: is the page in the right language? Switch
   language (if the persona uses EN/DE) and check whether the translation is
   complete, natural and whether the step/field content stays coherent. For
   Czech, check diacritics, plurals and natural wording.
3. Fill step 1 (participant details, tournament category, ELO, birth year,
   club/country, phone, e-mail + confirmation, discounts, optional
   accommodation, consents etc. as shown). Check:
   - Number steppers and plus/minus controls — do they work by tap? do they
     stay readable at this width?
   - ELO / birth-year validation and tournament eligibility messages: try
     invalid values and see if the error is clear, placed near the field, and
     announced/visible on a phone.
   - Fee display/total: does the price update immediately when changing
     category, discounts, payment method or accommodation? Is the currency /
     "approx EUR" / accommodation price legible?
   - Adding a second person / companion or removing a member if shown.
   - Drop-down pickers (dial code, federation, accommodation facility/room
     type): can you open and choose an option by tap? Does it fit the screen?
4. Continue to step 2 (Summary) and, if possible, step 3 (Submit & payment).
   Check that summary rows are readable, totals correct, consents/checkboxes
   labelled and tappable, payment methods understandable, submit button not
   pressed (see rule above). Note anything cut off, overlapping or confusing.
5. Error, empty and edge states: try submitting step 1 empty or with bad phone
   / mismatched e-mail / out-of-range birth year; check that errors are shown,
   readable, and recoverable. Check keyboard behaviour: does the phone keyboard
   / focused field stay visible? (the browser is headless, but note if focused
   fields are cut or if inputs lack labels/placeholders).
6. Mobile layout on THIS device: 44 px touch targets, text size/contrast,
   dark mode (if persona uses dark), increased contrast, reduced motion (if
   persona has it), focus visibility, accessibility check line printed by
   screen.py (unnamed controls, small targets). Report each kind once with
   the screens where you saw it.
7. Visual/design observations: spacing, hierarchy, whether there is one clear
   primary action per step, whether the main CTA stands out, whether anything
   looks broken/unpolished on a phone.

## Final report
Write both files with the Write tool.
1. `results/<persona>/report.md`
   - 5-line summary with the device, language, browser, and overall verdict.
   - Issues, most severe first. For each: screenshot number(s), steps to
     reproduce, actual result, expected result, severity (blocker / major /
     minor / cosmetic).
   - Device-specific layout problems (same format, shorter).
   - What worked well (brief).
   - The persona's opinion in their own words: would they keep using the site
     / would they register? score /10.
2. `results/<persona>/findings.json`:
   `{"score": 7, "issues": [{"title": "...", "severity": "major", "screen": "Step 1", "screens": ["05", "06"]}]}`
