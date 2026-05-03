# Reciprocity, Care, and Household Code Summaries
#
# Educational R workflow using synthetic household coding data.
# This supports interpretive organization; it does not replace ethnographic
# context, participant categories, consent, or ethical judgment.

coding_data <- data.frame(
  excerpt_id = c("H001", "H001", "H002", "H002", "H003", "H003", "H004", "H004"),
  code = c("childcare", "domestic_labor", "elder_care", "gendered_labor", "remittance", "migration", "inheritance", "conflict"),
  relationship_context = c(
    "sibling",
    "household",
    "adult_child",
    "household",
    "translocal_kin",
    "translocal_kin",
    "lineage",
    "lineage"
  ),
  stringsAsFactors = FALSE
)

code_counts <- as.data.frame(table(coding_data$code))
names(code_counts) <- c("code", "count")

relationship_counts <- as.data.frame(table(coding_data$relationship_context))
names(relationship_counts) <- c("relationship_context", "count")

dir.create("articles/households-domestic-life-social-reproduction/outputs", recursive = TRUE, showWarnings = FALSE)

write.csv(
  code_counts,
  "articles/households-domestic-life-social-reproduction/outputs/household_code_counts.csv",
  row.names = FALSE
)

write.csv(
  relationship_counts,
  "articles/households-domestic-life-social-reproduction/outputs/relationship_context_counts.csv",
  row.names = FALSE
)

png("articles/households-domestic-life-social-reproduction/outputs/household_code_counts.png", width = 900, height = 600)
barplot(
  code_counts$count,
  names.arg = code_counts$code,
  las = 2,
  main = "Synthetic Household and Care Code Summary",
  ylab = "Count"
)
dev.off()
