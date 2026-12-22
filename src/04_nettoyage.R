# Réduction du périmètre à la France
pisa_fr <- pisa_raw %>% 
  filter (
    CNT == "FRA"
  )

# Nettoyage
rm(pisa_raw)
gc()