# DESIGN.md

Writing and page design rules. Apply them to every page, post, layout, and data file you edit.

## Readers

| Reader                | Reads                            | Needs                                                              |
|-----------------------|----------------------------------|--------------------------------------------------------------------|
| Site operator         | SiteRM guides, SiteRM releases   | Install, configure, upgrade, and troubleshoot SiteRM at their site |
| Orchestrator operator | SENSE-O guides, SENSE-O releases | Deploy and run SENSE-O, Keycloak, and the portal                   |
| Portal user           | SENSE-O guides, SENSE-O releases | Request and manage services in the SENSE Portal                    |
| Workflow developer    | Services, client articles        | Request services from code                                         |
| Network engineer      | Device pages, architecture       | Know what SiteRM does on their platform                            |
| Research community    | Home, articles, presentations    | Understand what SENSE does and where it runs                       |

Most readers arrive from search at a single page, partway through a task. Every page must make sense on its own.

## Casing

| Text                                                                                               | Case     | Examples                                                      |
|----------------------------------------------------------------------------------------------------|----------|---------------------------------------------------------------|
| Page and post `title:`, including presentation titles                                              | Title    | SENSE Overview, Export and Restore SENSE-O Configuration      |
| Navigation: header, footer, sidebar sections and items                                             | Title    | Releases, Useful Links, Installation Guides                   |
| Buttons and standalone action links (`.button`, `.text-link`, `cta_label`)                         | Title    | View All Releases, Read Release Notes, Download PDF           |
| Headings inside a page, including layout and home page sections and feature cards                  | Sentence | Before upgrading, Choose an import mode                       |
| Body copy, inline links, table headers, captions, alt text, `description`, `summary`, `highlights` | Sentence | See the service request examples.                             |
| Form labels, placeholders, status pills, `aria-label` text                                         | Sentence | Filter documentation, Current stable release                  |

In both cases, capitalize the first word after a colon (Step 2: What is the share of this host?). A dash continues the
phrase (Trust store — which CAs are accepted), except after a step or option label (Step 1 — Prepare the host). A
colon inside parentheses does not start a new phrase: (example: VLAN 3607).

Title case: capitalize the first word, the last word, and every major word. Lowercase `a`, `an`, `the`, `and`, `but`,
`or`, `nor`, `for`, `so`, `yet`, `as`, `vs.`, and prepositions of four or fewer letters (`at`, `by`, `from`, `in`,
`into`, `of`, `on`, `over`, `per`, `to`, `via`, `with`) elsewhere. Capitalize the particle of a phrasal verb (Set Up,
Log In) and each major part of a hyphenated compound (End-to-End, Point-to-Point).

Never change these in either case:

- Product and project names: SENSE, SENSE-O, SENSE-P, SENSE Orchestrator, SENSE Portal, SiteRM, RTMon, Rucio, FTS,
  ESnet, AutoGOLE.
- SiteRM components: Frontend, Agent, Debugger, and their image names SiteRM-FE, SiteRM-Agent, SiteRM-Debugger.
- SENSE concepts and services used as names: Resource Manager, Service Profile, Priority Network Service, Rucio
  Priority Data Transfer Service.
- Vendor spelling: SONiC, Junos, FRRouting, iPerf, Kubernetes, Keycloak.
- Identifiers (`guaranteedCapped`, `siterm-qos`), text in backticks, and UI labels keep the casing the product shows.
  Put identifiers in backticks.

Write labels in their final casing in Markdown, YAML, and HTML. Do not use CSS `text-transform`.

## Labels

- A link to a page uses that page's title. In a sidebar section, drop words the section heading already supplies
  (Frontend under Installation Guides). Top-level header items may use one word (Releases, Blog).
- The same destination has the same label in the header, footer, sidebar, and cards. `/docs/` is SENSE Overview.
- Use short labels for ecosystem-wide topics such as Architecture and Releases. Keep product names on product-specific pages and links.
- Start button and action-link labels with a verb (Read, View, Download, Install, Compare). Say what the reader gets:
  Read Release Notes, not Learn More.

## Words

- Name products exactly. On first mention in a page, expand SENSE-O and SENSE-P: SENSE Orchestrator (SENSE-O),
  SENSE Portal (SENSE-P).
- Bold UI labels exactly as the product shows them: select **Download Backup**.
- Format commands, file paths, configuration keys, environment variables, roles, literal values, and
  identifiers as code.
- Write instructions in the second person, in the present tense, in the active voice.
- After an important action, state what the reader should see.
- Label illustrative values (hostnames, addresses, VLANs, UUIDs) as examples, and say which ones to replace.
- In guides and release posts, leave out marketing language and words such as simply, just, and easily.

## Page patterns

**Operator guide.** Title it with the task as an imperative (Deploy SENSE-O on Kubernetes). The first paragraph says
what the task does, when it applies, and from which version. List prerequisites (access, roles, versions, tools) before
the steps. Use one action per numbered step. End with a check the operator can run or observe.
Example: `_pages/sense-o/operations/system-backup-and-restore.md`.

**Reference page** (devices, configuration keys, error codes). Title it with a noun phrase. Start with one paragraph on
scope, then tables for keys, capabilities, or codes. Keep procedures in guides and link to them.

**Release post.** Title it `<Product> <version>`. Required upgrade actions and compatibility changes go first. Describe
features and fixes by what operators and portal users will see or do, not by internal change. Templates:
`templates/sense-o-release.md`, `_posts/2026-11-02-siterm-1.6.5.md`.

**Article.** Open with a concrete problem or observation, and put the excerpt marker `<!--more-->` after it. Explain how
the system behaves, using examples that make the behavior recognizable. The author's voice may vary; the casing and
formatting rules still apply. Example: `_posts/2026-11-30-siterm-monitors-sense-o.md`.

## Page structure

- The `title:` renders as the page's only `h1`. Start body headings at `##` and do not skip levels.
- Use numbered lists for sequences, bulleted lists for unordered sets, and tables to compare items across two or more
  attributes.
- Put a callout before an action with a consequence the reader must see first, such as data loss, downtime, or a
  credential in a file. Write it as a blockquote that opens with the consequence in bold:
  `> **Archive files can contain credentials.** Store them securely.`
- Mark example topologies and illustrative values with `.example-note`.
- Give every fenced code block a language. Keep shell output in a separate block from the commands that produce it.
- Change a heading's case freely; change its words only after checking for links to its anchor.

## Visual design

- Use the tokens in `assets/css/tokens.css` for color, type, spacing, radius, and motion. Do not hard-code values.
- Reuse the existing components (`.button`, `.text-link`, `.callout`, `.example-note`, cards, `.service-diagram`)
  before adding CSS.
- Use `.button-primary` for one main action per view at most. Other buttons use `.button`. Secondary actions use
  `.text-link`.
- Every image needs alt text that describes what it shows. Covers come from `scripts/generate-blog-covers.rb`; rerun it
  after changing a post title, and update `cover_alt` to match.
