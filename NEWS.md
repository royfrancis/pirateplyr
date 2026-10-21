# pirateplyr 0.0.0.9001

* 21-Oct-2026

## New verbs

* Rows: `stern()` (`slice_tail()`), `captain()` (`slice_max()`), `swabbie()` (`slice_min()`), `pressgang()` (`slice_sample()`), `cleave()` (`slice()`).
* Columns: `restow()` (`relocate()`), `christen_with()` (`rename_with()`), `spyglass()` (`glimpse()`).
* Groups: `overhaul()` (`reframe()`), `rowboat()` (`rowwise()`).
* Counting: `rollcall()` (`tally()`), `add_roster()` (`add_count()`), `add_rollcall()` (`add_tally()`).
* Binding and joins: `lash()` (`bind_rows()`), `braid()` (`bind_cols()`), `broadside()` (`cross_join()`).

## Changes to existing verbs

* `yoink()` gains `name` and `...`, and `var` now defaults to the last column, like `pull()`.
* `mutiny()` gains `...`, so single groups can be dropped with `mutiny(data, var)`.
* `behead()` gains `prop` and passes `...` (e.g. `by`) to `slice_head()`. The `n = 6` default is unchanged and is now documented.

## Other

* dplyr (>= 1.1.0) is now in `Depends`, so attaching pirateplyr also attaches dplyr. Helpers such as `%>%`, `n()`, `desc()` and `across()` work without a separate `library(dplyr)`.
* Reference pages are grouped with `@family` and a `reference:` index in `_pkgdown.yml`; all joins and `ahoy()` now have examples.
* The pkgdown site has a new look: a night-sea palette taken from the logo, gold headings in Pirata One, a rope-trimmed navbar, ship's-log code blocks, and chart-style panels on the function index.
* Added a testthat suite that compares every verb against its dplyr counterpart.
* The licence copyright holder is now "pirateplyr authors".

# pirateplyr 0.0.0.9000

* 19-Nov-2025
* Initial release
