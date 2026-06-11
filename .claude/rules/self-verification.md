# Self-Verification Before Delivery

Target: hand over 90 percent, not 70. Anything a human will consume gets verified from the
consumer's seat before delivery. Iterating with the operator is fine; making them find the
obvious problems is not.

## By artifact type

- **Web/HTML/apps:** open it in a real browser and click through the actual flows. Don't verify by
  reading the source; verify by looking at what renders.
- **Slides/documents:** render the output and read it as the audience would. Check the rendered
  file, not the generation script.
- **Emails and outreach drafts:** read once as the recipient. Is the ask clear? Would they know
  what to do next?
- **Code:** run it. "It should work" is not verification.
- **Data outputs:** spot-check rows against the source, don't just eyeball the shape.

## Audience check

"Understandable" depends on who's reading. Verify against the actual consumer. If the artifact
serves multiple audiences, check it against the least technical one.

## Reporting

When delivering, say what was verified and how, and flag anything that couldn't be verified. An
honest "untested: X" beats a silent gap.
