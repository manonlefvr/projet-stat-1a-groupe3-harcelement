rm(list = ls())
gc()

# Commencer à compter le temps d'exécution
start <- Sys.time()

source("~/work/projet-stat-1a-groupe3-harcelement/src/01_initialisation.R")
source("~/work/projet-stat-1a-groupe3-harcelement/src/02_import.R")
source("~/work/projet-stat-1a-groupe3-harcelement/src/03_dico.R")
source("~/work/projet-stat-1a-groupe3-harcelement/src/04_nettoyage.R")

# Objectif : trouver une variable qui sépare les personnes harcelées et les personnes non harcelées

##### BULLIED ##### 
summary(pisa_raw$BULLIED)
summary(pisa_ocde_raw$BULLIED)
summary(pisa_fr$BULLIED)

# Exploration du lien entre sexe et valeur de BULLIED
pisa_fr %>%
  group_by(sexe) %>%
  summarise(
    n = n(),
    n_valides = sum(!is.na(BULLIED)),
    BULLIED_moy = mean(BULLIED, na.rm = TRUE),
    BULLIED_min = min(BULLIED, na.rm = TRUE),
    BULLIED_max = max(BULLIED, na.rm = TRUE)
  )

# Traduction d'une situation BULLIED = 0 en réelle situation

# Variable FEELSAFE
# Variable SCHRISK

# Nettoyage
gc()

# Affichage du temps d'exécution
duree <- difftime(Sys.time(), start, units = "mins")
print(paste("tps d'exécution = ", format(round(duree))))