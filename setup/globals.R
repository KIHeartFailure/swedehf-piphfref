# default is to use tidyverse functions
select <- dplyr::select
rename <- dplyr::rename
filter <- dplyr::filter
mutate <- dplyr::mutate
complete <- tidyr::complete

# used for calculation of ci
global_z05 <- qnorm(1 - 0.025)

shfdbpath <- "P:/k2_stat_heartfailure/Projects/20210525_shfdb4/dm/"
datadate <- "20220908"

cols <- RColorBrewer::brewer.pal(7, "Set1")

global_followup <- 3 * 365 + 14
global_followup_years <- 3

global_icdhf <- " I110| I130| I132| I255| I420| I423| I425| I426| I427| I428| I429| I43| I50| J81| K761| R570"

global_piplabs <- c("No PIPHFrEF", "1+ PIPHFrEF")
