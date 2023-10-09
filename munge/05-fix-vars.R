# Cut outcomes at 3 years

rsdata <- cut_surv(rsdata, sos_out_deathcv, sos_outtime_death, global_followup * 365.25 + 14, cuttime = FALSE, censval = "No")
rsdata <- cut_surv(rsdata, sos_out_death, sos_outtime_death, global_followup * 365.25 + 14, cuttime = TRUE, censval = "No")

asnum <- function(x) {
  x <- if_else(x == "Yes", 1, 0)
}
rsdata <- rsdata %>%
  # PiPHFrEF
  mutate(
    npip = rowSums(across(metalm$Variable, asnum))
  ) %>%
  mutate(
    pip_cat = factor(if_else(npip == 0, 0, 1), levels = 0:1, labels = c("No PIPHFrEF", "1+ PIPHFrEF")),
    shf_indexyear_cat = case_when(
      shf_indexyear <= 2010 ~ "2005-2010",
      shf_indexyear <= 2015 ~ "2011-2015",
      shf_indexyear <= 2018 ~ "2016-2018",
      shf_indexyear <= 2021 ~ "2019-2021"
    ),

    # Outcomes
    # fix so time starts at 1 (moved forward 14 days)
    sos_outtime_death = sos_outtime_death - 14,
    sos_out_deathhf = factor(
      if_else(
        sos_out_death == "Yes" &
          str_detect(sos_deathcause, str_replace_all(global_icdhf, " ", "")),
        1, 0
      ),
      levels = 0:1, labels = c("No", "Yes")
    ),

    # comp risk outcomes
    sos_out_deathcv_cr = create_crevent(sos_out_deathcv, sos_out_death, eventvalues = c("Yes", "Yes")),
    sos_out_deathhf_cr = create_crevent(sos_out_deathhf, sos_out_death, eventvalues = c("Yes", "Yes")),
    sos_out_hosphf_cr = create_crevent(sos_out_hosphf, sos_out_death, eventvalues = c("Yes", "Yes"))
  ) %>%
  select(-shf_bmiimp, -shf_bmiimp_cat)

## Create numeric variables needed for comp risk model
rsdata <- create_crvar(rsdata, "pip_cat")

# income
inc <- rsdata %>%
  reframe(incsum = list(enframe(quantile(scb_dispincome,
    probs = c(0.33, 0.66),
    na.rm = TRUE
  ))), .by = shf_indexyear) %>%
  unnest(cols = c(incsum)) %>%
  pivot_wider(names_from = name, values_from = value)

rsdata <- left_join(
  rsdata,
  inc,
  by = "shf_indexyear"
) %>%
  mutate(
    scb_dispincome_cat = factor(
      case_when(
        scb_dispincome < `33%` ~ 1,
        scb_dispincome < `66%` ~ 2,
        scb_dispincome >= `66%` ~ 3
      ),
      levels = 1:3,
      labels = c("1st tertile within year", "2nd tertile within year", "3rd tertile within year")
    )
  ) %>%
  select(-`33%`, -`66%`)

# ntprobnp

nt <- rsdata %>%
  reframe(ntmed = list(enframe(quantile(shf_ntprobnp,
    probs = c(0.33, 0.66),
    na.rm = TRUE
  ))), .by = shf_ef_cat) %>%
  unnest(cols = c(ntmed)) %>%
  pivot_wider(names_from = name, values_from = value)

rsdata <- left_join(
  rsdata,
  nt,
  by = c("shf_ef_cat")
) %>%
  mutate(
    shf_ntprobnp_cat = factor(
      case_when(
        shf_ntprobnp < `33%` ~ 1,
        shf_ntprobnp < `66%` ~ 2,
        shf_ntprobnp >= `66%` ~ 3
      ),
      levels = 1:3,
      labels = c("1st tertile", "2nd tertile", "3rd tertile")
    )
  ) %>%
  select(-`33%`, -`66%`)

## Create numeric variables needed for comp risk model
rsdata <- create_crvar(rsdata, "pip_cat")
