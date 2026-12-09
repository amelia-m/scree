# Every fixture case: each expected output within the case's tolerance, and
# each named common mistake distinguishable from the engine's result.

cases <- load_fixtures()

test_that("the fixture file holds the 34 cases the harness expects", {
  expect_length(cases, 34)
  expect_setequal(
    unique(vapply(cases, function(c) c$formula_group, character(1))),
    names(required_inputs)
  )
})

for (case in cases) {
  local({
    case <- case
    test_that(paste("fixture", case$id, "matches expected outputs"), {
      actual <- run_case(case)
      for (name in names(case$expected)) {
        expect_true(
          !is.null(actual[[name]]),
          info = sprintf("%s: engine gave no output '%s'", case$id, name)
        )
        expect_equal(
          actual[[name]],
          case$expected[[name]]$value,
          tolerance = tolerance_for(case, name) + 1e-9,
          scale = 1,
          info = sprintf("%s: %s", case$id, name)
        )
      }
    })

    for (m in case$catches_mistakes) {
      local({
        m <- m
        test_that(paste("fixture", case$id, "is not the mistake:", m$mistake), {
          actual <- run_case(case)
          for (name in names(m$wrong_outputs)) {
            expect_true(
              !is.null(actual[[name]]),
              info = sprintf(
                "%s: engine gave no output '%s' named by a mistake",
                case$id,
                name
              )
            )
          }
          gaps <- vapply(
            names(m$wrong_outputs),
            function(name) {
              abs(actual[[name]] - m$wrong_outputs[[name]]) -
                tolerance_for(case, name)
            },
            numeric(1)
          )
          expect_true(
            any(gaps > 0),
            info = sprintf(
              "%s: result matches the mistake '%s'",
              case$id,
              m$mistake
            )
          )
        })
      })
    }
  })
}
