load(here(shfdbpath, "data", datadate, "lmswedehf.RData"))
lm <- left_join(
  rsdata %>%
    select(lopnr, shf_indexdtm),
  lmswedehf %>% select(lopnr, EDATUM, ATC),
  by = "lopnr"
) %>%
  mutate(diff = as.numeric(EDATUM - shf_indexdtm)) %>%
  filter(diff >= -152, diff <= 14)

rsdata <- create_medvar(
  atc = "^J02AC02",
  medname = "Itraconazole",
  cohortdata = rsdata,
  meddata = lm,
  id = c("lopnr"),
  valsclass = "fac",
  metatime = "-152-14days",
  fromdate = ymd("2005-12-01"),
  indexdate = shf_indexdtm
)
rsdata <- create_medvar(
  atc = "^J02AA01",
  medname = "AmphotericinB",
  cohortdata = rsdata,
  meddata = lm,
  id = c("lopnr"),
  valsclass = "fac",
  metatime = "-152-14days",
  fromdate = ymd("2005-12-01"),
  indexdate = shf_indexdtm
)
rsdata <- create_medvar(
  atc = "^N03AX16",
  medname = "Pregabalin",
  cohortdata = rsdata,
  meddata = lm,
  id = c("lopnr"),
  valsclass = "fac",
  metatime = "-152-14days",
  fromdate = ymd("2005-12-01"),
  indexdate = shf_indexdtm
)
rsdata <- create_medvar(
  atc = "^L04AD01",
  medname = "Cyclosporine",
  cohortdata = rsdata,
  meddata = lm,
  id = c("lopnr"),
  valsclass = "fac",
  metatime = "-152-14days",
  fromdate = ymd("2005-12-01"),
  indexdate = shf_indexdtm
)
rsdata <- create_medvar(
  atc = "^C08DA01",
  medname = "Verapamil",
  cohortdata = rsdata,
  meddata = lm,
  id = c("lopnr"),
  valsclass = "fac",
  metatime = "-152-14days",
  fromdate = ymd("2005-12-01"),
  indexdate = shf_indexdtm
)
rsdata <- create_medvar(
  atc = "^C01BD07",
  medname = "Dronedarone",
  cohortdata = rsdata,
  meddata = lm,
  id = c("lopnr"),
  valsclass = "fac",
  metatime = "-152-14days",
  fromdate = ymd("2005-12-01"),
  indexdate = shf_indexdtm
)
rsdata <- create_medvar(
  atc = "^M04AA03",
  medname = "Febuxostat",
  cohortdata = rsdata,
  meddata = lm,
  id = c("lopnr"),
  valsclass = "fac",
  metatime = "-152-14days",
  fromdate = ymd("2005-12-01"),
  indexdate = shf_indexdtm
)
rsdata <- create_medvar(
  atc = "^C07AA05",
  medname = "Propranolol",
  cohortdata = rsdata,
  meddata = lm,
  id = c("lopnr"),
  valsclass = "fac",
  metatime = "-152-14days",
  fromdate = ymd("2005-12-01"),
  indexdate = shf_indexdtm
)
rsdata <- create_medvar(
  atc = "^N04BC05",
  medname = "Pramipexol",
  cohortdata = rsdata,
  meddata = lm,
  id = c("lopnr"),
  valsclass = "fac",
  metatime = "-152-14days",
  fromdate = ymd("2005-12-01"),
  indexdate = shf_indexdtm
)
rsdata <- create_medvar(
  atc = "^N05AN01",
  medname = "Lithium",
  cohortdata = rsdata,
  meddata = lm,
  id = c("lopnr"),
  valsclass = "fac",
  metatime = "-152-14days",
  fromdate = ymd("2005-12-01"),
  indexdate = shf_indexdtm
)
rsdata <- create_medvar(
  atc = "^C02CA",
  medname = "Alphablockers",
  cohortdata = rsdata,
  meddata = lm,
  id = c("lopnr"),
  valsclass = "fac",
  metatime = "-152-14days",
  fromdate = ymd("2005-12-01"),
  indexdate = shf_indexdtm
)
rsdata <- create_medvar(
  atc = "^C01B",
  medname = "Class_I_III_AAD",
  cohortdata = rsdata,
  meddata = lm,
  id = c("lopnr"),
  valsclass = "fac",
  metatime = "-152-14days",
  fromdate = ymd("2005-12-01"),
  indexdate = shf_indexdtm
)
rsdata <- create_medvar(
  atc = "^M01A",
  medname = "NSAIDs",
  cohortdata = rsdata,
  meddata = lm,
  id = c("lopnr"),
  valsclass = "fac",
  metatime = "-152-14days",
  fromdate = ymd("2005-12-01"),
  indexdate = shf_indexdtm
)
rsdata <- create_medvar(
  atc = "^H02",
  medname = "Systemicsteroids",
  cohortdata = rsdata,
  meddata = lm,
  id = c("lopnr"),
  valsclass = "fac",
  metatime = "-152-14days",
  fromdate = ymd("2005-12-01"),
  indexdate = shf_indexdtm
)
rsdata <- create_medvar(
  atc = "^A10BH",
  medname = "DPP4i",
  cohortdata = rsdata,
  meddata = lm,
  id = c("lopnr"),
  valsclass = "fac",
  metatime = "-152-14days",
  fromdate = ymd("2005-12-01"),
  indexdate = shf_indexdtm
)
rsdata <- create_medvar(
  atc = "^A10BG",
  medname = "Glitazones",
  cohortdata = rsdata,
  meddata = lm,
  id = c("lopnr"),
  valsclass = "fac",
  metatime = "-152-14days",
  fromdate = ymd("2005-12-01"),
  indexdate = shf_indexdtm
)
rsdata <- create_medvar(
  atc = "^J01F",
  medname = "Macrolides",
  cohortdata = rsdata,
  meddata = lm,
  id = c("lopnr"),
  valsclass = "fac",
  metatime = "-152-14days",
  fromdate = ymd("2005-12-01"),
  indexdate = shf_indexdtm
)
rsdata <- create_medvar(
  atc = "^J01MB",
  medname = "Fluoroquinolones",
  cohortdata = rsdata,
  meddata = lm,
  id = c("lopnr"),
  valsclass = "fac",
  metatime = "-152-14days",
  fromdate = ymd("2005-12-01"),
  indexdate = shf_indexdtm
)
rsdata <- create_medvar(
  atc = "^R01AA",
  medname = "Decongestants",
  cohortdata = rsdata,
  meddata = lm,
  id = c("lopnr"),
  valsclass = "fac",
  metatime = "-152-14days",
  fromdate = ymd("2005-12-01"),
  indexdate = shf_indexdtm
)
rsdata <- create_medvar(
  atc = "^N05",
  medname = "Neuroleptics",
  cohortdata = rsdata,
  meddata = lm,
  id = c("lopnr"),
  valsclass = "fac",
  metatime = "-152-14days",
  fromdate = ymd("2005-12-01"),
  indexdate = shf_indexdtm
)
rsdata <- create_medvar(
  atc = "^C01CE",
  medname = "PDEIs",
  cohortdata = rsdata,
  meddata = lm,
  id = c("lopnr"),
  valsclass = "fac",
  metatime = "-152-14days",
  fromdate = ymd("2005-12-01"),
  indexdate = shf_indexdtm
)
rsdata <- create_medvar(
  atc = "^L04AB",
  medname = "TNFai",
  cohortdata = rsdata,
  meddata = lm,
  id = c("lopnr"),
  valsclass = "fac",
  metatime = "-152-14days",
  fromdate = ymd("2005-12-01"),
  indexdate = shf_indexdtm
)


metalm <- metalm %>% mutate(Register = "PDR")

rm(lmswedehf)
rm(lm)
gc()
