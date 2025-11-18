#' @import dplyr
NULL

#' Plunder rows from yer booty
#'
#' Grab the shiny rows, leave the boring barnacles behind (filter equivalent)
#'
#' @param .data A data frame or tibble
#' @param ... Logical predicates fer the plunder
#' @return A data frame with scallywags left overboard
#' @export
#' @examples
#' mtcars |> plunder(mpg > 20, cyl == 4)
plunder <- function(.data, ...) {
  filter(.data, ...)
}

#' Ransack yer columns
#'
#' Ransack yer data and keep them columns worth plunderin' (select equivalent)
#'
#' @param .data A data frame or tibble
#' @param ... Columns to keep in the haul
#' @return A data frame with loot-worthy columns
#' @export
#' @examples
#' mtcars |> ransack(mpg, cyl, hp)
ransack <- function(.data, ...) {
  select(.data, ...)
}

#' Polish yer treasure
#'
#' Shine up yer columns like stolen silverware (mutate equivalent)
#'
#' @param .data A data frame or tibble
#' @param ... Name-value pairs of expressions fer polishin'
#' @return A data frame with gleamin' columns
#' @export
#' @examples
#' mtcars |> polish(mpg_squared = mpg^2, high_hp = hp > 150)
polish <- function(.data, ...) {
  mutate(.data, ...)
}

#' Tally-ho yer spoils
#'
#' Round up all the scurvy dogs ye got - hope there be enough rum (summarise equivalent)
#'
#' @param .data A data frame or tibble
#' @param ... Name-value pairs of summary expressions
#' @return A data frame with tallied spoils
#' @export
#' @examples
#' mtcars |> tally_ho(avg_mpg = mean(mpg), max_hp = max(hp))
tally_ho <- function(.data, ...) {
  summarise(.data, ...)
}

#' Roster yer crew
#'
#' Line 'em up to feed them to the sharks (arrange equivalent)
#'
#' @param .data A data frame or tibble
#' @param ... Variables to sort by
#' @return A rostered data frame
#' @export
#' @examples
#' mtcars |> roster(desc(mpg), hp)
roster <- function(.data, ...) {
  arrange(.data, ...)
}

#' Muster the crew
#'
#' Gather yer data into suspicious pirate mobs (group_by equivalent)
#'
#' @param .data A data frame or tibble
#' @param ... Variables to group by
#' @return A mustered data frame
#' @export
#' @examples
#' mtcars |> muster(cyl) |> tally_ho(avg_mpg = mean(mpg))
muster <- function(.data, ...) {
  group_by(.data, ...)
}

#' Belay the orders
#'
#' Dismiss the crew - back to individual sea dogs (ungroup equivalent)
#'
#' @param .data A grouped data frame
#' @return An ungrouped data frame
#' @export
#' @examples
#' mtcars |> muster(cyl) |> belay()
belay <- function(.data) {
  ungroup(.data)
}

#' Christen yer columns
#'
#' Rechristen yer columns with proper seafarin' names (rename equivalent)
#'
#' @param .data A data frame or tibble
#' @param ... Name-value pairs (new_name = old_name)
#' @return A data frame with rechristened columns
#' @export
#' @examples
#' mtcars |> christen(miles_per_gallon = mpg, horse_power = hp)
christen <- function(.data, ...) {
  rename(.data, ...)
}

#' Plank the duplicates
#'
#' Make duplicates walk the plank - only unique dogs survive (distinct equivalent)
#'
#' @param .data A data frame or tibble
#' @param ... Optional columns to determine uniqueness
#' @return A data frame with loyal uniques
#' @export
#' @examples
#' mtcars |> plank(cyl)
plank <- function(.data, ...) {
  distinct(.data, ...)
}

#' Yoink a shiny column
#'
#' Snatch a single column right out o' there - it be yers now! (pull equivalent)
#'
#' @param .data A data frame or tibble
#' @param var Column to snatch
#' @return A vector of loot
#' @export
#' @examples
#' mtcars |> yoink(mpg)
yoink <- function(.data, var) {
  pull(.data, {{ var }})
}

#' Helm the first rows
#'
#' Take command of the first n rows from the helm (slice_head equivalent)
#'
#' @param .data A data frame or tibble
#' @param n Number of rows to keep at the helm
#' @return A data frame with the leadin' rows
#' @export
#' @examples
#' mtcars |> helm(5)
helm <- function(.data, n = 6) {
  slice_head(.data, n = n)
}

#' Doubloons fer days
#'
#' Count how many doubloons ye got in each treasure chest (count equivalent)
#'
#' @param .data A data frame or tibble
#' @param ... Variables to count by
#' @return A data frame with counted doubloons
#' @export
#' @examples
#' mtcars |> doubloons(cyl, gear)
doubloons <- function(.data, ...) {
  count(.data, ...)
}

#' Ahoy matey
#'
#' Keep yer chain of operations sailin' smooth like a fair wind
#'
#' @param .data A data frame or tibble
#' @return The data frame, untouched booty fer piping
#' @export
ahoy <- function(.data) {
  .data
}

#' left_join()	port()
#'
#' Join from port side - all yer left table stays aboard
#'
#' @param x A data frame or tibble (port side crew)
#' @param y A data frame or tibble (ship comin' alongside)
#' @param ... Other arguments passed to left_join()
#' @return A merged data frame
#' @examples
#' df1 <- data.frame(id = 1:3, name = c("Anne", "Jack", "Mary"))
#' df2 <- data.frame(id = c(2, 3, 4), score = c(90, 85, 88))
#' df1 |> port(df2, by = "id")
#' @export
port <- function(x, y, ...) {
  left_join(x, y, ...)
}

#' right_join()	starboard()
#'
#' Join from starboard - all yer right table stays aboard
#'
#' @param x A data frame or tibble (approachin' crew)
#' @param y A data frame or tibble (starboard main deck)
#' @param ... Other arguments passed to right_join()
#' @return A merged data frame
#' @export
starboard <- function(x, y, ...) {
  right_join(x, y, ...)
}

#' inner_join()	aboard()
#'
#' Only scallywags aboard both ships make the cut
#'
#' @param x A data frame or tibble
#' @param y A data frame or tibble
#' @param ... Other arguments passed to inner_join()
#' @return A merged data frame
#' @export
aboard <- function(x, y, ...) {
  inner_join(x, y, ...)
}

#' full_join()	armada()
#'
#' Bring the whole fleet together - every last bilge rat
#'
#' @param x A data frame or tibble
#' @param y A data frame or tibble
#' @param ... Other arguments passed to full_join()
#' @return A merged data frame
#' @export
armada <- function(x, y, ...) {
  full_join(x, y, ...)
}

#' anti_join()	maroon()
#'
#' Strand rows with no match on a deserted isle
#'
#' @param x A data frame or tibble
#' @param y A data frame or tibble
#' @param ... Other arguments passed to anti_join()
#' @return A data frame with marooned rows
#' @export
maroon <- function(x, y, ...) {
  anti_join(x, y, ...)
}

#' semi_join()	allies()
#'
#' Keep rows that have allies in the other ship
#'
#' @param x A data frame or tibble
#' @param y A data frame or tibble
#' @param ... Other arguments passed to semi_join()
#' @return A data frame with allied rows
#' @export
allies <- function(x, y, ...) {
  semi_join(x, y, ...)
}


.onAttach <- function(libname, pkgname) {
  packageStartupMessage("pirateplyr hoisted \U0001f3f4\U200d\U2620\ufe0f\nYer data wranglin' be seaworthy, matey!")
}
