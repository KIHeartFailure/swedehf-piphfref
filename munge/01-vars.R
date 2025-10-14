# Variables for baseline tables -----------------------------------------------

tabvars <- c(
  # demo
  "shf_indexyear_cat",
  "shf_sex",
  "shf_age",
  "shf_age_cat",

  # organizational
  "shf_location",
  "shf_followuphfunit",
  "shf_followuplocation_cat",

  # clinical factors and lab measurements
  "shf_durationhf",
  "shf_ef",
  "shf_nyha",
  "shf_nyha_cat",
  "shf_bmi",
  "shf_bmi_cat",
  "shf_bpsys",
  "shf_bpdia",
  "shf_map",
  "shf_map_cat",
  "shf_heartrate",
  "shf_heartrate_cat",
  "shf_gfrckdepi",
  "shf_gfrckdepi_cat",
  "shf_potassium",
  "shf_potassium_cat",
  "shf_hb",
  "shf_ntprobnp",
  "shf_ntprobnp_cat",

  # treatments
  "shf_rasiarni",
  "shf_mra",
  "shf_digoxin",
  "shf_diuretic",
  "shf_nitrate",
  "shf_asaantiplatelet",
  "shf_anticoagulantia",
  "shf_statin",
  "shf_bbl",
  "shf_device_cat",

  # pip treatments
  "npip",
  "prev_pip",
  "sos_lm_Itraconazole",
  "sos_lm_AmphotericinB",
  "sos_lm_Pregabalin",
  "sos_lm_Cyclosporine",
  "sos_lm_Verapamil",
  "sos_lm_Dronedarone",
  "sos_lm_Febuxostat",
  "sos_lm_Propranolol",
  "sos_lm_Pramipexol",
  "sos_lm_Lithium",
  "sos_lm_Alphablockers",
  "sos_lm_Class_I_III_AAD",
  "sos_lm_NSAIDs",
  "sos_lm_Systemicsteroids",
  "sos_lm_DPP4i",
  "sos_lm_Glitazones",
  "sos_lm_Macrolides",
  "sos_lm_Fluoroquinolones",
  "sos_lm_Decongestants",
  "sos_lm_Neuroleptics",
  "sos_lm_PDEIs",
  "sos_lm_TNFai",

  # comorbs
  "shf_smoke_cat",
  "shf_sos_com_diabetes",
  "shf_sos_com_hypertension",
  "shf_sos_com_ihd",
  "sos_com_pad",
  "sos_com_stroke",
  "shf_sos_com_af",
  "shf_anemia",
  "sos_com_valvular",
  "sos_com_liver",
  "sos_com_cancer3y",
  "sos_com_copd",
  "sos_com_depression",
  "sos_com_prostate_hyperplasia_hypertrophy",
  "sos_com_diabetic_neuropathy",
  "sos_com_neuropathic_pain",
  "sos_com_gout",
  "sos_com_musculoskeletal_pain",
  "sos_com_ra",
  "sos_com_ms",
  "sos_com_charlsonci",
  "sos_com_charlsonci_cat",

  # socec
  "scb_famtype",
  "scb_child",
  "scb_education",
  "scb_dispincome_cat",
  "shf_qol",
  "shf_qol_cat"
)

# Variables for models (imputation, log, cox reg) ----------------------------

tabvars_not_in_mod <- c(
  "shf_age",
  "shf_nyha",
  "shf_ef",
  "shf_bpsys",
  "shf_bpdia",
  "shf_map",
  "shf_heartrate",
  "shf_gfrckdepi",
  "shf_hb",
  "shf_ntprobnp",
  "shf_potassium",
  "shf_bmi",
  "sos_com_ms",
  "sos_com_charlsonci",
  "sos_com_charlsonci_cat",
  "npip",
  "prev_pip",
  "sos_lm_Itraconazole",
  "sos_lm_AmphotericinB",
  "sos_lm_Pregabalin",
  "sos_lm_Cyclosporine",
  "sos_lm_Verapamil",
  "sos_lm_Dronedarone",
  "sos_lm_Febuxostat",
  "sos_lm_Propranolol",
  "sos_lm_Pramipexol",
  "sos_lm_Lithium",
  "sos_lm_Alphablockers",
  "sos_lm_Class_I_III_AAD",
  "sos_lm_NSAIDs",
  "sos_lm_Systemicsteroids",
  "sos_lm_DPP4i",
  "sos_lm_Glitazones",
  "sos_lm_Macrolides",
  "sos_lm_Fluoroquinolones",
  "sos_lm_Decongestants",
  "sos_lm_Neuroleptics",
  "sos_lm_PDEIs",
  "sos_lm_TNFai",
  "shf_qol",
  "shf_qol_cat"
)

modvars <- tabvars[!(tabvars %in% tabvars_not_in_mod)]

stratavars <- "shf_location"

outvars <- tibble(
  var = c("sos_out_hosphf", "sos_out_nohosphf", "sos_out_deathhosphf", "sos_out_deathcvhosphf", "sos_out_deathhf", "sos_out_deathcv", "sos_out_death"),
  time = c("sos_outtime_hosphf", "sos_outtime_death", "sos_outtime_hosphf", "sos_outtime_hosphf", "sos_outtime_death", "sos_outtime_death", "sos_outtime_death"),
  shortname = c("HFH", "HFH", "HFH/ACD", "HFH/CVD", "HFD", "CVD", "ACD"),
  name = c("First HF hospitalization", "Total HF hospitalization", "Composite first HF hospitalization and all-cause death", "Composite first HF hospitalization and CV death", "HF death", "CV death", "All-cause death"),
  composite = c(F, F, T, T, F, F, F),
  rep = c(F, T, F, F, F, F, F),
  primary = c(F, F, F, F, T, F, F),
  order = c(6, 7, 4, 5, 1, 2, 3)
) %>%
  arrange(order)

pipvars <- tibble(
  name = c(
    "Itraconazole", "AmphotericinB", "Pregabalin", "Cyclosporine", "Verapamil",
    "Dronedarone", "Febuxostat", "Propranolol", "Pramipexol", "Lithium",
    "Alphablockers", "Class_I_III_AAD", "NSAIDs",
    "Systemicsteroids", "DPP4i", "Glitazones", "Macrolides",
    "Fluoroquinolones", "Decongestants", "Neuroleptics", "PDEIs", "TNFai"
  ),
  label = c(
    "Itraconazole", "Amphotericin B", "Pregabalin", "Cyclosporine", "Verapamil",
    "Dronedarone", "Febuxostat", "Propranolol", "Pramipexol", "Lithium",
    "Alphablockers", "Class I & III AAD", "NSAIDs",
    "Systemic steroids", "DPP4i", "Glitazones", "Macrolides",
    "Fluoroquinolones", "Decongestants", "Neuroleptics", "PDEIs", "TNF-a inhibitors"
  ),
  atc = c(
    "J02AC02", "J02AA01", "N03AX16", "L04AD01", "C08DA01", "C01BD07", "M04AA03",
    "C07AA05", "N04BC05", "N05AN01", "C02CA", "C01B", "M01A",
    "H02", "A10BH", "A10BG", "J01F", "J01MA", "R01AA", "N05", "C01CE", "L04AB"
  )
) %>%
  mutate(
    order = 1:n(),
    var = paste0("sos_lm_", name),
    ex1 = name %in% c("Neuroleptics"),
    ex2 = name %in% c("Neuroleptics", "Systemicsteroids")
  )


metavars <- bind_rows(
  metavars,
  tibble(
    variable = c(
      "sos_com_prostate_hyperplasia_hypertrophy",
      "sos_com_diabetic_neuropathy",
      "sos_com_neuropathic_pain",
      "sos_com_gout",
      "sos_com_musculoskeletal_pain",
      "sos_com_ra",
      "sos_com_ms"
    ),
    label = c(
      "Prostate hyperplasia",
      "Diabetic neuropathy",
      "Neuropathic pain",
      "Gout",
      "Musculoskeletal pain",
      "Rheumatoid arthritis",
      "Multiple sclerosis"
    )
  )
)
