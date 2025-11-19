#' @import dplyr
NULL

#' Plunder rows from yer booty (filter)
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

#' Ransack yer columns (select)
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

#' Bewitch yer treasure (mutate)
#'
#' Transform yer data with dark column-creatin' magic (mutate equivalent)
#'
#' @param .data A data frame or tibble
#' @param ... Name-value pairs of expressions fer bewitchin'
#' @return A data frame with enchanted columns
#' @export
#' @examples
#' mtcars |> bewitch(mpg_squared = mpg^2, high_hp = hp > 150)
bewitch <- function(.data, ...) {
  mutate(.data, ...)
}

#' Gist o' yer spoils (summarise)
#'
#' Distill a whole ship's log down to the bloody gist, savvy? (summarise equivalent)
#'
#' @param .data A data frame or tibble
#' @param ... Name-value pairs of summary expressions
#' @return A data frame with yer distilled gist
#' @export
#' @examples
#' mtcars |> gist(avg_mpg = mean(mpg), max_hp = max(hp))
gist <- function(.data, ...) {
  summarise(.data, ...)
}

#' Muster the formation (arrange)
#'
#' Call the scallywags to formation, lined up by rank from cap'n to cabin boy! (arrange equivalent)
#'
#' @param .data A data frame or tibble
#' @param ... Variables to sort by fer the roll call
#' @return A mustered data frame ready fer inspection
#' @export
#' @examples
#' mtcars |> muster(desc(mpg), hp)
muster <- function(.data, ...) {
  arrange(.data, ...)
}

#' Crew the scallywags (group_by)
#'
#' Gather the scallywags into their proper gangs (group_by equivalent)
#'
#' @param .data A data frame or tibble
#' @param ... Variables to rally into gangs
#' @return A crewed data frame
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
#' @return An ungrouped data frame with the crew runnin' rogue
#' @export
#' @examples
#' mtcars |> crew(cyl) |> mutiny()
mutiny <- function(.data) {
  ungroup(.data)
}

#' Christen yer columns (rename)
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

#' Cull the weaklings (distinct)
#'
#' Cull the weaklings and toss the duplicate entries to the sharks! (distinct equivalent)
#'
#' @param .data A data frame or tibble
#' @param ... Optional columns to determine uniqueness
#' @return A data frame with loyal uniques
#' @export
#' @examples
#' mtcars |> cull(cyl)
cull <- function(.data, ...) {
  distinct(.data, ...)
}

#' Yoink a shiny column (pull)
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

#' Behead the first rows (slice_head)
#'
#' Take just the first few rows, off with the rest! (slice_head equivalent)
#'
#' @param .data A data frame or tibble
#' @param n Number of rows to keep before ye behead the rest
#' @return A headless data frame holdin' only the spared rows
#' @export
#' @examples
#' mtcars |> behead(5)
behead <- function(.data, n = 6) {
  slice_head(.data, n = n)
}

#' Roster the headcount (count)
#'
#' Take a headcount of yer bilge rats to see how many swabs be in each station! (count equivalent)
#'
#' @param .data A data frame or tibble
#' @param ... Variables to count by fer the roll call
#' @return A data frame with tallied deckhands
#' @export
#' @examples
#' mtcars |> roster(cyl, gear)
roster <- function(.data, ...) {
  count(.data, ...)
}

#' Ahoy matey (data frame passthrough)
#'
#' Keep yer chain of operations sailin' smooth like a fair wind
#'
#' @param .data A data frame or tibble
#' @return The data frame, untouched booty fer piping
#' @export
ahoy <- function(.data) {
  .data
}

#' Join from port side (left_join)
#'
#' Join from port side - all yer left table stays aboard (left_join equivalent)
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

#' Join from starboard side (right_join)
#'
#' Join from starboard - all yer right table stays aboard (right_join equivalent)
#'
#' @param x A data frame or tibble (approachin' crew)
#' @param y A data frame or tibble (starboard main deck)
#' @param ... Other arguments passed to right_join()
#' @return A merged data frame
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
#' @param ... Other arguments passed to inner_join()
#' @return A merged data frame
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
#' @param ... Other arguments passed to full_join()
#' @return A merged data frame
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
#' @param ... Other arguments passed to anti_join()
#' @return A data frame with marooned rows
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
#' @param ... Other arguments passed to semi_join()
#' @return A data frame with allied rows
#' @export
allies <- function(x, y, ...) {
  semi_join(x, y, ...)
}


.onAttach <- function(libname, pkgname) {
  packageStartupMessage("pirateplyr hoisted \U0001f3f4\U200d\U2620\ufe0f\nYer data wranglin' be seaworthy, matey!")
}
