# Build the in-browser (Shinylive) version of the trial app.
# Run from the cairn folder: Rscript app/build-site.R
# Writes _site/ (ignored by git). Serve it with any static file server, for
# example: python3 -m http.server --directory _site
# The app folder is copied with the engine beside it, because Shinylive
# bundles only the folder it is given.

build <- file.path(tempdir(), "car-app")
unlink(build, recursive = TRUE)
dir.create(file.path(build, "R"), recursive = TRUE)
engine <- list.files("R", pattern = "\\.R$", full.names = TRUE)
# file.copy() can fail without an error (it returns FALSE), so check each.
ok <- c(
  file.copy("app/app.R", build),
  file.copy(engine, file.path(build, "R"))
)
if (!all(ok) || length(list.files(file.path(build, "R"))) != length(engine)) {
  stop(
    "build-site.R: copying the app or the engine into the build folder failed"
  )
}
unlink("_site", recursive = TRUE)
shinylive::export(build, "_site")
if (!file.exists(file.path("_site", "index.html"))) {
  stop("build-site.R: no _site/index.html was written")
}
