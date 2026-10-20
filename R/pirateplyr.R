#' @import dplyr
NULL

# Row verbs ---------------------------------------------------------------

#' Plunder rows from yer booty (filter)
#'
#' Grab the shiny rows, leave the boring barnacles behind (filter equivalent)
#'
#' @param .data A data frame or tibble
#' @param ... Logical predicates fer the plunder. Other arguments (e.g. `.by`)
#'   are passed on to [dplyr::filter()].
#' @return A data frame with scallywags left overboard
#' @seealso [dplyr::filter()]
#' @family row verbs
#' @export
#' @examples
#' mtcars |> plunder(mpg > 20, cyl == 4)
plunder <- function(.data, ...) {
  filter(.data, ...)
}

#' Muster the formation (arrange)
#'
#' Call the scallywags to formation, lined up by rank from cap'n to cabin boy! (arrange equivalent)
#'
#' @param .data A data frame or tibble
#' @param ... Variables to sort by fer the roll call. Other arguments (e.g.
#'   `.by_group`) are passed on to [dplyr::arrange()].
#' @return A mustered data frame ready fer inspection
#' @seealso [dplyr::arrange()]
#' @family row verbs
#' @export
#' @examples
#' mtcars |> muster(desc(mpg), hp)
muster <- function(.data, ...) {
  arrange(.data, ...)
}

#' Cull the weaklings (distinct)
#'
#' Cull the weaklings and toss the duplicate entries to the sharks! (distinct equivalent)
#'
#' @param .data A data frame or tibble
#' @param ... Optional columns to determine uniqueness. Other arguments (e.g.
#'   `.keep_all`) are passed on to [dplyr::distinct()].
#' @return A data frame with loyal uniques
#' @seealso [dplyr::distinct()]
#' @family row verbs
#' @export
#' @examples
#' mtcars |> cull(cyl)
cull <- function(.data, ...) {
  distinct(.data, ...)
}

#' Behead the first rows (slice_head)
#'
#' Take just the first few rows, off with the rest! (slice_head equivalent)
#'
#' Unlike [dplyr::slice_head()], which keeps one row by default, `behead()`
#' keeps six, like [head()].
#'
#' @param .data A data frame or tibble
#' @param n Number of rows to keep before ye behead the rest
#' @param ... Other arguments (e.g. `by`) passed on to [dplyr::slice_head()]
#' @param prop Proportion of rows to keep, instead of `n`
#' @return A headless data frame holdin' only the spared rows
#' @seealso [dplyr::slice_head()]
#' @family row verbs
#' @export
#' @examples
#' mtcars |> behead(5)
#' mtcars |> behead(prop = 0.1)
behead <- function(.data, n = 6, ..., prop) {
  if (missing(prop)) {
    slice_head(.data, n = n, ...)
  } else if (missing(n)) {
    slice_head(.data, prop = prop, ...)
  } else {
    # both supplied: let dplyr raise its "exactly one of n and prop" error
    slice_head(.data, n = n, prop = prop, ...)
  }
}

#' Stern the last rows (slice_tail)
#'
#' Take just the rear o' the ship, the rest be left in the wake! (slice_tail equivalent)
#'
#' Unlike [dplyr::slice_tail()], which keeps one row by default, `stern()`
#' keeps six, like [tail()].
#'
#' @param .data A data frame or tibble
#' @param n Number of rows to keep from the stern
#' @param ... Other arguments (e.g. `by`) passed on to [dplyr::slice_tail()]
#' @param prop Proportion of rows to keep, instead of `n`
#' @return A data frame holdin' only the last rows
#' @seealso [dplyr::slice_tail()]
#' @family row verbs
#' @export
#' @examples
#' mtcars |> stern(3)
#' mtcars |> stern(prop = 0.1)
stern <- function(.data, n = 6, ..., prop) {
  if (missing(prop)) {
    slice_tail(.data, n = n, ...)
  } else if (missing(n)) {
    slice_tail(.data, prop = prop, ...)
  } else {
    # both supplied: let dplyr raise its "exactly one of n and prop" error
    slice_tail(.data, n = n, prop = prop, ...)
  }
}

#' Name the captain (slice_max)
#'
#' Pick the rows with the biggest values, the true cap'ns o' the fleet (slice_max equivalent)
#'
#' Like [dplyr::slice_max()], `captain()` keeps one row unless `n` or `prop` is
#' given.
#'
#' @param .data A data frame or tibble
#' @param ... Passed on to [dplyr::slice_max()]: `order_by` (the variable to
#'   rank by), `n` or `prop`, and optionally `by`, `with_ties` and `na_rm`.
#' @return A data frame with only the top-ranked rows
#' @seealso [dplyr::slice_max()]
#' @family row verbs
#' @export
#' @examples
#' mtcars |> captain(order_by = mpg, n = 3)
captain <- function(.data, ...) {
  slice_max(.data, ...)
}

#' Find the swabbie (slice_min)
#'
#' Pick the rows with the smallest values, the lowliest swabbies on deck (slice_min equivalent)
#'
#' Like [dplyr::slice_min()], `swabbie()` keeps one row unless `n` or `prop` is
#' given.
#'
#' @param .data A data frame or tibble
#' @param ... Passed on to [dplyr::slice_min()]: `order_by` (the variable to
#'   rank by), `n` or `prop`, and optionally `by`, `with_ties` and `na_rm`.
#' @return A data frame with only the bottom-ranked rows
#' @seealso [dplyr::slice_min()]
#' @family row verbs
#' @export
#' @examples
#' mtcars |> swabbie(order_by = mpg, n = 3)
swabbie <- function(.data, ...) {
  slice_min(.data, ...)
}

#' Press-gang random rows (slice_sample)
#'
#' Drag random scallywags aboard, no questions asked (slice_sample equivalent)
#'
#' Like [dplyr::slice_sample()], `pressgang()` keeps one row unless `n` or
#' `prop` is given.
#'
#' @param .data A data frame or tibble
#' @param ... Passed on to [dplyr::slice_sample()]: `n` or `prop`, and
#'   optionally `by`, `weight_by` and `replace`.
#' @return A data frame with randomly chosen rows
#' @seealso [dplyr::slice_sample()]
#' @family row verbs
#' @export
#' @examples
#' set.seed(1726)
#' mtcars |> pressgang(n = 3)
pressgang <- function(.data, ...) {
  slice_sample(.data, ...)
}

#' Cleave rows by position (slice)
#'
#' Hack out rows by their place in the line (slice equivalent)
#'
#' @param .data A data frame or tibble
#' @param ... Integer row positions to keep (or drop, if negative). Other
#'   arguments (e.g. `.by`) are passed on to [dplyr::slice()].
#' @return A data frame with only the chosen rows
#' @seealso [dplyr::slice()]
#' @family row verbs
#' @export
#' @examples
#' mtcars |> cleave(1:3)
cleave <- function(.data, ...) {
  slice(.data, ...)
}

# Column verbs ------------------------------------------------------------

#' Ransack yer columns (select)
#'
#' Ransack yer data and keep them columns worth plunderin' (select equivalent)
#'
#' @param .data A data frame or tibble
#' @param ... Columns to keep in the haul. Any tidyselect helper works.
#' @return A data frame with loot-worthy columns
#' @seealso [dplyr::select()]
#' @family column verbs
#' @export
#' @examples
#' mtcars |> ransack(mpg, cyl, hp)
ransack <- function(.data, ...) {
  select(.data, ...)
}

#' Bewitch yer treasure (mutate)
#'
#' Transform yer data with dark column-creatin' magic (mutate equivalent)
#'
#' @param .data A data frame or tibble
#' @param ... Name-value pairs of expressions fer bewitchin'. Other arguments
#'   (e.g. `.by`, `.keep`) are passed on to [dplyr::mutate()]; use
#'   `.keep = "none"` fer a `transmute()`.
#' @return A data frame with enchanted columns
#' @seealso [dplyr::mutate()]
#' @family column verbs
#' @export
#' @examples
#' mtcars |> bewitch(mpg_squared = mpg^2, high_hp = hp > 150)
bewitch <- function(.data, ...) {
  mutate(.data, ...)
}

#' Christen yer columns (rename)
#'
#' Rechristen yer columns with proper seafarin' names (rename equivalent)
#'
#' @param .data A data frame or tibble
#' @param ... Name-value pairs (new_name = old_name)
#' @return A data frame with rechristened columns
#' @seealso [dplyr::rename()]
#' @family column verbs
#' @export
#' @examples
#' mtcars |> christen(miles_per_gallon = mpg, horse_power = hp)
christen <- function(.data, ...) {
  rename(.data, ...)
}

#' Christen columns with a function (rename_with)
#'
#' Rechristen a whole crew o' columns in one go (rename_with equivalent)
#'
#' @param .data A data frame or tibble
#' @param ... Passed on to [dplyr::rename_with()]: a function `.fn` and,
#'   optionally, the columns `.cols` to rename.
#' @return A data frame with rechristened columns
#' @seealso [dplyr::rename_with()]
#' @family column verbs
#' @export
#' @examples
#' mtcars |> christen_with(toupper)
#' mtcars |> christen_with(toupper, starts_with("c"))
christen_with <- function(.data, ...) {
  rename_with(.data, ...)
}

#' Restow yer columns (relocate)
#'
#' Move yer cargo to a better spot in the hold (relocate equivalent)
#'
#' @param .data A data frame or tibble
#' @param ... Columns to move. Other arguments (`.before`, `.after`) are
#'   passed on to [dplyr::relocate()].
#' @return A data frame with columns in a new order
#' @seealso [dplyr::relocate()]
#' @family column verbs
#' @export
#' @examples
#' mtcars |> restow(hp, .before = mpg)
restow <- function(.data, ...) {
  relocate(.data, ...)
}

#' Yoink a shiny column (pull)
#'
#' Snatch a single column right out o' there - it be yers now! (pull equivalent)
#'
#' @param .data A data frame or tibble
#' @param var Column to snatch, as a name or a position. Defaults to the
#'   last column, like [dplyr::pull()].
#' @param name Optional column to use as names fer the snatched vector
#' @param ... Other arguments passed on to [dplyr::pull()]
#' @return A vector of loot
#' @seealso [dplyr::pull()]
#' @family column verbs
#' @export
#' @examples
#' mtcars |> yoink(mpg)
#' mtcars |> yoink()
#' mtcars |> yoink(mpg, name = cyl)
yoink <- function(.data, var = -1, name = NULL, ...) {
  pull(.data, {{ var }}, {{ name }}, ...)
}

#' Peer through the spyglass (glimpse)
#'
#' Get a quick look at every column on the horizon (glimpse equivalent)
#'
#' @param .data A data frame or tibble
#' @param ... Other arguments (e.g. `width`) passed on to `dplyr::glimpse()`
#' @return The data frame, invisibly, so it can keep sailin' down the pipe
#' @seealso `dplyr::glimpse()`
#' @family column verbs
#' @export
#' @examples
#' mtcars |> spyglass()
spyglass <- function(.data, ...) {
  glimpse(.data, ...)
}

# Group verbs -------------------------------------------------------------

#' Crew the scallywags (group_by)
#'
#' Gather the scallywags into their proper gangs (group_by equivalent)
#'
#' @param .data A data frame or tibble
#' @param ... Variables to rally into gangs. Other arguments (e.g. `.add`)
#'   are passed on to [dplyr::group_by()].
#' @return A crewed data frame
#' @seealso [dplyr::group_by()]
#' @family group verbs
#' @export
#' @examples
#' mtcars |> crew(cyl) |> gist(avg_mpg = mean(mpg))
crew <- function(.data, ...) {
  group_by(.data, ...)
}

#' Mutiny the orders (ungroup)
#'
#' Break up the crews and let 'em run wild again (ungroup equivalent)
#'
#' @param .data A grouped data frame
#' @param ... Optional variables to remove from the crew. If none be named,
#'   every crew be broken up.
#' @return An ungrouped data frame with the crew runnin' rogue
#' @seealso [dplyr::ungroup()]
#' @family group verbs
#' @export
#' @examples
#' mtcars |> crew(cyl) |> mutiny()
#' mtcars |> crew(cyl, gear) |> mutiny(gear)
mutiny <- function(.data, ...) {
  ungroup(.data, ...)
}

#' Gist o' yer spoils (summarise)
#'
#' Distill a whole ship's log down to the bloody gist, savvy? (summarise equivalent)
#'
#' @param .data A data frame or tibble
#' @param ... Name-value pairs of summary expressions. Other arguments (e.g.
#'   `.by`, `.groups`) are passed on to [dplyr::summarise()].
#' @return A data frame with yer distilled gist
#' @seealso [dplyr::summarise()]
#' @family group verbs
#' @export
#' @examples
#' mtcars |> gist(avg_mpg = mean(mpg), max_hp = max(hp))
gist <- function(.data, ...) {
  summarise(.data, ...)
}

#' Overhaul the fleet (reframe)
#'
#' Refit each crew's report to any number o' rows (reframe equivalent)
#'
#' @param .data A data frame or tibble
#' @param ... Name-value pairs of expressions that can return any number of
#'   rows. Other arguments (e.g. `.by`) are passed on to [dplyr::reframe()].
#' @return A data frame with the refitted results
#' @seealso [dplyr::reframe()]
#' @family group verbs
#' @export
#' @examples
#' mtcars |> crew(cyl) |> overhaul(mpg_range = range(mpg))
overhaul <- function(.data, ...) {
  reframe(.data, ...)
}

#' Put each row on its own oar (rowwise)
#'
#' Chain every row to its own oar so it works alone (rowwise equivalent)
#'
#' @param .data A data frame or tibble
#' @param ... Optional columns that identify each row. Passed on to
#'   [dplyr::rowwise()].
#' @return A rowwise data frame
#' @seealso [dplyr::rowwise()]
#' @family group verbs
#' @export
#' @examples
#' mtcars |> behead(3) |> rowboat() |> bewitch(biggest = max(mpg, hp))
rowboat <- function(.data, ...) {
  rowwise(.data, ...)
}

# Counting verbs ----------------------------------------------------------

#' Roster the headcount (count)
#'
#' Take a headcount of yer bilge rats to see how many swabs be in each station! (count equivalent)
#'
#' @param .data A data frame or tibble
#' @param ... Variables to count by fer the roll call. Other arguments (e.g.
#'   `wt`, `sort`, `name`) are passed on to [dplyr::count()].
#' @return A data frame with tallied deckhands
#' @seealso [dplyr::count()]
#' @family count verbs
#' @export
#' @examples
#' mtcars |> roster(cyl, gear)
roster <- function(.data, ...) {
  count(.data, ...)
}

#' Call the roll (tally)
#'
#' Count the crew already gathered into gangs (tally equivalent)
#'
#' @param .data A data frame or tibble, usually grouped
#' @param ... Other arguments (e.g. `wt`, `sort`, `name`) passed on to
#'   [dplyr::tally()]
#' @return A data frame with tallied deckhands
#' @seealso [dplyr::tally()]
#' @family count verbs
#' @export
#' @examples
#' mtcars |> crew(cyl) |> rollcall()
rollcall <- function(.data, ...) {
  tally(.data, ...)
}

#' Add the headcount to every row (add_count)
#'
#' Stamp every row with how many swabs share its station (add_count equivalent)
#'
#' @param .data A data frame or tibble
#' @param ... Variables to count by. Other arguments (e.g. `wt`, `sort`,
#'   `name`) are passed on to [dplyr::add_count()].
#' @return The data frame with an extra count column
#' @seealso [dplyr::add_count()]
#' @family count verbs
#' @export
#' @examples
#' mtcars |> add_roster(cyl) |> behead(3)
add_roster <- function(.data, ...) {
  add_count(.data, ...)
}

#' Add the roll call to every row (add_tally)
#'
#' Stamp every row with the size o' its gang (add_tally equivalent)
#'
#' @param .data A data frame or tibble, usually grouped
#' @param ... Other arguments (e.g. `wt`, `sort`, `name`) passed on to
#'   [dplyr::add_tally()]
#' @return The data frame with an extra count column
#' @seealso [dplyr::add_tally()]
#' @family count verbs
#' @export
#' @examples
#' mtcars |> crew(cyl) |> add_rollcall() |> mutiny() |> behead(3)
add_rollcall <- function(.data, ...) {
  add_tally(.data, ...)
}

# Binding verbs -----------------------------------------------------------

#' Lash the decks together (bind_rows)
#'
#' Lash data frames together, one atop the other (bind_rows equivalent)
#'
#' @param ... Data frames to lash together. Other arguments (e.g. `.id`)
#'   are passed on to [dplyr::bind_rows()].
#' @return A data frame with all the rows
#' @seealso [dplyr::bind_rows()]
#' @family bind verbs
#' @export
#' @examples
#' df1 <- data.frame(ship = "Black Pearl", loot = 100)
#' df2 <- data.frame(ship = "Stormcrow", loot = 250)
#' lash(df1, df2)
#' lash(first = df1, second = df2, .id = "voyage")
lash <- function(...) {
  bind_rows(...)
}

#' Braid the columns together (bind_cols)
#'
#' Braid data frames side by side like strands o' rope (bind_cols equivalent)
#'
#' @param ... Data frames to braid together. Other arguments (e.g.
#'   `.name_repair`) are passed on to [dplyr::bind_cols()].
#' @return A data frame with all the columns
#' @seealso [dplyr::bind_cols()]
#' @family bind verbs
#' @export
#' @examples
#' df1 <- data.frame(ship = c("Black Pearl", "Stormcrow"))
#' df2 <- data.frame(loot = c(100, 250))
#' braid(df1, df2)
braid <- function(...) {
  bind_cols(...)
}

# Join verbs --------------------------------------------------------------

#' Join from port side (left_join)
#'
#' Join from port side - all yer left table stays aboard (left_join equivalent)
#'
#' @param x A data frame or tibble (port side crew)
#' @param y A data frame or tibble (ship comin' alongside)
#' @param ... Other arguments (e.g. `by`, `suffix`) passed on to
#'   [dplyr::left_join()]
#' @return A merged data frame
#' @seealso [dplyr::left_join()]
#' @family join verbs
#' @examples
#' df1 <- data.frame(id = 1:3, name = c("Anne", "Jack", "Mary"))
#' df2 <- data.frame(id = c(2, 3, 4), score = c(90, 85, 88))
#' df1 |> port(df2, by = "id")
#' df1 |> port(df2, by = join_by(id))
#' @export
port <- function(x, y, ...) {
  left_join(x, y, ...)
}

#' Join from starboard side (right_join)
#'
#' Join from starboard - all yer right table stays aboard (right_join equivalent)
#'
#' @param x A data frame or tibble (approachin' crew)
#' @param y A data frame or tibble (starboard main deck)
#' @param ... Other arguments (e.g. `by`, `suffix`) passed on to
#'   [dplyr::right_join()]
#' @return A merged data frame
#' @seealso [dplyr::right_join()]
#' @family join verbs
#' @examples
#' df1 <- data.frame(id = 1:3, name = c("Anne", "Jack", "Mary"))
#' df2 <- data.frame(id = c(2, 3, 4), score = c(90, 85, 88))
#' df1 |> starboard(df2, by = "id")
#' @export
starboard <- function(x, y, ...) {
  right_join(x, y, ...)
}

#' Join only the loyal scallywags (inner_join)
#'
#' Only scallywags aboard both ships make the cut (inner_join equivalent)
#'
#' @param x A data frame or tibble
#' @param y A data frame or tibble
#' @param ... Other arguments (e.g. `by`, `suffix`) passed on to
#'   [dplyr::inner_join()]
#' @return A merged data frame
#' @seealso [dplyr::inner_join()]
#' @family join verbs
#' @examples
#' df1 <- data.frame(id = 1:3, name = c("Anne", "Jack", "Mary"))
#' df2 <- data.frame(id = c(2, 3, 4), score = c(90, 85, 88))
#' df1 |> aboard(df2, by = "id")
#' @export
aboard <- function(x, y, ...) {
  inner_join(x, y, ...)
}

#' Join both ships (full_join)
#'
#' Bring the whole fleet together - every last bilge rat (full_join equivalent)
#'
#' @param x A data frame or tibble
#' @param y A data frame or tibble
#' @param ... Other arguments (e.g. `by`, `suffix`) passed on to
#'   [dplyr::full_join()]
#' @return A merged data frame
#' @seealso [dplyr::full_join()]
#' @family join verbs
#' @examples
#' df1 <- data.frame(id = 1:3, name = c("Anne", "Jack", "Mary"))
#' df2 <- data.frame(id = c(2, 3, 4), score = c(90, 85, 88))
#' df1 |> armada(df2, by = "id")
#' @export
armada <- function(x, y, ...) {
  full_join(x, y, ...)
}

#' Join only the marooned (anti_join)
#'
#' Strand rows with no match on a deserted isle (anti_join equivalent)
#'
#' @param x A data frame or tibble
#' @param y A data frame or tibble
#' @param ... Other arguments (e.g. `by`) passed on to [dplyr::anti_join()]
#' @return A data frame with marooned rows
#' @seealso [dplyr::anti_join()]
#' @family join verbs
#' @examples
#' df1 <- data.frame(id = 1:3, name = c("Anne", "Jack", "Mary"))
#' df2 <- data.frame(id = c(2, 3, 4), score = c(90, 85, 88))
#' df1 |> maroon(df2, by = "id")
#' @export
maroon <- function(x, y, ...) {
  anti_join(x, y, ...)
}

#' Join only the allies (semi_join)
#'
#' Keep rows that have allies in the other ship (semi_join equivalent)
#'
#' @param x A data frame or tibble
#' @param y A data frame or tibble
#' @param ... Other arguments (e.g. `by`) passed on to [dplyr::semi_join()]
#' @return A data frame with allied rows
#' @seealso [dplyr::semi_join()]
#' @family join verbs
#' @examples
#' df1 <- data.frame(id = 1:3, name = c("Anne", "Jack", "Mary"))
#' df2 <- data.frame(id = c(2, 3, 4), score = c(90, 85, 88))
#' df1 |> allies(df2, by = "id")
#' @export
allies <- function(x, y, ...) {
  semi_join(x, y, ...)
}

#' Fire a broadside (cross_join)
#'
#' Every gun on port fires at every ship on starboard (cross_join equivalent)
#'
#' @param x A data frame or tibble
#' @param y A data frame or tibble
#' @param ... Other arguments (e.g. `suffix`) passed on to
#'   [dplyr::cross_join()]
#' @return A data frame with every combination of rows from `x` and `y`
#' @seealso [dplyr::cross_join()]
#' @family join verbs
#' @examples
#' ships <- data.frame(ship = c("Black Pearl", "Stormcrow"))
#' cannons <- data.frame(cannon = 1:3)
#' ships |> broadside(cannons)
#' @export
broadside <- function(x, y, ...) {
  cross_join(x, y, ...)
}

# Other -------------------------------------------------------------------

#' Ahoy matey (data frame passthrough)
#'
#' Keep yer chain of operations sailin' smooth like a fair wind. There be no
#' dplyr equivalent: `ahoy()` hands the data back untouched.
#'
#' @param .data A data frame or tibble
#' @return The data frame, untouched booty fer piping
#' @export
#' @examples
#' mtcars |> ahoy() |> behead(3)
ahoy <- function(.data) {
  .data
}

.onAttach <- function(libname, pkgname) {
  packageStartupMessage(
    "pirateplyr hoisted \U0001f3f4\U200d\U2620\uFE0F\nYer data wranglin' be seaworthy, matey!"
  )
}
