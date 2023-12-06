# Additional variables from NPR -------------------------------------------

load(file = paste0(shfdbpath, "/data/", datadate, "/patregrsdata.RData"))

# recalculate hfh from day 14 ----------------------------------------------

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
  stoptime = global_followup,
  diakod = global_icdhf,
  censdate = censdtm,
  warnings = FALSE,
  meta_reg = "NPR (in)",
  valsclass = "fac"
)

rsdata <- create_sosvar(
  sosdata = patregrsdata %>% filter(sos_source == "sv"),
  cohortdata = rsdata,
  patid = lopnr,
  indexdate = shf_indexdtm,
  sosdate = INDATUM,
  diavar = HDIA,
  type = "out",
  name = "nohosphf",
  noof = TRUE,
  starttime = 15,
  stoptime = global_followup,
  diakod = global_icdhf,
  censdate = censdtm,
  warnings = FALSE,
  meta_reg = "NPR (in)",
  valsclass = "fac"
)

# Additional comorbs ------------------------------------------------------

rsdata <- create_sosvar(
  sosdata = patregrsdata,
  cohortdata = rsdata,
  patid = lopnr,
  indexdate = shf_indexdtm,
  sosdate = INDATUM,
  diavar = DIA_all,
  type = "com",
  name = "prostate_hyperplasia_hypertrophy",
  diakod = " N40",
  stoptime = -5 * 365.25,
  warnings = FALSE,
  meta_reg = "NPR (in+out)",
  valsclass = "fac"
)
rsdata <- create_sosvar(
  sosdata = patregrsdata,
  cohortdata = rsdata,
  patid = lopnr,
  indexdate = shf_indexdtm,
  sosdate = INDATUM,
  diavar = DIA_all,
  type = "com",
  name = "diabetic_neuropathy",
  diakod = " E104| E114| G632",
  stoptime = -5 * 365.25,
  warnings = FALSE,
  meta_reg = "NPR (in+out)",
  valsclass = "fac"
)
rsdata <- create_sosvar(
  sosdata = patregrsdata,
  cohortdata = rsdata,
  patid = lopnr,
  indexdate = shf_indexdtm,
  sosdate = INDATUM,
  diavar = DIA_all,
  type = "com",
  name = "neuropathic_pain",
  diakod = " M792| M541| M543| M544| R522B",
  stoptime = -5 * 365.25,
  warnings = FALSE,
  meta_reg = "NPR (in+out)",
  valsclass = "fac"
)
rsdata <- create_sosvar(
  sosdata = patregrsdata,
  cohortdata = rsdata,
  patid = lopnr,
  indexdate = shf_indexdtm,
  sosdate = INDATUM,
  diavar = DIA_all,
  type = "com",
  name = "gout",
  diakod = " M10",
  stoptime = -5 * 365.25,
  warnings = FALSE,
  meta_reg = "NPR (in+out)",
  valsclass = "fac"
)
rsdata <- create_sosvar(
  sosdata = patregrsdata,
  cohortdata = rsdata,
  patid = lopnr,
  indexdate = shf_indexdtm,
  sosdate = INDATUM,
  diavar = DIA_all,
  type = "com",
  name = "musculoskeletal_pain",
  diakod = " M796| M1[5-9]| M542| M544| M545| M791| M797| M799",
  stoptime = -5 * 365.25,
  warnings = FALSE,
  meta_reg = "NPR (in+out)",
  valsclass = "fac"
)
rsdata <- create_sosvar(
  sosdata = patregrsdata,
  cohortdata = rsdata,
  patid = lopnr,
  indexdate = shf_indexdtm,
  sosdate = INDATUM,
  diavar = DIA_all,
  type = "com",
  name = "ra",
  diakod = " M05| M06",
  stoptime = -5 * 365.25,
  warnings = FALSE,
  meta_reg = "NPR (in+out)",
  valsclass = "fac"
)
rsdata <- create_sosvar(
  sosdata = patregrsdata,
  cohortdata = rsdata,
  patid = lopnr,
  indexdate = shf_indexdtm,
  sosdate = INDATUM,
  diavar = DIA_all,
  type = "com",
  name = "ms",
  diakod = " G35",
  stoptime = -5 * 365.25,
  warnings = FALSE,
  meta_reg = "NPR (in+out)",
  valsclass = "fac"
)
