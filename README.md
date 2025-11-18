# pirateplyr 🏴‍☠️ <a href="https://github.com/royfrancis/pirateplyr"><img src="man/figures/logo.png" align="right" height="120" alt="pirateplyr jolly roger" /></a>

[![ci_badge](https://github.com/royfrancis/pirateplyr/workflows/pkgdown/badge.svg)](https://github.com/royfrancis/pirateplyr/actions?workflow=pkgdown)

> dplyr but hoist the colors and let the data plunder begin ⚓️

## What be this?

`pirateplyr` be an alternative syntax for `dplyr` that swaps bland function names fer salty sea-dog slang. Yer tidy workflows stay compatible, but now every pipe mutters "arr" while it sails down the data deck.

## Installation

```r
pak::pak("royfrancis/pirateplyr")
```

## Code of the colors

| dplyr verb | pirateplyr verb | Meaning |
|------------|-----------------|---------|
| `filter()` | `plunder()` | Grab the shiny rows, leave the boring barnacles behind |
| `select()` | `ransack()` | Ransack yer data and keep them columns worth plunderin' |
| `mutate()` | `polish()` | Shine up yer columns like stolen silverware |
| `summarise()` | `tally_ho()` | Round up all the scurvy dogs ye got, hope there be enough rum |
| `arrange()` | `roster()` | Line 'em up to feed them to the sharks |
| `group_by()` | `muster()` | Gather yer data into suspicious pirate mobs |
| `ungroup()` | `belay()` | Dismiss the crew, back to individual sea dogs |
| `rename()` | `christen()` | Rechristen yer columns with proper seafarin' names |
| `distinct()` | `plank()` | Make duplicates walk the plank, only unique dogs survive |
| `pull()` | `yoink()` | Snatch a single column right out o' there, it's yers now! |
| `slice_head()` | `helm()` | Take command of the first *n* rows from the helm |
| `count()` | `doubloons()` | Count how many doubloons ye got in each treasure chest |
| `left_join()` | `port()` | Join from the port side so the left table stays aboard |
| `right_join()` | `starboard()` | Join from the starboard side so the right table stays aboard |
| `inner_join()` | `aboard()` | Only scallywags aboard both ships make the cut |
| `full_join()` | `armada()` | Bring the whole fleet together, every last bilge rat |
| `anti_join()` | `maroon()` | Strand rows with no match on a deserted isle |
| `semi_join()` | `allies()` | Keep rows that have allies in the other ship |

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
  polish(kpg = mpg * 1.6) |>
  roster(desc(mpg))
```

### Mustered tallies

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
  muster(cyl) |>
  tally_ho(
    avg_mpg = mean(mpg),
    max_hp = max(hp)
  ) |>
  roster(desc(avg_mpg))
```

### High-seas analytics

```r
# Track the swiftest four-cylinder cutters
mtcars |>
  plunder(cyl == 4, hp > 90) |>      # Keep only the nimble sloops
  ransack(mpg, hp, wt, qsec) |>      # Stow the vital cargo
  polish(                            # Shine up fresh calculations
    power_to_weight = hp / wt,
    efficiency_score = mpg * hp / wt
  ) |>
  roster(desc(efficiency_score)) |>    # Crown the captains
  helm(5)                            # Take the top five decks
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

### Walk the plank

```r
# Spot the distinct rigs
mtcars |>
  plank(cyl) |>
  roster(cyl)

# Count doubloons per crew and rigging
mtcars |>
  doubloons(cyl, gear) |>
  roster(desc(n))
```

### Yoink the treasure

```r
# Nab MPG for four-cylinder sloops
mpg_four <- mtcars |>
  plunder(cyl == 4) |>
  yoink(mpg)

mean(mpg_four)  # Average MPG fer nimble ships
```

### Full broadside

```r
# Entire campaign fer fearless buccaneers
mtcars |>
  plunder(hp > 100) |>                 # Toss the weak-limbed deckhands
  ransack(mpg, cyl, hp, wt) |>         # Keep only the prized cargo
  polish(                              # Buff up the booty
    hp_per_ton = hp / (wt / 2),
    efficiency = mpg / (hp / 100)
  ) |>
  muster(cyl) |>                       # Muster by cannon count
  tally_ho(
    avg_hp = mean(hp),
    avg_mpg = mean(mpg),
    avg_efficiency = mean(efficiency),
    crew = n()
  ) |>
  belay() |>                           # Dismiss the muster
  roster(desc(avg_efficiency)) |>        # Crown the sharpest crews
  helm(10)                             # Command the top ten decks
```

## Tips fer smooth sailin'

- **Pipe like a captain:** Chain verbs with `|>` or `%>%` and keep the current hoisted.
- **Muster before tallying:** `muster()` before `tally_ho()` keeps yer squads tidy.
- **Belay when finished:** `belay()` after summaries so future verbs don't stay grouped.
- **Christen smartly:** Rename columns the crew can shout without trippin' over their tongues.
- **Check the hold:** Drop in `glimpse()` or `head()` between verbs to avoid mutiny.

## Why hoist this flag?

Because data wranglin' ought to feel like a swashbucklin' raid, not a desk job in the Admiralty. Hoist yer own colors in code and savor the look on the captain's face when the report sails in speakin' pure pirate.

## Fit fer the flagship?

Belay that thought, matey—this toolkit be for merriment and mock battles. Keep it handy for side quests and tavern tales, not yer Fortune 500 logbooks.

## Chartin' new waters

Hoist yer own patches! If ye've a sharper sea shanty or slicker syntax, chart a pull request and we'll toast it with a barrel o' rum.

## Nautical glossary

- **Ahoy**: Standard greeting when the package loads, signalin' friendly intentions.
- **Belay**: Stop what ye were doin' and break the formation.
- **Doubloons**: Hard-earned counts of booty.
- **Helm**: Where the captain stands to steer the data ship.
- **Muster**: Roll call fer the crew before a raid.
- **Plunder**: Seize precious rows without remorse.
- **Yoink**: Snatch treasure and hide it in yer pocket.

## License

MIT, matey. Use it wise, share it fair, and remember to swab the deck after deployin' it.

---

*This package be satire, but the code charts true north. Arr! 🦜*
