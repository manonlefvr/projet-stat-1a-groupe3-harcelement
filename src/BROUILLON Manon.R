rm(list = ls())
gc()

# Commencer à compter le temps d'exécution
start <- Sys.time()

source("~/work/projet-stat-1a-groupe3-harcelement/src/01_initialisation.R")
source("~/work/projet-stat-1a-groupe3-harcelement/src/02_import.R")
source("~/work/projet-stat-1a-groupe3-harcelement/src/03_dico.R")
source("~/work/projet-stat-1a-groupe3-harcelement/src/04_nettoyage.R")

##### Objectif: filtrer les variables, rendre la base plus lisible ##### 
# Méthode : catégoriser les variables par thématique large

# General
var_general <- c(
  # Language of student questionnaire
  "LANGTEST_QQQ",
  # Language of assessment
  "LANGTEST_COG",
  # Language of parent questionnaire
  "LANGTEST_PAQ",
  # Country took creative thinking option
  "Option_CT",
  # Country took well-being questionnaire option
  "Option_WBQ"
)

# Etudiant
var_student <- c(
  # International grade
  "ST001D01T",
  # Year of birth
  "ST003D03T",
  # Gender
  "ST004D01T",
  # National study programme
  "PROGN",
  # Grade relative to modal grade in country
  "GRADE",
  # Study programme level (ISCED 2011)
  "ISCEDP"
)

# Migration, language
var_migration <- c(
  # Country of birth: student
  "ST019AQ01T",
  # Country of birth: mother
  "ST019BQ01T",
  # Country of birth: father
  "ST019CQ01T",
  # Age at arrival in country of test
  "ST021Q01TA",
  # Language spoken at home
  "ST022Q01TA",
  # Parent: number of languages spoken well
  "PA166Q01HA",
  # Immigrant background
  "IMMIG",
  # Country of birth: student (national categories)
  "COBN_S",
  # Country of birth: mother (national categories)
  "COBN_M",
  # Country of birth: father (national categories)
  "COBN_F",
  # Language spoken at home (national categories)
  "LANGN"
)

# School
var_school <- c(
  # Time enrolled at this school
  "ST226Q01JA",
  # Grade repetition
  "REPEAT",
  # Missed school for more than 3 months
  "MISSSC",
  # Skipped classes or days of school
  "SKIPPING",
  # Arrived late for school (stricter definition)
  "TARDYSD"
)

# Family background
var_family_background <- c(
  # Number of siblings
  "ST230Q01JA",
  # Family's position on social scale now
  "ST259Q01JA",
  # Parent: annual household income
  "PA042Q01TA",
    # Mother's occupational status (ISEI)
  "BMMJ1",
  # Father's occupational status (ISEI)
  "BFMJ2",
  # Index: economic, social and cultural status
  "ESCS"
)

# School life
var_school_life <- c(
  # Teachers are respectful towards me
  "ST267Q01JA",
  # Teachers would be concerned if I were upset
  "ST267Q02JA",
  # Teachers would be excited to see me in 3 years
  "ST267Q03JA",
  # I feel intimidated by teachers
  "ST267Q04JA",
  # Teachers are really interested in how I am doing
  "ST267Q05JA",
  # Teachers are friendly towards me
  "ST267Q06JA",
  # Teachers are interested in students' well-being
  "ST267Q07JA",
  # Teachers are mean towards me
  "ST267Q08JA",
  # I feel like an outsider at school
  "ST034Q01TA",
  # I make friends easily at school
  "ST034Q02TA",
  # I feel like I belong at school
  "ST034Q03TA",
  # I feel awkward and out of place in my school
  "ST034Q04TA",
  # Other students seem to like me
  "ST034Q05TA",
  # I feel lonely at school
  "ST034Q06TA",
  # Past year: left out on purpose
  "ST038Q03NA",
  # Past year: made fun of
  "ST038Q04NA",
  # Past year: threatened by other students
  "ST038Q05NA",
  # Past year: belongings taken or destroyed
  "ST038Q06NA",
  # Past year: hit or pushed around
  "ST038Q07NA",
  # Past year: nasty rumours spread about me
  "ST038Q08NA",
  # Past year: in a physical fight at school
  "ST038Q09JA",
  # Past year: stayed home because felt unsafe
  "ST038Q10JA",
  # Past year: gave money because threatened
  "ST038Q11JA",
  # I feel safe on my way to school
  "ST265Q01JA",
  # I feel safe on my way home from school
  "ST265Q02JA",
  # I feel safe in my classrooms at school
  "ST265Q03JA",
  # I feel safe at other places at school
  "ST265Q04JA",
  # Past 4 weeks: school vandalised
  "ST266Q01JA",
  # Past 4 weeks: witnessed a fight with someone hurt
  "ST266Q02JA",
  # Past 4 weeks: saw gangs in school
  "ST266Q03JA",
  # Past 4 weeks: heard a student threaten another
  "ST266Q04JA",
  # Past 4 weeks: saw a student carrying a gun or knife
  "ST266Q05JA",
  # Index: quality of student-teacher relationships
  "RELATST",
  # Index: sense of belonging
  "BELONG",
  # Index: being bullied
  "BULLIED",
  # Index: feeling safe
  "FEELSAFE",
  # Index: school safety risks
  "SCHRISK"
)

# Social and emotional skills
var_socio_emotional <- c(
  # Index: perseverance (agreement)
  "PERSEVAGR",
  # Index: curiosity (agreement)
  "CURIOAGR",
  # Index: cooperation (agreement)
  "COOPAGR",
  # Index: empathy (agreement)
  "EMPATAGR",
  # Index: assertiveness (agreement)
  "ASSERAGR",
  # Index: stress resistance (agreement)
  "STRESAGR",
  # Index: emotional control (agreement)
  "EMOCOAGR",
  # Index: growth mindset
  "GROSAGR"
)

# Education and career expectations
var_expectations <- c(
  # I worry I am not prepared for life after school
  "ST324Q02JA",
   # I worry about lacking money for my plans after school
  "ST324Q07JA",
  # School has done little to prepare me for adult life
  "ST324Q10JA",
  # School has been a waste of time
  "ST324Q11JA",
  # School gave me confidence to make decisions
  "ST324Q12JA",
  # School taught me things useful in a job
  "ST324Q13JA",
  # I feel well-prepared for my path after school
  "ST324Q14JA"
)

# Learning during COVID-19
var_covid <- c(
  # COVID closure: I felt lonely
  "ST354Q01JA",
  # Index: school actions to sustain learning
  "SCHSUST",
  # Index: learning resources used during closure
  "LEARRES",
  # Index: problems with self-directed learning
  "PROBSELF",
  # Index: family support for self-directed learning
  "FAMSUPSL",
  # Index: feelings about learning at home
  "FEELLAH",
  # Index: self-directed learning self-efficacy
  "SDLEFF"
)

# Digital resources
var_digital <- c(
  # Availability and use of ICT at home
  "ICTAVHOM",
  # Index: frequency of ICT activity (weekday)
  "ICTWKDY",
  # Index: frequency of ICT activity (weekend)
  "ICTWKEND",
  # Index: views of regulated ICT use in school
  "ICTREG",
  # Index: practices regarding online information
  "ICTINFO",
  # Distress from online content and cyberbullying
  "ICTDISTR"
)

# Well-being and health
var_wellbeing <- c(
  # Body mass index (BMI)
  "STUBMI",
  # Index: body image
  "BODYIMA",
  # Index: social connection to parents
  "SOCONPA",
  # Index: life satisfaction across domains
  "LIFESAT",
  # Index: psychosomatic symptoms
  "PSYCHSYM",
  # Index: ease of communication about worries
  "SOCCON",
  # Index: experienced well-being (previous day)
  "EXPWB"
)

# Inequalities
var_inequalities <- c(
  # Gender
  "ST004D01T",
  # Home: own room
  "ST250Q01JA",
  # Home: computer for school work
  "ST250Q02JA",
  # Home: educational software or apps
  "ST250Q03JA",
  # Home: own smartphone with Internet
  "ST250Q04JA",
  # Home: Internet access (not smartphone)
  "ST250Q05JA",
  # Number of books at home
  "ST255Q01JA",
  # Did not eat for lack of money (past 30 days)
  "ST258Q01JA",
  # Family's position on social scale now
  "ST259Q01JA",
  # Expected position on social scale at age 30
  "ST259Q02JA",
  # Language spoken at home
  "ST022Q01TA",
  # Missed 3+ months because had to work to earn money
  "ST261Q07JA",
  # Missed 3+ months because could not pay school fees
  "ST261Q10JA",
  # I worry about lacking money for my plans after school
  "ST324Q07JA",
  # COVID closure, problem: access to a digital device
  "ST352Q01JA",
  # COVID closure, problem: Internet access
  "ST352Q02JA",
  # COVID closure, problem: access to school supplies
  "ST352Q03JA",
  # COVID closure, problem: finding a quiet place to study
  "ST352Q04JA",
  # Worries about family's money
  "WB164Q01HA",
  # Parent: annual household income
  "PA042Q01TA",
  # Immigrant background
  "IMMIG",
  # Highest parental occupational status (ISEI)
  "HISEI",
  # Index: ICT resources at home
  "ICTRES",
  # Index: home possessions
  "HOMEPOS",
  # Index: economic, social and cultural status
  "ESCS",
  # Index: parents' attitudes towards immigrants
  "ATTIMMP"
)

# Bullying
var_bullying <- c(
  # Past year: left out on purpose
  "ST038Q03NA",
  # Past year: made fun of
  "ST038Q04NA",
  # Past year: threatened by other students
  "ST038Q05NA",
  # Past year: belongings taken or destroyed
  "ST038Q06NA",
  # Past year: hit or pushed around
  "ST038Q07NA",
  # Past year: nasty rumours spread about me
  "ST038Q08NA",
  # Past year: in a physical fight at school
  "ST038Q09JA",
  # Past year: stayed home because felt unsafe
  "ST038Q10JA",
  # Past year: gave money because threatened
  "ST038Q11JA",
  # Upset by online experience: unkind or offensive messages
  "IC181Q03JA",
  # Index: being bullied
  "BULLIED",
  # Distress from online content and cyberbullying
  "ICTDISTR"
)

# Safety
var_safety <- c(
  # Index: feeling safe
  "FEELSAFE",
  # Index: school safety risks
  "SCHRISK"
)

# Bilan
var_utiles <- c(
  var_bullying,
  var_covid,
  var_digital,
  var_expectations,
  var_family_background,
  var_general,
  var_inequalities,
  var_migration,
  var_safety,
  var_school,
  var_school_life,
  var_socio_emotional,
  var_student,
  var_student,
  var_wellbeing
)

rm(var_bullying,
   var_covid,
   var_digital,
   var_expectations,
   var_family_background,
   var_general,
   var_inequalities,
   var_migration,
   var_safety,
   var_school,
   var_school_life,
   var_socio_emotional,
   var_student,
   var_student,
   var_wellbeing)

gc()


##### Filtrer données #####  
##### Renommage des variables [appliqué qu'à la bdd FRANCE] ##### 
# Objectif : meilleure lisibilité
pisa_fr <- pisa_fr_raw %>% 
  select(all_of(var_utiles)) %>% 
  mutate(
    sexe = case_when(
      ST004D01T == 1 ~ "F",
      ST004D01T == 2 ~ "H",
      TRUE ~ "O"
    )
  ) %>% 
  select(-ST004D01T)

# 118 variables : bcp mieux!

##### BULLIED ##### 
# summary(pisa_raw$BULLIED)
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
exemple <- pisa_fr %>% 
  filter(
    between(BULLIED,-0.1,0.1)
  )

# Variable FEELSAFE
# Variable SCHRISK

# Nettoyage
gc()

# Affichage du temps d'exécution
duree <- difftime(Sys.time(), start, units = "mins")
print(paste("tps d'exécution = ", format(round(duree))))

rm(start, duree)