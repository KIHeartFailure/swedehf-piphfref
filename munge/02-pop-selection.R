# Inclusion/exclusion criteria --------------------------------------------------------

flow <- flow[1:8, ]

flow <- rbind(c("General inclusion/exclusion criteria", ""), flow)

flow <- rbind(flow, c("Project specific inclusion/exclusion criteria", ""))

rsdata <- rsdata410 %>%
  filter(!is.na(shf_ef_cat))
flow <- rbind(flow, c("Exclude posts with missing EF", nrow(rsdata)))

rsdata <- rsdata %>%
  filter(shf_ef_cat %in% c("HFrEF"))
flow <- rbind(flow, c("Include posts with EF < 40", nrow(rsdata)))

rsdata <- rsdata %>%
  filter(shf_indexdtm >= ymd("2005-12-01"))
flow <- rbind(flow, c("Exclude posts with index date < 2005-12-01 (start of NPDR 2005-07-01)", nrow(rsdata)))

rsdata <- rsdata %>%
  filter(sos_outtime_death > 14)
flow <- rbind(flow, c("Exclude posts with <= 14 days follow-up (in order to avoid immortal time bias due to prescriptions up untill 14 days after index)", nrow(rsdata)))

rsdata <- rsdata %>%
  group_by(lopnr) %>%
  arrange(shf_indexdtm) %>%
  slice(1) %>%
  ungroup()

flow <- rbind(flow, c("First post / patient", nrow(rsdata)))

rm(rsdata410)
gc()
