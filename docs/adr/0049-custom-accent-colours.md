# 49. Accept a hex value as accent colour

- Status: Accepted
- Date: 2027-01-01

## Context

`style.color` offered eight named colours (ADR 0007). Users want their own
accent colour, for example to match a personal or company brand.

Two things need care. In YAML an unquoted `#` after a space starts a
comment, so `color: #1a6b8f` has no value. And the `spotlight` and `cover`
themes print white text on the accent colour, `studio` white initials, which
a light accent would make unreadable.

## Options

Where the value goes:

1. **Reuse `style.color`**: a name or a hex value. One key, no conflicts.
2. **A separate key** such as `style.accent`, which needs a rule for when
   both are given.

Which notations are accepted:

1. **Only `"#rrggbb"`**: one notation, the one colour pickers produce.
2. **Also `"#rgb"` and bare `1a6b8f`**: shorter, but YAML reads a bare value
   of digits only, such as `112233`, as a number.

What happens with light colours:

1. **Accept any colour and adapt the text on it.**
2. **Reject colours with too little contrast**, which takes the choice away.
3. **Leave readability to the user.**

## Decision

Option 1 in each case.

- `style.color` is one of the names or `#` and six hex digits in either
  case. Hex values are normalised to lower case. They reach the themes as
  data in `cv.json`, checked before (ADR 0003).
- Anything else is an error that names the colours and shows a quoted hex
  value.
- On a custom colour, themes print text in white where that reaches a
  contrast of 4.5:1 (WCAG 2 AA) and in black otherwise; one of the two always
  reaches it. Named colours keep white text, so existing CVs look the same.
- The visual editor's colour select ends with "Custom…", which shows a
  colour picker and a hex field. The select's option carries the hex value,
  so the form still has one `style.color` field. An incomplete hex value is
  not sent; leaving the field restores the last complete one.

## Consequences

- A new allowed value in schema version 1: a minor release (ADR 0033).
  Older servers reject CVs that use it.
- An unquoted hex value is a comment to YAML, so the CV silently gets the
  default colour. It cannot be reported, because a key without a value has
  always been valid. The schema reference and the README point out the
  quotes; the visual editor writes them.
- Accent-coloured text and lines on white paper are not adapted. Choosing a
  colour dark enough for them is up to the user.
