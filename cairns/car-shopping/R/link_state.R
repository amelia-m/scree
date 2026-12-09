# Saving the trial app's inputs in its link (the part after "#").
#
# Every input has a short key that must never be renamed once released, or
# old bookmarks stop restoring it. Only values that differ from the defaults
# are written, so a link stays short; a link therefore also picks up later
# changes to any default it did not override. The link starts with a version
# ("v=1") so a later layout can still read old links.

link_version <- 1L

# values, defaults: named lists keyed by the short keys. Returns "#v=1&..."
# with only the changed values, or "#v=1" when nothing changed.
link_encode <- function(values, defaults) {
  changed <- vapply(
    names(defaults),
    function(k) {
      v <- values[[k]]
      !is.null(v) &&
        length(v) == 1 &&
        !identical(format_link_value(v), format_link_value(defaults[[k]]))
    },
    logical(1)
  )
  keys <- names(defaults)[changed]
  parts <- vapply(
    keys,
    function(k) {
      paste0(
        k,
        "=",
        utils::URLencode(format_link_value(values[[k]]), reserved = TRUE)
      )
    },
    character(1)
  )
  paste0("#", paste(c(paste0("v=", link_version), parts), collapse = "&"))
}

# hash: the link's "#..." part (or ""). Returns the defaults with every known
# key in the link applied, each converted to its default's type. Unknown keys,
# values that do not convert, and links from a newer version are ignored, so
# a bad link opens with the defaults rather than failing.
# choices: optional named list of allowed values for keys that must be one of
# a set (select inputs); a value outside its set keeps the default.
link_decode <- function(hash, defaults, choices = list()) {
  out <- defaults
  hash <- sub("^#", "", hash)
  if (!nzchar(hash)) {
    return(out)
  }
  pairs <- strsplit(strsplit(hash, "&", fixed = TRUE)[[1]], "=", fixed = TRUE)
  q <- list()
  for (p in pairs) {
    if (length(p) >= 1 && nzchar(p[1])) {
      q[[p[1]]] <- utils::URLdecode(
        if (length(p) >= 2) paste(p[-1], collapse = "=") else ""
      )
    }
  }
  v <- suppressWarnings(as.integer(q$v))
  if (length(v) != 1 || is.na(v) || v > link_version) {
    return(out)
  }
  for (k in intersect(names(q), names(defaults))) {
    d <- defaults[[k]]
    x <- q[[k]]
    val <- if (is.logical(d)) {
      if (x %in% c("1", "TRUE", "true")) {
        TRUE
      } else if (x %in% c("0", "FALSE", "false")) {
        FALSE
      } else {
        NA
      }
    } else if (is.numeric(d)) {
      suppressWarnings(as.numeric(x))
    } else {
      x
    }
    allowed <- choices[[k]]
    if (
      !is.null(allowed) &&
        !format_link_value(val) %in%
          vapply(as.list(allowed), format_link_value, character(1))
    ) {
      next
    }
    if (length(val) == 1 && !is.na(val)) {
      out[[k]] <- val
    }
  }
  out
}

format_link_value <- function(x) {
  if (is.logical(x)) {
    if (isTRUE(x)) "1" else "0"
  } else if (is.numeric(x)) {
    format(x, scientific = FALSE, trim = TRUE, digits = 15)
  } else {
    as.character(x)
  }
}
