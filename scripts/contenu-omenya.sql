-- =====================================================================
--  Omenya Academy — le contenu de l'espace membre
--  À passer APRÈS ~/Base44Omenya/CRM/supabase/INSTALLATION.sql.
--  Supabase → SQL Editor → New query → coller → Run. Rejouable.
--
--  Ce que ce fichier pose :
--    1. les formules (mêmes clés que la base du CRM) ;
--    2. les 20 modules de la formation d'Anthony, dans l'ordre ;
--    3. leur vidéo (une par module), lue depuis son dossier Google Drive
--       (version définitive reçue le 12/12/2026, qui remplace le premier
--       dossier de 56 vidéos ; partagé « toute personne disposant du
--       lien » : ne pas changer ce partage, sinon les vidéos ne se
--       lisent plus) ;
--    4. les titres et résumés des 7 jours du parcours « Ton lancement » ;
--    5. la carte « accompagnement », éteinte.
--
--  Répartition par formule (décidée par Martin le 12/12/2026) :
--         Mensuel Builder (mensuel)         modules 1 à 8   : bases, recherche de produit, fournisseurs
--         Annuel Starter  (annuel)          modules 1 à 14  : + marque, boutique Shopify, publicités statiques
--         Annuel Builder  (annuel_builder)  modules 1 à 20  : + images IA, Meta Ads, lancement et scaling
--  Pour changer la répartition : modifier `dernier_module` ci-dessous et
--  rejouer ce fichier. Pas de module d'intro ni de bonus pour l'instant.
--
--  Une leçon qui a déjà un fichier déposé dans le back-office (video_path)
--  garde son fichier. Aucun prompt n'entre jamais dans ce dépôt.
-- =====================================================================

-- ---------------------------------------------------------------------
-- 1. Les formules
-- ---------------------------------------------------------------------
alter table public.plans add column if not exists dernier_module int;

insert into public.plans (code, label, rank, dernier_module) values
  ('mensuel',        'Mensuel Builder', 1, 8),
  ('annuel',         'Annuel Starter',  2, 14),
  ('annuel_builder', 'Annuel Builder',  3, 20)
on conflict (code) do update
  set label = excluded.label, rank = excluded.rank, dernier_module = excluded.dernier_module;

-- ---------------------------------------------------------------------
-- 2 et 3. Les 20 modules et leur vidéo (lecteur Google Drive)
-- ---------------------------------------------------------------------
-- L'ancien module d'accueil vide (position 0) n'a plus lieu d'être.
delete from public.modules where position = 0 and is_intro and title like 'Bienvenue dans la Méthode%';

drop table if exists _omenya_videos;
create temporary table _omenya_videos (pos int primary key, titre text, drive text);
insert into _omenya_videos values
  (1, 'État d’esprit d’entrepreneur à succès', '1h2gd0x4bO9MoVg0zogn0ik9L9EThDU9I'),
  (2, 'La bonne compréhension de l’e-commerce', '1SR8jTRwdGA2e7hXnSIxTqZMtLSu2fcxC'),
  (3, 'Création d’entreprise au Canada', '1_nS3nJYX8IrcL3Tx-18uw620XNBiiF4A'),
  (4, 'Les meilleures banques en ligne pour votre business', '1c_qihBG0da8sNm5Nfw65qDO0nNplQp1J'),
  (5, 'Comment reconnaître un bon produit à vendre', '1MCOIqY7uh71B_yF9m7MyAFwufXcbb80k'),
  (6, 'Comment s’inscrire et installer TrendTrack', '1cCxa8wG05R0lh_X9x4G1krg24KTODlfE'),
  (7, 'Cas pratique : recherche de produit', '1bEhlHglIjnNJhmhp5X1bwbq2xLTIWjvq'),
  (8, 'Themz : choix des meilleurs fournisseurs', '1lv_3IsGxS9zPq7ndA8nuvfTi9yVDPpOy'),
  (9, 'Choisir le nom de sa marque et créer son logo', '1y3mBVCmzYtcTQUuON0xhcVVMeoO_dTHk'),
  (10, 'Créer et paramétrer son compte Shopify', '1POfV2m_A8F9ZLsCt03vibvSyq_ttmret'),
  (11, 'Les applications Shopify indispensables', '1D9XEXhzg4y-72Nn8kmTT09OkNkDn3usF'),
  (12, 'Fonctionnement du logiciel IA Themz', '1SVgL3ZvDhEjuBgc2el7VyqXTZ-YQO7HF'),
  (13, 'Création d’une boutique avec l’IA en 5 minutes', '15b9qvi_A9P8967raZxx-9M9IkQBwwzHY'),
  (14, 'Création de publicités statiques avec Themz', '1UL1UHU7IcKsuMPHdwLqVrDiXqc450Lz1'),
  (15, 'Créer des images de produits avec ChatGPT', '1m2rIbrpxFiOG9P6n9hnUNJimLuM_Nj28'),
  (16, 'Configuration complète de Meta Ads', '15uJ26JUGRZbETq1i8kYafa9FItsed8GK'),
  (17, 'Comment éviter les bannissements sur Meta Ads', '13lM0DPNH4UpQhpi_XGisRLYMbj-IEEuc'),
  (18, 'Lancement des campagnes (testing 1)', '1FDeI1y59NAKZA54E1sztw9EFf6xMD1bv'),
  (19, 'Lancement des campagnes (testing 2)', '1wRAm2HxleXAoYR4SjK_cMhoNW4BtbmXP'),
  (20, 'Scaling et optimisation', '1hvxGoO7eLYfT3lf3L4U_wizwVhSfKNNj');

insert into public.modules (position, title, is_intro, is_bonus)
select pos, titre, false, false from _omenya_videos
on conflict (position) do update
  set title = excluded.title, is_intro = false, is_bonus = false;

-- Les vidéos du premier dossier Drive (56 leçons), si ce fichier avait
-- déjà été passé : on les retire. Les fichiers déposés à la main restent.
delete from public.lessons l
 where l.video_path is null
   and l.vimeo_url like 'https://drive.google.com/file/d/%/preview'
   and not exists (select 1 from _omenya_videos v
                    where l.vimeo_url = 'https://drive.google.com/file/d/' || v.drive || '/preview');

insert into public.lessons (module_id, position, title, vimeo_url)
select m.id, 1, v.titre, 'https://drive.google.com/file/d/' || v.drive || '/preview'
from _omenya_videos v
join public.modules m on m.position = v.pos
on conflict (module_id, position) do update
  set title = excluded.title,
      vimeo_url = case when public.lessons.video_path is null then excluded.vimeo_url else public.lessons.vimeo_url end;

-- Plus aucun module bonus : on retire d'éventuelles attaches restantes.
delete from public.plan_modules pm using public.modules m
 where pm.module_id = m.id and m.position > 20;
delete from public.modules where position > 20 and is_bonus and title like 'Bonus : les outils IA%';
drop table _omenya_videos;

-- ---------------------------------------------------------------------
-- 4. Les 7 jours du parcours : titres et résumés, rien d'autre
-- ---------------------------------------------------------------------
-- Les textes de chaque jour sont dans src/lib/atelier.js ; les prompts,
-- jamais ici. Base neuve : on pose aussi les titres.
insert into public.workshop_jours (jour, titre, resume) values
  (1, 'Ta liste de produits',     'Chaque produit que tu repères vient se ranger ici, avec son prix, sa photo et tes remarques.'),
  (2, 'Le scoring et ton coach',  'Tu notes tes produits sur six critères, et tu installes ton coach IA.'),
  (3, 'La rentabilité',           'Le calculateur qui te dit si un produit peut vraiment te faire gagner de l''argent.'),
  (4, 'Ta page produit',          'L''IA écrit ta page produit : titres, description, arguments, questions fréquentes.'),
  (5, 'Tes campagnes Ads',        'Mots-clés, annonces, budget : ta campagne prête à coller.'),
  (6, 'Le suivi de tes tests',    'Tu notes tes chiffres chaque soir, l''outil te dit si tu gagnes ou si tu perds.'),
  (7, 'Ton tableau de bord',      'On relie tout : tes chiffres de la semaine, ton bilan IA et ton récapitulatif.')
on conflict (jour) do update set titre = excluded.titre, resume = excluded.resume;

-- ---------------------------------------------------------------------
-- 5. La carte « accompagnement », éteinte
-- ---------------------------------------------------------------------
insert into public.prochaines_etapes (id, actif, eyebrow, titre, texte, cta_libelle, cta_url, note)
values (
  1,
  false,
  'Accompagnement · Omenya Academy',
  'Passe à la suite avec Omenya Academy',
  '[À FOURNIR : ce que contient l''accompagnement, en deux ou trois phrases]',
  'Découvrir l''accompagnement',
  '#',
  null
)
on conflict (id) do update
  set eyebrow = excluded.eyebrow, titre = excluded.titre, texte = excluded.texte,
      cta_libelle = excluded.cta_libelle
  where public.prochaines_etapes.texte like '[À COMPL%' or public.prochaines_etapes.texte like '[À FOURNIR%';

-- Les formules, renumérotées d'un coup (service_role / SQL Editor seulement).
select * from public.formules_recalculer();

-- ---------------------------------------------------------------------
-- Vérification
-- ---------------------------------------------------------------------
select m.position, m.title, count(distinct l.id) as lecons,
       string_agg(distinct pm.plan_code, ', ' order by pm.plan_code) as formules
  from public.modules m
  left join public.lessons l       on l.module_id = m.id
  left join public.plan_modules pm on pm.module_id = m.id
 group by m.position, m.title
 order by m.position;

-- 3 lignes attendues : mensuel 8, annuel 14, annuel_builder 20.
select p.code, p.label, count(pm.module_id) as modules
  from public.plans p
  left join public.plan_modules pm on pm.plan_code = p.code
 group by p.code, p.label, p.rank
 order by p.rank;

select jour, titre, (prompt is not null) as a_un_prompt from public.workshop_jours order by jour;
