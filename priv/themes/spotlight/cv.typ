// yaml2cv "spotlight" theme: an accent band across the top of page one with
// the portrait at its left end (ADR 0030).
//
// All CV content comes from cv.json as data; nothing in it is evaluated as
// Typst markup. The only word the theme adds is the "Website" label, which
// reads the same in English and German.

#let cv = json("cv.json")

#let accents = (
  // A single-ink black, so small text stays crisp in print (ADR 0017).
  black: luma(0%),
  blue: rgb(22%, 45%, 70%),
  burgundy: rgb(60%, 0%, 0%),
  green: rgb(35%, 70%, 30%),
  grey: rgb(55%, 55%, 55%),
  orange: rgb(95%, 55%, 15%),
  purple: rgb(50%, 33%, 80%),
  red: rgb(95%, 20%, 20%),
)
#let papers = (a4: "a4", letter: "us-letter")
// Any other value is the user's own colour as "#rrggbb" (ADR 0049).
#let custom-accent = cv.style.color not in accents
#let accent = if custom-accent { rgb(cv.style.color) } else {
  accents.at(cv.style.color)
}
// The colour of text on `fill`, a shade of the accent. On a custom accent it
// is black where white misses a contrast of 4.5:1 (ADR 0049).
#let text-on(fill) = {
  let (r, g, b) = rgb(fill)
    .components(alpha: false)
    .map(c => {
      let c = float(c)
      if c <= 0.04045 { c / 12.92 } else { calc.pow((c + 0.055) / 1.055, 2.4) }
    })
  let luminance = 0.2126 * r + 0.7152 * g + 0.0722 * b
  if custom-accent and 1.05 / (luminance + 0.05) < 4.5 { black } else { white }
}
#let ink = luma(12%)
#let muted = luma(38%)
// The paragraph leading; all vertical gaps are multiples of it (ADR 0017).
#let unit = 0.6em

// Page geometry: the photo keeps the 3.5 : 4.5 ratio the editor crops to
// (ADR 0028) and sets the minimum height of the band.
#let margin = 2cm
#let photo-width = 7cm
#let photo-height = photo-width / 3.5 * 4.5
#let band-pad = 1.2cm

// Metadata describes the candidate for screening software: the title as
// subject, the skills as keywords, then the generator credit set by the
// service, not the CV (ADR 0018, ADR 0036).
#let skill-names = (
  cv
    .sections
    .filter(s => s.kind == "skills")
    .map(s => s.items.map(i => i.name))
    .flatten()
    .dedup()
)
#let generator = sys.inputs.at("generator", default: none)
#set document(
  title: cv.person.name,
  author: cv.person.name,
  description: cv.person.title,
  keywords: skill-names + if generator != none { (generator,) } else { () },
)
#set page(
  paper: papers.at(cv.style.paper),
  margin: (x: margin, top: margin, bottom: margin + 0.5cm),
)
#set text(font: "Inter", size: 9.5pt, fill: ink, lang: cv.language)
#set par(justify: false, leading: unit)
// The name and section titles are headings, so the PDF tags them H1 and H2
// and lists the sections as bookmarks (ADR 0035). Themes style them.
#show heading: it => text(weight: "regular", it.body)
#set list(
  indent: 0pt,
  body-indent: 0.6em,
  spacing: unit,
  marker: text(fill: accent)[•],
)

// Shared pieces ---------------------------------------------------------------

#let label(body) = text(
  size: 7.5pt,
  weight: "semibold",
  // Wider spacing makes text extraction split the words (ADR 0035).
  tracking: 0.05em,
  fill: accent,
  upper(body),
)

#let initials = {
  let words = cv.person.name.split(" ").filter(w => w.len() > 0)
  let picks = if words.len() > 1 { (words.first(), words.last()) } else {
    words
  }
  picks.map(w => upper(w.clusters().first())).join(default: "")
}

// The photo cropped to fill a box (ADR 0028), or the initials when there is
// no photo.
#let portrait(width, height, radius: 0pt) = box(
  width: width,
  height: height,
  radius: radius,
  clip: true,
  fill: accent.darken(25%),
  if cv.person.photo != none {
    image(cv.person.photo, width: 100%, height: 100%, fit: "cover")
  } else {
    align(center + horizon, text(
      font: "Inter Display",
      weight: "bold",
      size: calc.min(width, height) * 0.38,
      fill: text-on(accent.darken(25%)),
      initials,
    ))
  },
)

// Strips the scheme so web addresses read as they are typed.
#let address(url) = url.replace(regex("^https?://"), "")

// A web address with a small label above it.
#let labelled-link(label, url) = stack(
  spacing: 0.45em,
  text(size: 6.5pt, fill: text-on(accent).transparentize(30%), upper(label)),
  link(url, address(url)),
)

// Two columns: phone, email and postal address, then the web addresses,
// each with its label.
#let direct-items = {
  let c = cv.contact
  let items = ()
  if c.phone != none { items.push(c.phone) }
  if c.email != none { items.push(link("mailto:" + c.email, c.email)) }
  if cv.person.address != none { items.push(cv.person.address) }
  items
}
#let web-items = {
  let c = cv.contact
  let items = ()
  if c.website != none { items.push(labelled-link("Website", c.website)) }
  for l in c.links { items.push(labelled-link(l.label, l.url)) }
  items
}
#let contact-columns = (direct-items, web-items).filter(c => c.len() > 0)

// Header band (page one) --------------------------------------------------------

#let header-text = {
  set text(fill: text-on(accent))
  stack(
    spacing: 1.6em,
    heading(level: 1, text(
      font: "Inter Display",
      size: 34pt,
      weight: "black",
      tracking: -0.01em,
      {
        set par(leading: 0.2em)
        cv.person.name
      },
    )),
    ..if cv.person.title != none {
      (text(size: 12pt, weight: "medium", cv.person.title),)
    },
    ..if contact-columns.len() > 0 {
      (
        {
          set text(size: 8pt)
          grid(
            columns: (1fr, 1fr),
            column-gutter: 1em,
            align: top,
            ..contact-columns.map(items => stack(spacing: 1em, ..items)),
          )
        },
      )
    },
  )
}

#context {
  let page-width = page.width
  let text-width = page-width - photo-width - 2 * band-pad
  // The band grows when the name or the contact details need more room than
  // the photo is tall.
  let text-height = measure(header-text, width: text-width).height
  let band-height = calc.max(photo-height, text-height + 2 * band-pad)
  let shape = cv.style.photo_shape
  place(top + left, dx: -margin, dy: -margin, block(
    width: page-width,
    height: band-height,
    fill: accent,
    grid(
      columns: (photo-width, 1fr),
      if shape == "rectangle" {
        // Bleeds into the top-left corner of the page.
        portrait(photo-width, band-height)
      } else {
        let size = photo-width - 2 * band-pad
        block(height: band-height, align(center + horizon, portrait(
          size,
          if shape == "circle" { size } else { size / 3.5 * 4.5 },
          radius: if shape == "circle" { size / 2 } else { 0.4cm },
        )))
      },
      block(
        height: band-height,
        inset: band-pad,
        align(bottom, header-text),
      ),
    ),
  ))
  v(band-height - margin + 3 * unit)
}

// Sections --------------------------------------------------------------------

#let section-heading(name) = block(
  above: 3 * unit,
  below: 1.8 * unit,
  sticky: true,
  grid(
    columns: (auto, 1fr),
    column-gutter: 0.8em,
    align: horizon,
    heading(level: 2, label(name)),
    line(length: 100%, stroke: 0.5pt + accent.lighten(50%)),
  ),
)

// Entries: the timespan in a small line above the title, in the same
// column, so text extraction keeps it with its entry (ADR 0037).
#let entry(e) = block(below: 2.5 * unit, breakable: false, stack(
  spacing: unit,
  text(size: 8.5pt, weight: "medium", fill: accent, e.timespan),
  text(size: 10.5pt, weight: "semibold", e.title),
  ..{
    let details = (e.organization, e.location).filter(x => x != none)
    if details.len() > 0 { (text(fill: muted, details.join("  ·  ")),) }
  },
  ..if e.bullets.len() > 0 { (list(..e.bullets),) },
))

// One skill per line, the level right after its name (ADR 0037).
#let skills(items) = block(below: 2 * unit, stack(
  spacing: unit,
  ..items.map(s => {
    s.name
    if s.level != none { text(fill: muted, " – " + s.level) }
  }),
))

// Sections in document order, one after another (ADR 0037).
#for section in cv.sections {
  section-heading(section.name)
  if section.kind == "entries" {
    for e in section.entries { entry(e) }
  } else if section.kind == "skills" {
    skills(section.items)
  } else if section.kind == "text" {
    block(below: 2 * unit, par(section.text))
  }
}
