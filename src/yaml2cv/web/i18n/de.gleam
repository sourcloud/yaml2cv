//// German UI texts (ADR 0025).

import gleam/int
import gleam/string
import yaml2cv/cv/decode.{
  ExpectedColor, ExpectedInteger, ExpectedLanguageCode, ExpectedList,
  ExpectedMapping, ExpectedOneDocument, ExpectedOneOf, ExpectedText,
  InvalidPhoto, MustNotBeEmpty, Required, UnknownKey, UnsupportedVersion,
}
import yaml2cv/cv/photo
import yaml2cv/web/i18n/texts.{
  EditorTexts, LicensesTexts, SchemaTexts, Texts, UiTexts, VisualTexts,
}

/// Every German UI text.
pub fn texts() -> texts.Texts {
  Texts(
    ui: UiTexts(
      theme_label: "Farbschema",
      theme_system: "System",
      theme_light: "Hell",
      theme_dark: "Dunkel",
      language_label: "Sprache",
      close: "Schließen",
      required_marker: " (Pflichtfeld)",
      whole_document: "Dokument",
      show_in_editor: "Im Editor zeigen",
      page: fn(number) { "Seite " <> int.to_string(number) },
      choose_photo: "Auswählen…",
      change_photo: "Ändern…",
      remove_photo: "Entfernen",
      photo_failed: "Das Foto konnte nicht gelesen werden. Bitte ein JPEG- oder PNG-Bild wählen.",
      source_code: "Quellcode auf GitHub",
      modified_build: "verändert",
      revision_unknown: "Revision unbekannt",
    ),
    editor: EditorTexts(
      cv_panel: "Lebenslauf",
      edit_mode: "Bearbeitungsmodus",
      mode_yaml: "YAML",
      mode_visual: "Visuell",
      schema_button: "Schema",
      file_menu: "Datei",
      copy_yaml: "Kopieren",
      copied: "Kopiert",
      copy_failed: "Kopieren fehlgeschlagen",
      download_yaml: ".yaml herunterladen",
      import_yaml: ".yaml importieren…",
      import_failed: fn(kib) {
        "Die Datei konnte nicht importiert werden. Bitte eine YAML-Datei mit höchstens "
        <> int.to_string(kib)
        <> " KiB wählen."
      },
      source_label: "Lebenslauf als YAML",
      preview_panel: "Vorschau",
      rendering: "Wird gesetzt…",
      download_pdf: "PDF herunterladen",
      valid: "Gültiger Lebenslauf",
      problems: fn(count) {
        case count {
          1 -> "1 Problem"
          _ -> int.to_string(count) <> " Probleme"
        }
      },
      visual_needs_fixes: "Für den visuellen Modus zuerst diese Probleme beheben",
      syntax_hint: "Das Einlesen endet beim ersten Syntaxfehler. Nach seiner Behebung werden weitere Probleme angezeigt.",
      location: fn(line, column) {
        "Zeile " <> int.to_string(line) <> ", Spalte " <> int.to_string(column)
      },
      schema_problem: schema_problem,
      too_complex: "das Dokument ist zu tief verschachtelt",
      too_large: fn(max_nodes) {
        "das Dokument hat mehr als " <> int.to_string(max_nodes) <> " Knoten"
      },
      preview_unavailable: "Vorschau nicht verfügbar",
      download_failed: "Download fehlgeschlagen",
      busy: "Der Server ist gerade ausgelastet. Bitte gleich noch einmal versuchen.",
      timed_out: "Das Setzen hat zu lange gedauert.",
      renderer_unavailable: "Der Renderer ist derzeit nicht verfügbar.",
      render_failed: "Der Lebenslauf konnte nicht gesetzt werden.",
      cannot_create_pdf: "PDF kann nicht erstellt werden",
      back_to_editor: "Zurück zum Editor",
    ),
    visual: VisualTexts(
      rewrite_title: "Bearbeiten hier überschreiben das YAML",
      rewrite_body: "Die erste Änderung in diesem Modus generiert das YAML in einheitlicher Form neu; Kommentare und eigene Formatierungen gehen verloren.",
      style: "Stil",
      theme: "Design",
      colour: "Akzentfarbe",
      custom_colour: "Eigene…",
      pick_colour: "Eigene Farbe auswählen",
      hex_colour: "Eigene Farbe als Hex-Wert",
      paper: "Papierformat",
      photo_shape: "Fotozuschnitt",
      language: "Sprache",
      language_info: "Die Sprache des Lebenslaufs als Code aus zwei Buchstaben, etwa en oder de; en, wenn leer. Sie legt die Sprache des PDFs für Bewerbermanagement-Software, Silbentrennung und Anführungszeichen fest.",
      about: fn(label) { "Erläuterung zu „" <> label <> "“" },
      option: fn(name) {
        case name {
          "classic" -> "Classic"
          "minimal" -> "Minimal"
          "studio" -> "Studio"
          "spotlight" -> "Spotlight"
          "cover" -> "Cover"
          "black" -> "Schwarz"
          "blue" -> "Blau"
          "burgundy" -> "Bordeaux"
          "green" -> "Grün"
          "grey" -> "Grau"
          "orange" -> "Orange"
          "purple" -> "Lila"
          "red" -> "Rot"
          "a4" -> "A4"
          "letter" -> "US Letter"
          "rectangle" -> "Rechteck"
          "rounded" -> "Abgerundet"
          "circle" -> "Kreis"
          _ -> name
        }
      },
      person: "Person",
      name: "Name",
      title: "Tätigkeit",
      address: "Adresse",
      photo: "Foto",
      contact: "Kontakt",
      email: "E-Mail",
      phone: "Telefon",
      website: "Website",
      links: "Links",
      link: "Link",
      add_link: "Link hinzufügen",
      label: "Label",
      url: "URL",
      sections: "Abschnitte",
      section: "Abschnitt",
      kind: fn(kind) {
        case kind {
          "skills" -> "Fähigkeiten"
          "text" -> "Text"
          _ -> "Datierte Einträge"
        }
      },
      section_title: fn(kind) { "Abschnitt „" <> kind <> "“" },
      add_section: "Abschnitt hinzufügen",
      heading: "Name des Abschnitts",
      text: "Freitext",
      entries: "Datierte Einträge",
      entry: "Datierter Eintrag",
      add_entry: "Eintrag hinzufügen",
      timespan: "Zeitraum",
      organisation: "Arbeitgeber, Hochschule, o.ä.",
      location: "Tätigkeitsstätte",
      bullets: "Stichpunkte",
      bullet: "Stichpunkt",
      add_bullet: "Stichpunkt hinzufügen",
      skills: "Fähigkeiten",
      skill: "Fähigkeit",
      add_skill: "Fähigkeit hinzufügen",
      level: "Niveau",
      remove: "Entfernen",
      move_up: fn(item) { item <> " nach oben verschieben" },
      move_down: fn(item) { item <> " nach unten verschieben" },
      remove_item: fn(item) { item <> " entfernen" },
    ),
    licenses: LicensesTexts(
      title: "Lizenzen",
      own_license: "yaml2cv ist freie Software unter der Apache License, Version 2.0.",
      read_license: "Lizenz lesen",
      intro: "Es enthält die folgenden Komponenten Dritter; ein Klick auf eine zeigt ihre Lizenztexte.",
      unavailable: "Dieser Build enthält keine Hinweise zu Komponenten Dritter. Sie werden beim Bau des Container-Images erzeugt.",
      see_license_file: "siehe Lizenzdatei",
      source_code: "Quellcode",
    ),
    schema: SchemaTexts(
      title: "Lebenslauf-Schema",
      intro: "Ein Lebenslauf ist ein YAML-Dokument. Keys, die hier nicht aufgeführt werden, werden als Fehler behandelt. Texte können Strings oder Zahlen sein und dürfen nicht leer sein. Fehlermeldungen erscheinen beim Tippen unter dem Editor.",
      key_header: "Key",
      requirement_header: "Pflichtfeld",
      description_header: "Beschreibung",
      required: "benötigt",
      optional: "optional",
      if_kind: fn(kind) { "wenn kind " <> kind <> " ist" },
      one_of: "Ein Wert aus:",
      default: "Default:",
      document_title: "Dokument",
      document_intro: "Die oberste Ebene des Dokuments.",
      schema_version: "Schemaversion. Muss `1` sein.",
      language: "Sprache des Lebenslaufs als Code aus zwei Buchstaben, etwa `en` "
        <> "oder `de`; Standard `en`. Bestimmt die Sprache des PDFs für "
        <> "Auswertungssoftware, Silbentrennung und Anführungszeichen.",
      style_key: "Design; siehe `style`.",
      person_key: "Persönliche Angaben; siehe `person`.",
      contact_key: "Kontaktdaten; siehe `contact`.",
      sections_key: "Die Abschnitte in der Reihenfolge, in der sie erscheinen; siehe `sections[]`. Darf leer sein: `[]`.",
      style_intro: "Wie der Lebenslauf aussieht. Jeder Key hat einen Standardwert.",
      theme: "Layout und Typografie.",
      color: "Akzentfarbe: ein Name oder eine beliebige Farbe als Hex-Wert in Anführungszeichen, etwa `\"#1a6b8f\"`. Ohne Anführungszeichen liest YAML den Hex-Wert als Kommentar.",
      paper: "Papierformat.",
      photo_shape: "Zuschnitt des Bewerbungsfotos.",
      person_intro: "Steht oben im Lebenslauf.",
      person_name: "Vollständiger Name, als Überschrift gezeigt.",
      person_title: "Berufsbezeichnung oder Untertitel.",
      person_address: "Postanschrift.",
      person_photo: "Bewerbungsfoto, neben dem Namen gezeigt: ein JPEG oder PNG mit höchstens 512 KiB und 4000 × 4000 Pixeln als Data-URI, `data:image/jpeg;base64,…`. Die Foto-Schaltfläche des Editors erzeugt sie. Der Dienst speichert das Foto nicht.",
      contact_intro: "Kontaktmöglichkeit. Jeder Key ist optional.",
      email: "E-Mail-Adresse.",
      phone: "Telefonnummer.",
      website: "Website.",
      links: "Weitere Links; siehe `contact.links[]`.",
      link_intro: "Einzelner Link.",
      link_label: "Angezeigter Text, zum Beispiel `GitHub`.",
      link_url: "URL, zu die der Link führt.",
      section_intro: "Jeder Abschnitt hat einen Namen und eine Art; die Art bestimmt, welcher Key den Inhalt enthält.",
      section_name: "Name des Abschnitts.",
      section_kind: "Art des Abschnitts.",
      section_entries: "Liste datierter Einträge; siehe `sections[].entries[]`.",
      section_items: "Liste von Fähigkeiten oder Sprachen; siehe `sections[].items[]`.",
      section_text: "Freier Text.",
      entry_intro: "Ein datierter Eintrag, beispielsweise eine Arbeitstätigkeit oder ein Abschluss.",
      timespan: "Zeitraum als Text, zum Beispiel `2019 – 2023` oder `seit 2020`.",
      entry_title: "Rolle, Abschluss oder Ähnliches.",
      organization: "Arbeitgeber, Universität oder Ähnliches.",
      location: "Ort, an dem die Tätigkeit ausgeführt wurde.",
      bullets: "Liste von Textzeilen, als Aufzählungspunkte angezeigt.",
      skill_intro: "Eine besondere Fähigkeit oder Sprachkenntnis.",
      skill_name: "Name der Fähigkeit oder Sprache.",
      skill_level: "Niveau als Text, zum Beispiel `fließend`.",
    ),
  )
}

fn schema_problem(problem: decode.SchemaProblem) -> String {
  case problem {
    ExpectedMapping -> "muss eine Zuordnung (Mapping) sein"
    ExpectedOneDocument -> "muss genau ein YAML-Dokument sein"
    UnsupportedVersion(found:, supported:) ->
      "Version "
      <> int.to_string(found)
      <> " wird nicht unterstützt, erwartet "
      <> int.to_string(supported)
    ExpectedInteger -> "muss eine ganze Zahl sein"
    Required -> "fehlt (Pflichtfeld)"
    UnknownKey -> "unbekannter Schlüssel"
    MustNotBeEmpty -> "darf nicht leer sein"
    ExpectedText -> "muss Text sein"
    ExpectedList -> "muss eine Liste sein"
    ExpectedOneOf(names:) ->
      "muss einer dieser Werte sein: " <> string.join(names, ", ")
    ExpectedColor(names:) ->
      "muss einer dieser Werte sein: "
      <> string.join(names, ", ")
      <> ", oder ein Hex-Farbwert in Anführungszeichen, etwa \"#1a6b8f\""
    ExpectedLanguageCode ->
      "muss ein Sprachcode aus zwei Buchstaben sein, etwa en oder de"
    InvalidPhoto(photo.NotAPhotoDataUri) ->
      "muss ein JPEG- oder PNG-Bild als data:image/jpeg;base64,… "
      <> "oder data:image/png;base64,… sein"
    InvalidPhoto(photo.InvalidImage) ->
      "ist kein gültiges Bild des angegebenen Typs"
    InvalidPhoto(photo.TooLarge(max_bytes:)) ->
      "darf höchstens " <> int.to_string(max_bytes / 1024) <> " KiB groß sein"
    InvalidPhoto(photo.TooManyPixels(max_side:)) ->
      "darf höchstens "
      <> int.to_string(max_side)
      <> " × "
      <> int.to_string(max_side)
      <> " Pixel groß sein"
  }
}
