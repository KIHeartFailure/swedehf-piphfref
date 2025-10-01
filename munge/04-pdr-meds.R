load(here(shfdbpath, "data", datadate, "20221012/lmswedehf.RData"))
lmswedehf <- left_join(
  rsdata %>%
    select(lopnr, shf_indexdtm),
  lmswedehf %>% select(lopnr, EDATUM, ATC),
  by = "lopnr"
) %>%
  mutate(diff = as.numeric(EDATUM - shf_indexdtm))

# Longtime users ----------------------------------------------------------

lm <- lmswedehf %>%
  filter(diff >= -365, diff < -120)
rsdata <- create_medvar(
  atc = paste0("^(", paste0(pipvars$atc, collapse = "|"), ")"),
  medname = "prev_pip_4mo_1yr",
  cohortdata = rsdata,
  meddata = lm,
  id = c("lopnr"),
  valsclass = "fac",
  metatime = "-365--120days",
  fromdate = ymd("2006-07-01"),
  indexdate = shf_indexdtm
)
rsdata <- create_medvar(
  atc = paste0("^(", paste0(pipvars %>% filter(!ex1) %>% pull(atc), collapse = "|"), ")"),
  medname = "prev_pip_ex1_4mo_1yr",
  cohortdata = rsdata,
  meddata = lm,
  id = c("lopnr"),
  valsclass = "fac",
  metatime = "-365--120days",
  fromdate = ymd("2006-07-01"),
  indexdate = shf_indexdtm
)
rsdata <- create_medvar(
  atc = paste0("^(", paste0(pipvars %>% filter(!ex2) %>% pull(atc), collapse = "|"), ")"),
  medname = "prev_pip_ex2_4mo_1yr",
  cohortdata = rsdata,
  meddata = lm,
  id = c("lopnr"),
  valsclass = "fac",
  metatime = "-365--120days",
  fromdate = ymd("2006-07-01"),
  indexdate = shf_indexdtm
)

lm <- lmswedehf %>%
  filter(diff >= -730, diff < -365)
rsdata <- create_medvar(
  atc = paste0("^(", paste0(pipvars$atc, collapse = "|"), ")"),
  medname = "prev_pip_1yr_2yr",
  cohortdata = rsdata,
  meddata = lm,
  id = c("lopnr"),
  valsclass = "fac",
  metatime = "-730--365days",
  fromdate = ymd("2007-07-01"),
  indexdate = shf_indexdtm
)
rsdata <- create_medvar(
  atc = paste0("^(", paste0(pipvars %>% filter(!ex1) %>% pull(atc), collapse = "|"), ")"),
  medname = "prev_pip_ex1_1yr_2yr",
  cohortdata = rsdata,
  meddata = lm,
  id = c("lopnr"),
  valsclass = "fac",
  metatime = "-730--365days",
  fromdate = ymd("2007-07-01"),
  indexdate = shf_indexdtm
)
rsdata <- create_medvar(
  atc = paste0("^(", paste0(pipvars %>% filter(!ex2) %>% pull(atc), collapse = "|"), ")"),
  medname = "prev_pip_ex2_1yr_2yr",
  cohortdata = rsdata,
  meddata = lm,
  id = c("lopnr"),
  valsclass = "fac",
  metatime = "-730--365days",
  fromdate = ymd("2007-07-01"),
  indexdate = shf_indexdtm
)

rm(metalm)

# Individual medications --------------------------------------------------

lm <- lmswedehf %>%
  filter(diff >= -120, diff <= 14)

for (i in 1:nrow(pipvars)) {
  rsdata <<- create_medvar(
    atc = paste0("^", pipvars$atc[i]),
    medname = pipvars$name[i],
    cohortdata = rsdata,
    meddata = lm,
    id = c("lopnr"),
    valsclass = "fac",
    metatime = "-120-14days",
    fromdate = ymd("2005-11-01"),
    indexdate = shf_indexdtm
  )
}

metalm <- metalm %>% mutate(Register = "PDR")
