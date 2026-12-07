# Create a new note in notes/ with the header filled in, then open it.
# Usage: source("R/new_note.R"); new_note("My title", categories = c("R", "stats"))
new_note <- function(title, categories = character(), description = "",
                     folder = "notes", open = TRUE) {
  slug <- gsub("^-+|-+$", "", gsub("[^a-z0-9]+", "-", tolower(title)))
  dir.create(folder, showWarnings = FALSE, recursive = TRUE)
  path <- file.path(folder, paste0(Sys.Date(), "-", slug, ".qmd"))
  if (file.exists(path)) stop("Note already exists: ", path)

  cats <- if (length(categories)) paste0("[", paste(categories, collapse = ", "), "]") else "[]"
  writeLines(c(
    "---",
    paste0('title: "', gsub('"', '\\\\"', title), '"'),
    paste0('description: "', gsub('"', '\\\\"', description), '"'),
    paste0("date: ", Sys.Date()),
    paste0("categories: ", cats),
    "---",
    "",
    ""
  ), path)

  if (open && requireNamespace("rstudioapi", quietly = TRUE) && rstudioapi::isAvailable()) {
    rstudioapi::navigateToFile(path)
  }
  invisible(path)
}
