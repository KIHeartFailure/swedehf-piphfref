# Creating variables for competing risk analysis in imputed dataset ------------

# keep org imp
imp.org <- imprsdata

# Convert to Long
long <- mice::complete(imprsdata, action = "long", include = TRUE)

## Create numeric variables needed for comp risk model
# pipsvars in fix-vars (no missing data)

for (i in seq_along(modvars)) {
  long <- create_crvar(long, modvars[i])
}

# Convert back to Mids
imput.short <- as.mids(long)
imprsdata <- imput.short

# Creating timedependent imputed data -------------------------------------

# merge long with timedependent data

longtimedep <- left_join(
  long %>%
    select(-pip_cat, -sos_outtime_death, -sos_out_deathhf),
  rsdatatimedep,
  by = "lopnr",
  relationship = "many-to-many"
)

# koll <- longtimedep %>%
#  select(lopnr, start_outtime, .imp, .id, idtime) %>%
#  arrange(lopnr, start_outtime, .imp)

# Convert back to Mids
imput.short <- as.mids(longtimedep, .id = "idtime")
imprsdatatimedep <- imput.short

# checks
datacheckorg <- mice::complete(imprsdata, 1) %>%
  arrange(lopnr) %>%
  as_tibble()
datacheck <- mice::complete(imprsdatatimedep, 1) %>%
  group_by(lopnr) %>%
  slice(n()) %>%
  ungroup() %>%
  select(-start_outtime, -stop_outtime) %>%
  select(!!!syms(names(datacheckorg))) %>%
  arrange(lopnr)

if (!identical(datacheckorg %>% select(-pip_cat), datacheck %>% select(-pip_cat))) stop("Imputed time dependent data and org not identical")

datacheck <- mice::complete(imprsdatatimedep, 1) %>%
  select(lopnr, pip_cat, start_outtime, stop_outtime) %>%
  arrange(lopnr, start_outtime) %>%
  as_tibble()
datacheckorg <- rsdatatimedep %>%
  select(lopnr, pip_cat, start_outtime, stop_outtime) %>%
  arrange(lopnr, start_outtime)

if (!identical(datacheckorg, datacheck)) stop("Imputed time dependent data and org time dep not identical")
