# ..........................................................
# 2026-12-14 -- 4R/um
# keep track of the participants                -----------
# Ilya Kashnitsky, ilya.kashnitsky@gmail.com
# ..........................................................
# runner script: source this one, it builds everything in order
# ..........................................................

# timestamp for the archived copies
# UPDATE THE DATE PART
timestamp <- "261214"

source("participants/prepare-session.r")
source("participants/fetch-dst-employee.r")
source("participants/idents-emails.r")


# common idents -----------------------------------------------------------

# take all objects with "idents" in name from global env and get unique
idents <- ls() |>
  extract(ls() |> str_detect("idents")) |>
  mget() |>
  unlist() |>
  unname() |>
  unique()


# participants ------------------------------------------------------------

armen <- dst_contacts |>
  filter(ident %in% idents) |>
  filter(!ident %in% idents_left)

# # those who left
# anti_join(
#     tibble(ident = idents),
#     armen |> select(ident),
#     by = "ident"
# )

# save the latest list
save(armen, file = "participants/armen.rda")

# save a timestamped copy for archiving
write_csv(armen, str_glue("participants/archive/armen-{timestamp}.csv"))

# load back
load("participants/armen.rda")

# copy emails to clipboard
armen |>
  pull(email) |>
  clipr::write_clip()
