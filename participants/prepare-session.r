# ..........................................................
# session setup for the participants scripts -- 4R/um
# sourced first by participants.r
# ..........................................................

library(tidyverse)
library(janitor)
library(magrittr)
library(rvest)
library(httr)
library(glue)

# start from a clean slate: drop idents collected in earlier runs so the
# collection step in participants.r doesn't pick up stale lists
rm(list = ls(pattern = "^idents"), envir = globalenv())
