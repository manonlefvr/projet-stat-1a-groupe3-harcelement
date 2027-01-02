rm(list = ls())
gc()

# Commencer à compter le temps d'exécution
start <- Sys.time()

source("~/work/projet-stat-1a-groupe3-harcelement/src/01_initialisation.R")
source("~/work/projet-stat-1a-groupe3-harcelement/src/02_import.R")
source("~/work/projet-stat-1a-groupe3-harcelement/src/03_dico.R")
source("~/work/projet-stat-1a-groupe3-harcelement/src/04_nettoyage.R")

##### BULLIED ##### 
summary(pisa_fr$BULLIED)

# Boxplot
pisa_fr %>% 
  # 310 NA
  filter(!is.na(BULLIED)) %>% 
  ggplot2::ggplot(aes(x = "", y = BULLIED)) + 
  geom_boxplot(fill = "cyan3", color = "black", alpha = 0.7, width = 0.4) + 
  labs(
    title = "Distribution de l'indice d'exposition au harcèlement",
    x = NULL,
    y = "Indice d'exposition au harcèlement (BULLIED)",
    caption = "Source : OCDE, PISA 2022. Périmètre : France"
  ) + 
  theme(
    plot.title = element_text(size = 10,
                              hjust = 0.5,
                              face = "bold"),
    plot.caption = element_text(hjust = 0,
                                face = "italic")
  )

# Traduction d'une situation BULLIED = 0 en réelle situation
min(abs(pisa_fr$BULLIED), na.rm = TRUE)

exemple <- pisa_fr %>% 
  filter(
    BULLIED == min(abs(pisa_fr$BULLIED), na.rm = TRUE)
  ) %>% 
  select(var_school_life)

# Exploration du lien entre sexe et valeur de BULLIED
pisa_fr %>%
  group_by(genre) %>%
  summarise(
    n = n(),
    n_valides = sum(!is.na(BULLIED)),
    BULLIED_moy = mean(BULLIED, na.rm = TRUE),
    BULLIED_min = min(BULLIED, na.rm = TRUE),
    BULLIED_max = max(BULLIED, na.rm = TRUE)
  )


##### Variable FEELSAFE #####
summary(pisa_fr$FEELSAFE)

# Boxplot
pisa_fr %>% 
  filter(!is.na(FEELSAFE)) %>% 
  ggplot2::ggplot(aes(x = "", y = FEELSAFE)) + 
  geom_boxplot(fill = "purple2", color = "black", alpha = 0.7, width = 0.4) + 
  labs(
    title = "Distribution de l'indice de sentiment de sécurité à l'école",
    x = NULL,
    y = "Indice de sentiment de sécurité à l'école (FEELSAFE)",
    caption = "Source : OCDE, PISA 2022. Périmètre : France"
  ) + 
  theme(
    plot.title = element_text(size = 10,
                              hjust = 0.5,
                              face = "bold"),
    plot.caption = element_text(hjust = 0,
                                face = "italic")
  )

# Variable SCHRISK

# Nettoyage
gc()

# Affichage du temps d'exécution
duree <- difftime(Sys.time(), start, units = "mins")
print(paste("tps d'exécution = ", format(round(duree))))

rm(start, duree)