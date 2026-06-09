# Script : simuler_donnees.R
# Génération d'un jeu de données fictif pour le projet L2 Big Data

set.seed(2026) # Pour que les données soient identiques à chaque génération

n <- 5000 # Nombre de transactions à simuler

# 1. Génération des variables
dates <- seq(as.Date("2024-01-01"), as.Date("2025-12-31"), by="day")
date_vente <- sample(dates, n, replace = TRUE)

categories <- c("A", "B", "C")
categorie_vente <- sample(categories, n, replace = TRUE, prob = c(0.4, 0.35, 0.25))

# Association de produits par catégorie
produits_A <- c("Drap Coton", "Drap Satin", "Housse Couette")
produits_B <- c("Burnous Traditionnel", "Burnous Moderne")
produits_C <- c("Tissu Lin", "Tissu Soie", "Tissu Laine")

produit_vente <- sapply(categorie_vente, function(cat) {
  if(cat == "A") return(sample(produits_A, 1))
  if(cat == "B") return(sample(produits_B, 1))
  return(sample(produits_C, 1))
})

# Prix unitaires cohérents selon le produit
prix_unitaire <- sapply(produit_vente, function(prod) {
  if(prod %in% produits_A) return(round(runif(1, 20, 60), 2))
  if(prod %in% produits_B) return(round(runif(1, 80, 200), 2))
  return(round(runif(1, 10, 40), 2))
})

quantite_vente <- sample(1:10, n, replace = TRUE, prob = c(0.3, 0.25, 0.2, 0.1, 0.05, 0.04, 0.03, 0.01, 0.01, 0.01))
region_vente <- sample(c("Nord", "Sud", "Est", "Ouest"), n, replace = TRUE)
client_id_vente <- paste0("CL", sprintf("%04d", sample(1:800, n, replace = TRUE)))
promotion_vente <- sample(c("Oui", "Non"), n, replace = TRUE, prob = c(0.3, 0.7))

# 2. Création du data frame
ventes <- data.frame(
  date = date_vente,
  produit = produit_vente,
  categorie = categorie_vente,
  prix_unitaire = prix_unitaire,
  quantite = quantite_vente,
  region = region_vente,
  client_id = client_id_vente,
  promotion = promotion_vente,
  stringsAsFactors = FALSE
)

# 3. Sauvegarde au format CSV dans le répertoire du projet
write.csv(ventes, "ventes.csv", row.names = FALSE)
cat("Fichier 'ventes.csv' généré avec succès dans le dossier du projet !\n")
