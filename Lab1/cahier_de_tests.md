# Cahier de Tests - Projet MongoDB avec Robot Framework

## Objectif
Ce cahier de tests présente les différents cas de test automatisés pour vérifier les opérations CRUD sur une base de données MongoDB à l'aide de Robot Framework.

---

## 1. Test de Lecture (Read)

### Cas de test 1.1 : Lire un produit existant par son titre
- **But** : Vérifier que le produit avec le titre `Test Jacket` est bien présent en base.
- **Précondition** : Le produit `Test Jacket` doit exister dans la collection.
- **Étapes** :
  1. Connexion à MongoDB
  2. Recherche du produit avec le titre `Test Jacket`
  3. Vérification que le résultat n'est pas vide
- **Résultat attendu** : Le document est retourné
- **Statut** : ✅ PASS

---

### Cas de test 1.2 : Lire un produit inexistant
- **But** : Vérifier que la recherche d’un produit inexistant retourne un résultat vide.
- **Précondition** : Aucun produit nommé `ProductThatDoesNotExist` ne doit exister.
- **Étapes** :
  1. Connexion à MongoDB
  2. Recherche du produit
  3. Vérification que le résultat est vide
- **Résultat attendu** : Aucun document trouvé
- **Statut** : ✅ PASS

---

## 2. Test de Mise à Jour (Update)

### Cas de test 2.1 : Mettre à jour un produit existant
- **But** : Vérifier que la mise à jour d'un produit existant est bien effectuée.
- **Précondition** : Le produit `Test Jacket` doit exister.
- **Étapes** :
  1. Connexion à MongoDB
  2. Mise à jour du champ `price` du produit `Test Jacket`
  3. Vérification que 1 document a été modifié
- **Résultat attendu** : Mise à jour réussie
- **Statut** : ✅ PASS

---

### Cas de test 2.2 : Mettre à jour un produit inexistant
- **But** : Vérifier qu’aucune mise à jour n’est effectuée sur un produit inexistant.
- **Précondition** : Le produit `NonExistingProduct` ne doit pas exister.
- **Étapes** :
  1. Connexion à MongoDB
  2. Tentative de mise à jour
  3. Vérification que 0 document est modifié
- **Résultat attendu** : Aucune modification
- **Statut** : ✅ PASS

---

## 3. Test de Suppression (Delete)

### Cas de test 3.1 : Supprimer un produit existant
- **But** : Vérifier qu’un produit existant est correctement supprimé.
- **Précondition** : Le produit `Test Jacket` doit exister.
- **Étapes** :
  1. Connexion à MongoDB
  2. Suppression du produit
  3. Vérification que 1 document a été supprimé
- **Résultat attendu** : Suppression réussie
- **Statut** : ✅ PASS

---

### Cas de test 3.2 : Supprimer un produit inexistant
- **But** : Vérifier qu’aucune suppression ne se produit si le produit n’existe pas.
- **Précondition** : Le produit `NonExistingProduct` ne doit pas exister.
- **Étapes** :
  1. Connexion à MongoDB
  2. Tentative de suppression
  3. Vérification que 0 document est supprimé
- **Résultat attendu** : Aucune suppression
- **Statut** : ✅ PASS

---

## Conclusion

Tous les cas de test automatisés ont été validés avec succès.  
La connexion à MongoDB, la lecture, la mise à jour et la suppression de documents fonctionnent correctement selon les spécifications.

