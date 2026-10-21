# pirateplyr <img class="pirateplyr-logo" src="reference/figures/logo.webp" alt="pirateplyr logo" />

[![r-cmd-check](https://github.com/royfrancis/pirateplyr/actions/workflows/build.yml/badge.svg)](https://github.com/royfrancis/pirateplyr/actions/workflows/build.yml) [![pkgdown](https://github.com/royfrancis/pirateplyr/actions/workflows/docs.yml/badge.svg)](https://github.com/royfrancis/pirateplyr/actions/workflows/docs.yml) [![codecov](https://codecov.io/gh/royfrancis/pirateplyr/branch/main/graph/badge.svg?token=4DOQ8HNQFK)](https://app.codecov.io/gh/royfrancis/pirateplyr/)

> **Avast, mateys: `dplyr` be flyin' the black flag.** Wrangle yer data with trusty tidyverse seamanship and orders fit fer a pirate crew.

`pirateplyr` gives `dplyr` verbs letters o' marque and sends 'em raiding without layin' a finger on how yer data behaves. Seize rows with `plunder()`, loot columns with `ransack()`, muster groups with `crew()`, and boil the ship's log down with `gist()`. The old `dplyr` hands remain aboard, so mix Admiralty orders with pirate cant however ye please.

## Sign the articles

Haul the development version out o' GitHub and into yer hold:

```r
pak::pak("royfrancis/pirateplyr")
```

Call all hands on deck and start pipin'. `pirateplyr` brings `dplyr` aboard with it, so helpers such as `n()`, `desc()`, `across()`, and `%>%` stand ready fer duty.

```r
library(pirateplyr)

mtcars %>%
  plunder(mpg > 20) %>%
  crew(cyl) %>%
  gist(
    ships = n(),
    avg_horsepower = mean(hp)
  ) %>%
  muster(desc(avg_horsepower))
```

## Learn the ropes

Every pirate verb answers to a `dplyr` counterpart and passes supported arguments through untouched, includin' `.by`, `.keep`, `.keep_all`, `by`, and `suffix`.

| Cap'n's order | dplyr | pirateplyr |
|:--|:--|:--|
| Seize the matchin' rows | `filter()` | [`plunder()`](reference/plunder.html) |
| Loot the choicest columns | `select()` | [`ransack()`](reference/ransack.html) |
| Bewitch fresh columns | `mutate()` | [`bewitch()`](reference/bewitch.html) |
| Muster rows into line | `arrange()` | [`muster()`](reference/muster.html) |
| Split the hands into crews | `group_by()` | [`crew()`](reference/crew.html) |
| Distill the cap'n's log | `summarise()` | [`gist()`](reference/gist.html) |
| Count every soul aboard | `count()` | [`roster()`](reference/roster.html) |
| Bring the port manifest alongside | `left_join()` | [`port()`](reference/port.html) |

More hands be waitin' below decks:

- **Hack and deal the rows:** `behead()`, `stern()`, `captain()`, `swabbie()`, `pressgang()`, `cleave()`, and `cull()`
- **Christen and restow the cargo:** `christen()`, `christen_with()`, `restow()`, `yoink()`, and `spyglass()`
- **Muster crews and tally the hands:** `mutiny()`, `overhaul()`, `rowboat()`, `rollcall()`, `add_roster()`, and `add_rollcall()`
- **Lash tables and bring fleets alongside:** `lash()`, `braid()`, `starboard()`, `aboard()`, `armada()`, `maroon()`, `allies()`, and `broadside()`

[Unfurl the whole chart](reference/index.html) fer signatures, examples, and the `dplyr` order behind every pirate command.

## Fly both colors

Pirate calls and plain `dplyr` orders can serve in the same pipe. Crews, tidy selection, joins, and return values still obey the old `dplyr` code.

```r
mtcars %>%
  plunder(cyl == 4) %>%
  mutate(power_to_weight = hp / wt) %>%
  ransack(mpg, hp, power_to_weight) %>%
  filter(power_to_weight > 25) %>%
  muster(desc(power_to_weight))
```

## Plot a course

- [Raid the cap'n's cheat sheet](articles/cheatsheet.html) fer examples coverin' rows, columns, crews, tallies, lashin', and joins.
- [Consult the full chart](reference/index.html) when ye know which maneuver the job demands.
- [Read the cap'n's log](news/index.html) fer new verbs and changes in the wind.
- [Make fer the GitHub repository](https://github.com/royfrancis/pirateplyr) to report trouble or join the crew.

## A note from the quarterdeck

`pirateplyr` talks like a buccaneer, but `dplyr` remains at the helm. A stout test suite makes every alias prove itself against its counterpart. Bring it to lessons, demonstrations, side quests, and any analysis that's spent too long becalmed in respectable waters.

The whole vessel sails beneath the [MIT License](LICENSE.html).


