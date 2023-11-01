# Timedependant pip -------------------------------------------------------

lm <- left_join(
  rsdata %>%
    select(lopnr, shf_indexdtm, shf_indexdtm14, censdtm, sos_outtime_death, sos_out_deathhf),
  lmswedehf %>% select(lopnr, EDATUM, ATC),
  by = "lopnr"
) %>%
  mutate(diff = as.numeric(EDATUM - shf_indexdtm)) %>%
  filter(diff >= -120 & EDATUM <= censdtm & str_detect(ATC, paste0("^(", paste0(pipvars$atc, collapse = "|"), ")")))

lm_before <- lm %>%
  filter(diff <= 14) %>%
  group_by(lopnr) %>%
  arrange(EDATUM) %>%
  slice(n()) %>%
  ungroup()

lm2 <- bind_rows(
  lm_before,
  lm %>% filter(diff > 14)
) %>%
  group_by(lopnr) %>%
  arrange(EDATUM) %>%
  mutate(
    pos = 1:n(),
    leadEDATUM = lead(EDATUM),
    leadEDATUM = if_else(is.na(leadEDATUM), censdtm, leadEDATUM),
    intervall = as.numeric(leadEDATUM - EDATUM),
    stop = pos > 1 & intervall > 120,
    start = pos == 1 | lag(stop) == T
  ) %>%
  ungroup() %>%
  arrange(lopnr, EDATUM)

rsdatatimedep <- bind_rows(
  lm2 %>%
    filter(start | stop),
  rsdata %>%
    filter(pip_cat == "No") %>%
    select(lopnr, shf_indexdtm, pip_cat, shf_indexdtm14, censdtm, sos_outtime_death, sos_out_deathhf) %>%
    mutate(EDATUM = shf_indexdtm14)
) %>%
  mutate(pip_cat = if_else(is.na(pip_cat), "Yes", "No")) %>%
  group_by(lopnr) %>%
  arrange(EDATUM) %>%
  mutate(
    posall = 1:n(),
    startdtm = case_when(
      posall == 1 ~ shf_indexdtm14,
      start ~ EDATUM,
      stop ~ EDATUM + 120
    ),
    stopdtm = case_when(
      posall == n() ~ censdtm,
      stop ~ lead(EDATUM),
      is.na(stop) ~ lead(EDATUM), # patients who start on no pip
      start ~ lead(EDATUM) + 120
    ),
    pip_cat = factor(
      case_when(
        posall == 1 ~ pip_cat,
        stop ~ "No",
        start ~ "Yes"
      ),
      levels = c("No", "Yes")
    ),
    sos_out_deathhf = factor(if_else(posall == n(), sos_out_deathhf, "No"), levels = c("No", "Yes"))
  ) %>%
  ungroup() %>%
  arrange(lopnr, EDATUM) %>%
  mutate(
    start_outtime = as.numeric(startdtm - shf_indexdtm14),
    stop_outtime = as.numeric(stopdtm - shf_indexdtm14),
    idtime = 1:n()
  ) %>%
  select(lopnr, start_outtime, stop_outtime, pip_cat, sos_out_deathhf, sos_outtime_death, idtime) %>%
  arrange(lopnr, start_outtime)

# checks
if (nrow(rsdata %>% filter(sos_out_deathhf == "Yes")) != nrow(rsdatatimedep %>% filter(sos_out_deathhf == "Yes"))) stop("Not same no events in pip time dependent data")

if (nrow(rsdatatimedep %>%
  group_by(lopnr) %>%
  arrange(start_outtime) %>%
  slice(n()) %>%
  filter(stop_outtime != sos_outtime_death)) > 0) {
  stop("Not same eventtime in pip time dependent data")
}

if (nrow(rsdatatimedep %>%
  group_by(lopnr, start_outtime) %>%
  slice(2) %>%
  ungroup()) > 0) {
  stop(">1 same starttime in pip time dependent data")
}

rm(list = ls()[str_detect(ls(), "^lm")])
gc()
