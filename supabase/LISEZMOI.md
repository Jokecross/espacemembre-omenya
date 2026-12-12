# Base de données

L'espace membre partage la base Supabase d'Omenya Academy avec la page de
vente (`~/Base44Omenya/Page de vente`) et le CRM (`~/Base44Omenya/CRM`).
Le projet Supabase n'existe pas encore : il se crée avec l'accord de Martin.

Dans Supabase → SQL Editor, dans cet ordre (les deux sont rejouables) :

    1. ~/Base44Omenya/CRM/supabase/INSTALLATION.sql       tout le schéma
    2. ~/Base44Omenya/Espace Membre/scripts/contenu-omenya.sql
                                                  les 7 modules, une leçon chacun,
                                                  les formules, les 7 jours
                                                  (titres et résumés, sans prompt),
                                                  la carte accompagnement (éteinte)

Le contrat entre la base et ce front : `~/Base44Omenya/CRM/docs/CONTRAT-BASE.md`
(s'il est repris du CRM ACE Club). Ce que l'espace attend de la base est listé
dans `A-COMPLETER.md`, section « À recouper avec le CRM ».
