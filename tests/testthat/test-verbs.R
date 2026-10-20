df <- dplyr::as_tibble(mtcars, rownames = "car")
grouped <- dplyr::group_by(df, cyl)

# single-table verbs ------------------------------------------------------

test_that("existing verbs match their dplyr counterparts", {
  expect_identical(plunder(df, mpg > 20, cyl == 4), dplyr::filter(df, mpg > 20, cyl == 4))
  expect_identical(ransack(df, mpg, cyl), dplyr::select(df, mpg, cyl))
  expect_identical(ransack(df, dplyr::starts_with("c")), dplyr::select(df, dplyr::starts_with("c")))
  expect_identical(bewitch(df, kpl = mpg * 0.425), dplyr::mutate(df, kpl = mpg * 0.425))
  expect_identical(gist(df, avg = mean(mpg)), dplyr::summarise(df, avg = mean(mpg)))
  expect_identical(muster(df, dplyr::desc(mpg), hp), dplyr::arrange(df, dplyr::desc(mpg), hp))
  expect_identical(christen(df, miles = mpg), dplyr::rename(df, miles = mpg))
  expect_identical(cull(df, cyl), dplyr::distinct(df, cyl))
  expect_identical(roster(df, cyl, gear), dplyr::count(df, cyl, gear))
})

test_that("dplyr's extra arguments pass through the dots", {
  expect_identical(plunder(df, mpg > 20, .by = cyl), dplyr::filter(df, mpg > 20, .by = cyl))
  expect_identical(
    bewitch(df, kpl = mpg * 0.425, .keep = "none"),
    dplyr::mutate(df, kpl = mpg * 0.425, .keep = "none")
  )
  expect_identical(gist(df, avg = mean(mpg), .by = cyl), dplyr::summarise(df, avg = mean(mpg), .by = cyl))
  expect_identical(cull(df, cyl, .keep_all = TRUE), dplyr::distinct(df, cyl, .keep_all = TRUE))
  expect_identical(roster(df, cyl, sort = TRUE, name = "ships"), dplyr::count(df, cyl, sort = TRUE, name = "ships"))
})

test_that("grouped data frames are handled", {
  expect_identical(crew(df, cyl), grouped)
  expect_identical(crew(df, cyl, gear), dplyr::group_by(df, cyl, gear))
  expect_identical(
    crew(df, cyl) |> crew(gear, .add = TRUE),
    dplyr::group_by(df, cyl, gear)
  )
  expect_identical(
    grouped |> gist(avg = mean(mpg)),
    grouped |> dplyr::summarise(avg = mean(mpg))
  )
})

test_that("plain data frames work as well as tibbles", {
  expect_identical(plunder(mtcars, mpg > 20), dplyr::filter(mtcars, mpg > 20))
  expect_identical(ransack(mtcars, mpg), dplyr::select(mtcars, mpg))
})

# ungroup / pull / head ---------------------------------------------------

test_that("mutiny() ungroups fully or partially", {
  two <- dplyr::group_by(df, cyl, gear)
  expect_identical(mutiny(two), dplyr::ungroup(two))
  expect_identical(dplyr::group_vars(mutiny(two, gear)), "cyl")
  expect_identical(mutiny(two, gear), dplyr::ungroup(two, gear))
})

test_that("yoink() matches pull()", {
  expect_identical(yoink(df, mpg), dplyr::pull(df, mpg))
  expect_identical(yoink(df, 2), dplyr::pull(df, 2))
  expect_identical(yoink(df, "mpg"), dplyr::pull(df, "mpg"))
  expect_identical(yoink(df), dplyr::pull(df))
  expect_identical(yoink(df, mpg, name = car), dplyr::pull(df, mpg, name = car))
  expect_named(yoink(df, mpg, name = car), df$car)
})

test_that("behead() keeps the first rows", {
  expect_identical(behead(df), dplyr::slice_head(df, n = 6))
  expect_identical(behead(df, 5), dplyr::slice_head(df, n = 5))
  expect_identical(behead(df, n = 5), dplyr::slice_head(df, n = 5))
  expect_identical(behead(df, prop = 0.1), dplyr::slice_head(df, prop = 0.1))
  expect_identical(behead(df, 1, by = cyl), dplyr::slice_head(df, n = 1, by = cyl))
  expect_identical(behead(grouped, 2), dplyr::slice_head(grouped, n = 2))
  expect_error(behead(df, 2, prop = 0.1))
})

test_that("stern() keeps the last rows", {
  expect_identical(stern(df), dplyr::slice_tail(df, n = 6))
  expect_identical(stern(df, 3), dplyr::slice_tail(df, n = 3))
  expect_identical(stern(df, prop = 0.1), dplyr::slice_tail(df, prop = 0.1))
  expect_identical(stern(df, 1, by = cyl), dplyr::slice_tail(df, n = 1, by = cyl))
  expect_error(stern(df, 2, prop = 0.1))
})

# new single-table verbs --------------------------------------------------

test_that("slice_* wrappers match dplyr", {
  expect_identical(captain(df, order_by = mpg, n = 3), dplyr::slice_max(df, order_by = mpg, n = 3))
  expect_identical(swabbie(df, order_by = mpg, n = 3), dplyr::slice_min(df, order_by = mpg, n = 3))
  expect_identical(cleave(df, 1:3), dplyr::slice(df, 1:3))
  expect_identical(cleave(df, -1), dplyr::slice(df, -1))

  set.seed(1)
  a <- pressgang(df, n = 4)
  set.seed(1)
  b <- dplyr::slice_sample(df, n = 4)
  expect_identical(a, b)
})

test_that("column verbs match dplyr", {
  expect_identical(restow(df, hp, .before = mpg), dplyr::relocate(df, hp, .before = mpg))
  expect_identical(christen_with(df, toupper), dplyr::rename_with(df, toupper))
  expect_identical(
    christen_with(df, toupper, dplyr::starts_with("c")),
    dplyr::rename_with(df, toupper, dplyr::starts_with("c"))
  )
})

test_that("spyglass() prints and hands the data back", {
  expect_output(res <- spyglass(df))
  expect_identical(res, df)
})

test_that("overhaul() and rowboat() match reframe() and rowwise()", {
  expect_identical(
    overhaul(grouped, rng = range(mpg)),
    dplyr::reframe(grouped, rng = range(mpg))
  )
  expect_identical(rowboat(df), dplyr::rowwise(df))
  expect_s3_class(rowboat(df), "rowwise_df")
})

test_that("tally and add_count wrappers match dplyr", {
  expect_identical(rollcall(grouped), dplyr::tally(grouped))
  expect_identical(add_roster(df, cyl), dplyr::add_count(df, cyl))
  expect_identical(add_rollcall(grouped), dplyr::add_tally(grouped))
  expect_identical(add_roster(df, cyl, name = "ships"), dplyr::add_count(df, cyl, name = "ships"))
})

# binding and joins -------------------------------------------------------

test_that("binding verbs match dplyr", {
  a <- data.frame(ship = "Black Pearl", loot = 100)
  b <- data.frame(ship = "Stormcrow", loot = 250)
  expect_identical(lash(a, b), dplyr::bind_rows(a, b))
  expect_identical(lash(one = a, two = b, .id = "src"), dplyr::bind_rows(one = a, two = b, .id = "src"))

  c1 <- data.frame(ship = c("Black Pearl", "Stormcrow"))
  c2 <- data.frame(loot = c(100, 250))
  expect_identical(braid(c1, c2), dplyr::bind_cols(c1, c2))
})

test_that("join verbs match dplyr", {
  x <- data.frame(id = 1:3, name = c("Anne", "Jack", "Mary"))
  y <- data.frame(id = c(2, 3, 4), score = c(90, 85, 88))
  expect_identical(port(x, y, by = "id"), dplyr::left_join(x, y, by = "id"))
  expect_identical(starboard(x, y, by = "id"), dplyr::right_join(x, y, by = "id"))
  expect_identical(aboard(x, y, by = "id"), dplyr::inner_join(x, y, by = "id"))
  expect_identical(armada(x, y, by = "id"), dplyr::full_join(x, y, by = "id"))
  expect_identical(maroon(x, y, by = "id"), dplyr::anti_join(x, y, by = "id"))
  expect_identical(allies(x, y, by = "id"), dplyr::semi_join(x, y, by = "id"))
  expect_identical(port(x, y, by = dplyr::join_by(id)), dplyr::left_join(x, y, by = dplyr::join_by(id)))
  expect_identical(port(x, y, by = "id", suffix = c(".l", ".r")), dplyr::left_join(x, y, by = "id", suffix = c(".l", ".r")))
})

test_that("broadside() returns every combination", {
  x <- data.frame(ship = c("Black Pearl", "Stormcrow"))
  y <- data.frame(cannon = 1:3)
  res <- broadside(x, y)
  expect_identical(res, dplyr::cross_join(x, y))
  expect_equal(nrow(res), nrow(x) * nrow(y))
})

# other -------------------------------------------------------------------

test_that("ahoy() hands the data back untouched", {
  expect_identical(ahoy(df), df)
  expect_identical(ahoy(grouped), grouped)
})

test_that("the wrappers can be chained", {
  piped <- df |>
    plunder(mpg > 15) |>
    crew(cyl) |>
    gist(avg_mpg = mean(mpg), n = dplyr::n()) |>
    muster(dplyr::desc(avg_mpg))

  expected <- df |>
    dplyr::filter(mpg > 15) |>
    dplyr::group_by(cyl) |>
    dplyr::summarise(avg_mpg = mean(mpg), n = dplyr::n()) |>
    dplyr::arrange(dplyr::desc(avg_mpg))

  expect_identical(piped, expected)
})
