# Repeated outcome for MCF figure --------------------------------------------

svpatreg <- patregrsdata %>%
  filter(sos_source == "sv")

svpatreg <- left_join(
  rsdata %>%
    select(
      lopnr, shf_indexdtm14, pip_cat, pip_ex1_cat, pip_ex2_cat, censdtm
    ),
  svpatreg %>%
    select(lopnr, INDATUM, HDIA),
  by = "lopnr"
) %>%
  mutate(sos_outtime = as.numeric(INDATUM - shf_indexdtm14)) %>%
  filter(sos_outtime > 0 & sos_outtime <= global_followup & INDATUM <= censdtm)

svpatreg <- svpatreg %>%
  mutate(sos_out_hosphf = stringr::str_detect(HDIA, global_icdhf)) %>%
  filter(sos_out_hosphf) %>%
  select(-INDATUM, -HDIA)

rsdatarep <- bind_rows(
  rsdata %>%
    select(
      lopnr, shf_indexdtm14, pip_cat, pip_ex1_cat, pip_ex2_cat, censdtm
    ),
  svpatreg
) %>%
  mutate(
    sos_out_hosphf = if_else(is.na(sos_out_hosphf), 0, 1),
    sos_outtime = as.numeric(if_else(is.na(sos_outtime), as.numeric(censdtm - shf_indexdtm14), sos_outtime))
  )

rsdatarep <- rsdatarep %>%
  group_by(lopnr, shf_indexdtm14, sos_outtime) %>%
  arrange(desc(sos_out_hosphf)) %>%
  slice(1) %>%
  ungroup() %>%
  arrange(lopnr, shf_indexdtm14)

rsdatarep <- rsdatarep %>%
  group_by(lopnr) %>%
  arrange(shf_indexdtm14) %>%
  mutate(
    extra = 0
  ) %>%
  ungroup()

extrarsdatarep <- rsdatarep %>%
  group_by(lopnr) %>%
  arrange(shf_indexdtm14) %>%
  slice(n()) %>%
  ungroup() %>%
  filter(sos_out_hosphf == 1) %>%
  mutate(
    sos_out_hosphf = 0,
    extra = 1
  )

rsdatarep <- bind_rows(rsdatarep, extrarsdatarep) %>%
  arrange(lopnr, sos_outtime, extra) %>%
  mutate(sos_out_hosphf = factor(sos_out_hosphf, levels = 0:1, labels = c("No", "Yes")))

rm(patregrsdata)
gc()
