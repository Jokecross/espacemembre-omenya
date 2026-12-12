/* Les noms affichés partout dans l'espace membre. Un seul endroit à
   modifier quand l'offre ou l'outil changent de nom. */

export const MARQUE = "Omenya Academy"

// L'offre, telle qu'elle figure sur la page de vente : la Méthode Omenya,
// la boutique créée avec l'IA, le parcours guidé et l'appel de lancement.
export const OFFRE = 'Méthode Omenya · e-commerce + IA'

// La durée du parcours jour par jour. Elle sert dans les textes (« ton
// lancement en 7 jours »).
export const JOURS_PROGRAMME = 7

// Le parcours jour par jour : un jour 0 (l'appel de lancement), puis 7 jours.
// Le jour 1 s'ouvre à l'inscription, puis un jour de plus à chaque minuit chez
// l'élève. C'est la base qui compte les jours (workshop_jour, plafond 7) : ce
// nombre ne sert qu'à l'affichage des compteurs (« Jour 3 / 7 »).
export const JOURS_WORKSHOP = 7

// La plateforme IA partenaire qui crée et héberge la boutique. La page de
// vente ne la nomme pas (« une plateforme partenaire »).
// [À VALIDER avec le client : la nommer ici (Base44 ?) ou rester neutre].
// Écrit pour se lire dans une phrase : « colle ce prompt dans l'outil IA ».
export const OUTIL = "l'outil IA"

// Ce que l'élève construit pendant le parcours. Écrit pour se lire seul :
// « ta boutique prend forme ».
export const APP = 'ta boutique'

// Les lives de coaching : Omenya n'en annonce pas sur sa page. Gardé vide
// (le bloc n'est pas affiché). [À FOURNIR s'il y en a : lien et horaires].
export const LIVES = {
  jours: '',
  horaire: '', // [À FOURNIR : l'heure des lives, ex. « 19 h »]
  lien: '', // [À FOURNIR]
}

// L'accompagnement proposé dans l'espace membre, après le parcours.
// [À VALIDER avec le client : à quel moment et comment]. Aujourd'hui la
// carte apparaît quand tous les jours du parcours sont ouverts, ou quand
// tous les modules de la formule sont vus.
// Le texte se règle dans le back-office (onglet Accompagnement, table
// prochaines_etapes) ; ces valeurs ne servent que si la base n'a rien.
// Aucun prix, aucun chiffre de revenus, aucune promesse de gain.
export const ACCOMPAGNEMENT = {
  eyebrow: "Accompagnement · Omenya Academy",
  titre: "Passe à la suite avec Omenya Academy",
  texte: "[À FOURNIR : ce que contient l'accompagnement, en deux ou trois phrases]",
  bouton: "Découvrir l'accompagnement",
  lien: '', // [À FOURNIR]
}
