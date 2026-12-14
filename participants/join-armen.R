# ..........................................................
# armen -- join the list with DST employee table
# sourced by participants.r
# ..........................................................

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
