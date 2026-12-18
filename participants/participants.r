# ..........................................................
# 2026-12-14 -- 4R/um
# keep track of the participants                -----------
# Ilya Kashnitsky, ilya.kashnitsky@gmail.com
# ..........................................................
# runner script: source this one, it builds everything in order
# ..........................................................

# timestamp for the archived copies
# UPDATE THE DATE PART
timestamp <- "261218"

source("participants/prepare-session.r")
source("participants/idents-emails.r")
source("participants/fetch-dst-employee.r")
source("participants/join-armen.R")

# load back
load("participants/armen.rda")

# copy emails to clipboard
armen |>
  pull(email) |>
  clipr::write_clip()

# externals
emails_exterenal |>
  clipr::write_clip()
