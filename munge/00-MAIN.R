# Project specific packages, functions and settings -----------------------

source(here::here("setup/setup.R"))

# Load data ---------------------------------------------------------------

load(here(shfdbpath, "data/v410/rsdata410.RData"))

# Meta data ect -----------------------------------------------------------

metavars <- read.xlsx(here(shfdbpath, "metadata/meta_variables.xlsx"))
load(here(paste0(shfdbpath, "data/v410/meta_statreport.RData")))

# Munge data --------------------------------------------------------------

source(here("munge/01-vars.R"))
source(here("munge/02-pop-selection.R"))
source(here("munge/03-npr-comorb-outcome.R"))
source(here("munge/04-pdr-meds.R"))
source(here("munge/05-fix-vars.R"))
source(here("munge/06-npr-rep-outcome.R"))
source(here("munge/07-pdr-timedep-meds.R"))
source(here("munge/08-mi.R"))
source(here("munge/09-crr-timedep-mi.R"))

# Cache/save data ---------------------------------------------------------

save(
  file = here("data/clean-data/data.RData"),
  list = c(
    "rsdata",
    "rsdatarep",
    "rsdatatimedep",
    "imprsdata",
    "imprsdatatimedep",
    "flow",
    "modvars",
    "stratavars",
    "tabvars",
    "outvars",
    "pipvars",
    "metalm",
    "metaout",
    "metavars",
    "deathmeta",
    "outcommeta"
  )
)

# create workbook to write tables to Excel
wb <- openxlsx::createWorkbook()
openxlsx::addWorksheet(wb, sheet = "Information")
openxlsx::writeData(wb, sheet = "Information", x = "Tables in xlsx format for tables in Statistical report: Assessing Inappropriate Prescribing Practices in Heart Failure with Reduced Ejection Fraction", rowNames = FALSE, keepNA = FALSE)
openxlsx::saveWorkbook(wb,
  file = here::here("output/tabs/tables.xlsx"),
  overwrite = TRUE
)

# create powerpoint to write figs to PowerPoint
figs <- officer::read_pptx()
print(figs, target = here::here("output/figs/figs.pptx"))
