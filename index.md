# pirateplyr <img class="pirateplyr-logo" src="reference/figures/logo.webp" alt="pirateplyr logo" style="width:160px;float:right;" align="right" />

[![r-cmd-check](https://github.com/royfrancis/pirateplyr/actions/workflows/build.yml/badge.svg)](https://github.com/royfrancis/pirateplyr/actions/workflows/build.yml) [![pkgdown](https://github.com/royfrancis/pirateplyr/actions/workflows/docs.yml/badge.svg)](https://github.com/royfrancis/pirateplyr/actions/workflows/docs.yml) [![codecov](https://codecov.io/gh/royfrancis/pirateplyr/branch/main/graph/badge.svg?token=4DOQ8HNQFK)](https://app.codecov.io/gh/royfrancis/pirateplyr/)

> **Avast: `dplyr` now flies the black flag.** Wrangle data with familiar tidyverse seamanship and commands fit for a pirate crew.

`pirateplyr` gives `dplyr` verbs letters of marque and sends them raiding, without laying a finger on how your data behaves. Seize rows with `plunder()`, loot columns with `ransack()`, muster groups with `crew()`, and boil the ship's log down with `gist()`. The old `dplyr` hands remain aboard, so mix Admiralty orders with pirate cant as boldly as you please.

## Sign the articles

Haul the development version out of GitHub and into your hold:

```r
pak::pak("royfrancis/pirateplyr")
```

Call the crew on deck and start piping. `pirateplyr` brings `dplyr` aboard with it, so helpers such as `n()`, `desc()`, `across()`, and `%>%` are ready for duty.

```r
library(pirateplyr)

mtcars |>
  plunder(mpg > 20) |>
  crew(cyl) |>
  gist(
    ships = n(),
    avg_horsepower = mean(hp)
  ) |>
  muster(desc(avg_horsepower))
```

## Learn the ropes

Every pirate verb answers to a `dplyr` counterpart and passes supported arguments through untouched, including `.by`, `.keep`, `.keep_all`, `by`, and `suffix`.

| Captain's order | dplyr | pirateplyr |
|:--|:--|:--|
| Seize matching rows | `filter()` | [`plunder()`](reference/plunder.html) |
| Loot choice columns | `select()` | [`ransack()`](reference/ransack.html) |
| Bewitch new columns | `mutate()` | [`bewitch()`](reference/bewitch.html) |
| Muster rows into line | `arrange()` | [`muster()`](reference/muster.html) |
| Divide the hands into crews | `group_by()` | [`crew()`](reference/crew.html) |
| Distill the captain's log | `summarise()` | [`gist()`](reference/gist.html) |
| Count every soul aboard | `count()` | [`roster()`](reference/roster.html) |
| Bring the port manifest alongside | `left_join()` | [`port()`](reference/port.html) |

More hands await below decks:

- **Cut and deal the rows:** `behead()`, `stern()`, `captain()`, `swabbie()`, `pressgang()`, `cleave()`, and `cull()`
- **Christen and restow the cargo:** `christen()`, `christen_with()`, `restow()`, `yoink()`, and `spyglass()`
- **Muster crews and tally the hands:** `mutiny()`, `overhaul()`, `rowboat()`, `rollcall()`, `add_roster()`, and `add_rollcall()`
- **Lash tables and bring fleets alongside:** `lash()`, `braid()`, `starboard()`, `aboard()`, `armada()`, `maroon()`, `allies()`, and `broadside()`

[Unroll the complete chart](reference/index.html) for signatures, examples, and the `dplyr` order behind every pirate command.

## Fly both colors

Pirate calls and plain `dplyr` orders can serve in the same pipeline. Grouping, tidy selection, joins, and return values still obey the old `dplyr` code.

```r
mtcars |>
  plunder(cyl == 4) |>
  mutate(power_to_weight = hp / wt) |>
  ransack(mpg, hp, power_to_weight) |>
  filter(power_to_weight > 25) |>
  muster(desc(power_to_weight))
```

## Plot a course

- [Raid the captain's cheat sheet](articles/cheatsheet.html) for examples covering rows, columns, crews, tallies, lashing, and joins.
- [Consult the full chart](reference/index.html) when you know which maneuver the job demands.
- [Read the captain's log](news/index.html) for new verbs and changes in the wind.
- [Make for the GitHub repository](https://github.com/royfrancis/pirateplyr) to report trouble or join the crew.

## A note from the quarterdeck

`pirateplyr` talks like a buccaneer, but `dplyr` remains at the helm. A test suite makes every alias prove itself against its counterpart. Bring it to lessons, demonstrations, side quests, and any analysis that has spent too long becalmed in respectable waters.

The whole vessel sails under the [MIT License](LICENSE.html).


