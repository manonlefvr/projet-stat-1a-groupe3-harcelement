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
gc()

# Renommage des variables [appliqué qu'à la bdd FRANCE]
# Objectif : meilleure lisibilité
pisa_fr <- pisa_fr_raw %>% 
  mutate(
    sexe = case_when(
      ST004D01T == 1 ~ "F",
      ST004D01T == 2 ~ "H",
      TRUE ~ "O"
    )
  )