# Réduction du périmètre aux pays de l'OCDE
pisa_ocde <- pisa_raw %>% 
  filter (
    OECD == 1
  )

# Réduction du périmètre à la France
pisa_fr <- pisa_ocde %>% 
  filter (
    CNT == "FRA"
  )