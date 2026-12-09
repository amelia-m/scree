# Build the in-browser (Shinylive) version of the trial app.
# Run from the cairn folder: Rscript app/build-site.R
# Writes _site/ (ignored by git). Serve it with any static file server, for
# example: python3 -m http.server --directory _site
# The app folder is copied with the engine beside it, because Shinylive
# bundles only the folder it is given.

build <- file.path(tempdir(), "car-app")
unlink(build, recursive = TRUE)
dir.create(file.path(build, "R"), recursive = TRUE)
file.copy("app/app.R", build)
file.copy(
  list.files("R", pattern = "\\.R$", full.names = TRUE),
  file.path(build, "R")
)
unlink("_site", recursive = TRUE)
shinylive::export(build, "_site")
if (!file.exists(file.path("_site", "index.html"))) {
  stop("build-site.R: no _site/index.html was written")
}
