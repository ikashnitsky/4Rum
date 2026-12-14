# ..........................................................
# all people from DST: scrape the online phone book
# sourced by participants.r
# ..........................................................

# Function to scrape contact information from a single office page
scrape_dst_office <- function(office_number) {
    # Format office number with leading zero if needed
    office_code <- sprintf("%02d", office_number)

    # Construct URL
    url <- paste0(
        "https://www.dst.dk/da/OmDS/Organisation/TelefonbogOrg?kontor=",
        office_code
    )

    # Read the page
    page <- read_html(url)

    # Extract the table - look for the main contact table
    table <- page |>
        html_table(fill = TRUE) |>
        pluck(1) |> # Get the first table
        set_colnames(letters[1:5]) |>
        # subsection
        fill(e) |>
        # heep only the lines with emails
        filter(d |> str_detect("@")) |>
        separate(
            b,
            into = c("title", "name"),
            sep = "                        "
        ) |>
        transmute(
            ident = d |> str_sub(1, 3) |> toupper(),
            name,
            title = a,
            email = d,
            phone = c,
            kontor = office_code,
            team = e
        )

    return(table)

    cat(str_glue(
        "Extracted data for {nrow(table)} employees from kontor {office_code}."
    ))
}


# Scrape all offices from 01 to 23, 14, 19 and 20 do not exist
dst_contacts <- map_dfr(c(1:13, 15:18, 21, 23, 29), scrape_dst_office)

save(dst_contacts, file = "participants/dst-all-contacts.rda")
# save a timestamped copy for archiving
write_csv(
    dst_contacts,
    str_glue("participants/archive/dst-all-contacts-{timestamp}.csv")
)

load("participants/dst-all-contacts.rda")
