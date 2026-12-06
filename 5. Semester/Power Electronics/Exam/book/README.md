# Book search: Rashid, Power Electronics, 4th ed.

Offline full-text search of the course book. One file, no network.

## Open

Double-click `book-search.html` (or the sidebar link **📖 Book search (Rashid)** in `../formulas/power-formulas.html`).

- Words are ANDed, `"quoted phrase"` must match exactly. Case, hyphens and ligatures (ﬁ) are ignored, so `single-phase` = `singlephase`.
- `Example 3.2`, `Figure 5.3`, `Table 3.1` rank the page that holds it first. `p 108` jumps to printed page 108, `pdf 109` to PDF page 109.
- Keys: `/` search box, Enter = first hit, ↑/↓ = next/previous hit, Ctrl+Enter = open the PDF, `[` / `]` = previous/next page in the reader.
- Filters: chapter, pages with an Example, Problems pages, pages with a Figure/Table caption. Tabs: Contents, Examples, Figures & tables, Problem sets (the search box filters those lists).
- **Open PDF at this page** opens the book PDF (relative link to `Obsidian/Courses/62755 Power Electronics/Literature/…pdf#page=N`) in the browser's PDF viewer. Printed page = PDF page − 1.

## Rebuild

```
python3 extract_book.py            # ~6 s, needs poppler (pdftotext)
```

Writes `book-search.html` (from `book-search.src.html`), plus local-only (gitignored) files for grep/Claude:

- `book_pages.json` – per PDF page: printed page, chapter, section, examples, figures, text
- `book_index.json` – TOC with pages, 144 examples, problem blocks, ~680 figure/table captions
- `text/ch01.txt … ch17.txt, appA–F, answers, index, front` – plain text with `=== p. N (pdf M) | section ===` markers

## Test (headless, offline)

```
unshare -rn sh -c 'ip link set lo up; node test_book.mjs /tmp/shots'
```

Fresh Chromium profile, no network. Checks searches (softness factor, "transformer utilization factor", Example 3.2, harmonic factor, …), the keyboard, filters, and opens the PDF link at page 110 (screenshots in the given folder).

## Limits

- Text comes from the PDF text layer: equations are flattened (subscripts on their own line), figure contents are not searchable, only their captions.
- Section labels come from the TOC + headings on the page; a page that starts a new section halfway is labelled with the section at its top.
- The PDF link is relative, so it works as long as the repo is at `~/DTU` layout (both PCs) and the PDF has arrived over Syncthing.
