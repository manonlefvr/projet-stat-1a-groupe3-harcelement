# Réduction du périmètre aux pays de l'OCDE
pisa_ocde_raw <- pisa_raw %>% 
  filter (
    OECD == 1
  )

# Réduction du périmètre à la France
pisa_fr_raw <- pisa_ocde_raw %>% 
  filter (
    CNT == "FRA"
  )

# Nettoyage
rm(pisa_raw)
gc()