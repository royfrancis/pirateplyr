# pirateplyr 🏴‍☠️ <a href='https://github.com/royfrancis/pirateplyr'><img src='man/figures/logo.webp' align="right" height="180px" /></a>

[![r-cmd-check](https://github.com/royfrancis/pirateplyr/actions/workflows/build.yml/badge.svg)](https://github.com/royfrancis/pirateplyr/actions/workflows/build.yml) [![pkgdown](https://github.com/royfrancis/pirateplyr/actions/workflows/docs.yml/badge.svg)](https://github.com/royfrancis/pirateplyr/actions/workflows/docs.yml) [![codecov](https://codecov.io/gh/royfrancis/pirateplyr/branch/main/graph/badge.svg?token=4DOQ8HNQFK)](https://app.codecov.io/gh/royfrancis/pirateplyr/)

> dplyr but hoist the colors and let the data plunder begin ⚓️

## What be this?

`pirateplyr` be an alternative syntax for `dplyr` that swaps bland function names fer salty sea-dog slang. Yer tidy workflows stay compatible, but now every pipe mutters "arr" while it sails down the data deck.

## Installation

```r
pak::pak("royfrancis/pirateplyr")
```

Attachin' `pirateplyr` also attaches `dplyr`, so helpers like `%>%`, `n()`, `desc()` and `across()` work straight away.

## Code of the colors

| dplyr verb | pirateplyr verb | Meaning |
|------------|-----------------|---------|
| `filter()` | `plunder()` | Grab the shiny rows, leave the boring barnacles behind |
| `select()` | `ransack()` | Ransack yer data and keep them columns worth plunderin' |
| `mutate()` | `bewitch()` | Transform yer data with dark column-creatin' magic |
| `summarise()` | `gist()` | Distill a whole ship's log down to the bloody gist, savvy? |
| `reframe()` | `overhaul()` | Refit each crew's report to any number o' rows |
| `arrange()` | `muster()` | Call the scallywags to formation, lined up by rank from cap'n to cabin boy! |
| `group_by()` | `crew()` | Gather the scallywags into their proper gangs |
| `ungroup()` | `mutiny()` | Break up the crews and let 'em run wild again |
| `rowwise()` | `rowboat()` | Chain every row to its own oar so it works alone |
| `rename()` | `christen()` | Rechristen yer columns with proper seafarin' names |
| `rename_with()` | `christen_with()` | Rechristen a whole crew o' columns in one go |
| `relocate()` | `restow()` | Move yer cargo to a better spot in the hold |
| `distinct()` | `cull()` | Cull the weaklings and toss the duplicate entries to the sharks! |
| `pull()` | `yoink()` | Snatch a single column right out o' there - it be yers now! |
| `glimpse()` | `spyglass()` | Get a quick look at every column on the horizon |
| `slice()` | `cleave()` | Hack out rows by their place in the line |
| `slice_head()` | `behead()` | Take just the first few rows, off with the rest! |
| `slice_tail()` | `stern()` | Take just the rear o' the ship, the rest be left in the wake! |
| `slice_max()` | `captain()` | Pick the rows with the biggest values, the true cap'ns o' the fleet |
| `slice_min()` | `swabbie()` | Pick the rows with the smallest values, the lowliest swabbies on deck |
| `slice_sample()` | `pressgang()` | Drag random scallywags aboard, no questions asked |
| `count()` | `roster()` | Take a headcount of yer bilge rats to see how many swabs be in each station! |
| `tally()` | `rollcall()` | Count the crew already gathered into gangs |
| `add_count()` | `add_roster()` | Stamp every row with how many swabs share its station |
| `add_tally()` | `add_rollcall()` | Stamp every row with the size o' its gang |
| `bind_rows()` | `lash()` | Lash data frames together, one atop the other |
| `bind_cols()` | `braid()` | Braid data frames side by side like strands o' rope |
| `left_join()` | `port()` | Join from the port side so the left table stays aboard |
| `right_join()` | `starboard()` | Join from the starboard side so the right table stays aboard |
| `inner_join()` | `aboard()` | Only scallywags aboard both ships make the cut |
| `full_join()` | `armada()` | Bring the whole fleet together, every last bilge rat |
| `anti_join()` | `maroon()` | Strand rows with no match on a deserted isle |
| `semi_join()` | `allies()` | Keep rows that have allies in the other ship |
| `cross_join()` | `broadside()` | Every gun on port fires at every ship on starboard |
| *(none)* | `ahoy()` | Hand the data back untouched, handy fer startin' a pipe |

Extra dplyr arguments such as `.by`, `.keep`, `.keep_all`, `by` and `suffix` pass straight through, so `plunder(mtcars, mpg > 20, .by = cyl)` works just as in dplyr.

## Voyages that slap the mainmast

### Basic raid

**Crusty landlubber method:**
```r
mtcars |>
  filter(mpg > 20) |>
  select(mpg, cyl, hp) |>
  mutate(kpg = mpg * 1.6) |>
  arrange(desc(mpg))
```

**Proper pirate raid:**
```r
mtcars |>
  plunder(mpg > 20) |>
  ransack(mpg, cyl, hp) |>
  bewitch(kpg = mpg * 1.6) |>
  muster(desc(mpg))
```

### Crewed tallies

**Old merchant routine:**
```r
mtcars |>
  group_by(cyl) |>
  summarise(
    avg_mpg = mean(mpg),
    max_hp = max(hp)
  ) |>
  arrange(desc(avg_mpg))
```

**New salty stratagem:**
```r
mtcars |>
  crew(cyl) |>
  gist(
    avg_mpg = mean(mpg),
    max_hp = max(hp)
  ) |>
  muster(desc(avg_mpg))
```

### High-seas analytics

```r
# Track the swiftest four-cylinder cutters
mtcars |>
  plunder(cyl == 4, hp > 90) |>      # Keep only the nimble sloops
  ransack(mpg, hp, wt, qsec) |>      # Stow the vital cargo
  bewitch(                           # Conjure fresh calculations
    power_to_weight = hp / wt,
    efficiency_score = mpg * hp / wt
  ) |>
  muster(desc(efficiency_score)) |>    # Line 'em up by top efficiency
  behead(5)                          # Spare only the first five decks
```

### Rename the fleet

```r
mtcars |>
  christen(
    miles_per_gallon = mpg,
    horse_power = hp,
    weight_in_tons = wt
  ) |>
  ransack(miles_per_gallon, horse_power, weight_in_tons)
```

### Cull the weaklings

```r
# Spot the unique rigs
mtcars |>
  cull(cyl) |>
  muster(cyl)

# Count crew per rig and station
mtcars |>
  roster(cyl, gear) |>
  muster(desc(n))
```

### Yoink the treasure

```r
# Nab MPG for four-cylinder sloops
mpg_four <- mtcars |>
  plunder(cyl == 4) |>
  yoink(mpg)

mean(mpg_four)  # Average MPG fer nimble ships
```

### Full campaign

```r
# Entire campaign fer fearless buccaneers
mtcars |>
  plunder(hp > 100) |>                 # Toss the weak-limbed deckhands
  ransack(mpg, cyl, hp, wt) |>         # Keep only the prized cargo
  bewitch(                             # Cast dark column magic
    hp_per_ton = hp / (wt / 2),
    efficiency = mpg / (hp / 100)
  ) |>
  crew(cyl) |>                         # Crew up by cannon count
  gist(
    avg_hp = mean(hp),
    avg_mpg = mean(mpg),
    avg_efficiency = mean(efficiency),
    crew = n()
  ) |>
  mutiny() |>                          # Let the gangs scatter
  muster(desc(avg_efficiency)) |>        # Rank the sharpest crews
  behead(10)                           # Spare just the first ten decks
```

## Tips fer smooth sailin'

- **Pipe like a captain:** Chain verbs with `|>` or `%>%` and keep the current hoisted.
- **Crew before distillin':** `crew()` before `gist()` keeps yer gangs tidy.
- **Mutiny when finished:** `mutiny()` after summaries so future verbs don't stay grouped.
- **Christen smartly:** Rename columns the crew can shout without trippin' over their tongues.
- **Check the hold:** Drop in `spyglass()` (or `glimpse()`) between verbs to avoid mutiny.
- **Mix and match:** Every plain dplyr verb still works alongside the pirate ones.

## Why hoist this flag?

Because data wranglin' ought to feel like a swashbucklin' raid, not a desk job in the Admiralty. Hoist yer own colors in code and savor the look on the captain's face when the report sails in speakin' pure pirate.

## Fit fer the flagship?

Mutiny not fer the faint of heart—this toolkit be for merriment and mock battles. Keep it handy for side quests and tavern tales, not yer Fortune 500 logbooks.

## Chartin' new waters

Hoist yer own patches! If ye've a sharper sea shanty or slicker syntax, chart a pull request and we'll toast it with a barrel o' rum.

## Nautical glossary

- **Ahoy**: Hand the data back untouched, a friendly way to start a pipe. The package also greets ye with a message when it loads.
- **Mutiny**: Smash the formation and let the crew run free.
- **Roster**: The headcount of bilge rats by station.
- **Rollcall**: The headcount of a crew that be already gathered.
- **Behead**: Keep only the first few rows; the rest walk the plank. (It keeps the head, it does not remove it!)
- **Stern**: Keep only the last few rows; the rest be left in the wake.
- **Captain**: The rows with the biggest values.
- **Swabbie**: The rows with the smallest values.
- **Pressgang**: Haul random rows aboard.
- **Cleave**: Hack out rows by position.
- **Crew**: Roll call fer the scallywags before a raid.
- **Rowboat**: Every row gets its own oar.
- **Muster**: Call the scallywags to formation by rank.
- **Gist**: The bloody essence of yer ship's log.
- **Overhaul**: A gist that may return many rows per crew.
- **Cull**: Cull the weaklings and toss the duplicate entries to the sharks!
- **Plunder**: Seize precious rows without remorse.
- **Yoink**: Snatch treasure and hide it in yer pocket.
- **Spyglass**: A quick look at the whole horizon of columns.
- **Restow**: Shift cargo to a better spot in the hold.
- **Lash**: Tie data frames together end to end.
- **Braid**: Weave data frames together side by side.
- **Broadside**: Every row on one ship against every row on the other.

## License

MIT, matey. Use it wise, share it fair, and remember to swab the deck after deployin' it.

---

*This package be satire, but the code charts true north. Arr! 🦜*
