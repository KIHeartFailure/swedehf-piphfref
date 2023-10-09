# Additional variables from NPR -------------------------------------------

load(file = paste0(shfdbpath, "/data/", datadate, "/patregrsdata.RData"))

# recalculate hfh from day 14 ----------------------------------------------

# rsdata <- rsdata %>%
#  mutate(shf_indexdtm14 = shf_indexdtm + 14)

rsdata <- create_sosvar(
  sosdata = patregrsdata %>% filter(sos_source == "sv"),
  cohortdata = rsdata,
  patid = lopnr,
  indexdate = shf_indexdtm,
  sosdate = INDATUM,
  diavar = HDIA,
  type = "out",
  name = "hosphf",
  starttime = 15,
  stoptime = global_followup * 365.25 + 14,
  diakod = global_icdhf,
  censdate = censdtm,
  warnings = FALSE,
  meta_reg = "NPR (in)",
  valsclass = "fac"
)
