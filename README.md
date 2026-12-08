# Cahier

Application de prise de notes pour iPad, dans le navigateur : dossiers par matière, chapitres, pages lignées / quadrillées / pointillées / blanches, stylo sensible à la pression de l'Apple Pencil, surligneur, gomme, lasso, formes et zones de texte.

- Site : https://mkzdp.github.io/cahier/
- Sur iPad : ouvrir le site dans Safari, bouton Partager, puis « Sur l'écran d'accueil ».
- Comptes : chacun crée un compte (e-mail + mot de passe) et retrouve ses dossiers et pages sur tous ses appareils. Les notes sont aussi gardées sur l'appareil, donc l'app marche hors ligne et envoie les changements au retour d'Internet.
- Sans compte (« Continuer sans compte »), les notes restent seulement dans le navigateur de l'appareil.
- L'app marche aussi hors ligne après la première visite.

Tout le code est dans `index.html` ; `sw.js` gère le mode hors ligne.

## Sauvegarde en ligne (Supabase)

1. Créer un projet gratuit sur https://supabase.com.
2. Dans « SQL Editor », coller le contenu de `supabase.sql` et cliquer sur « Run ».
3. Dans « Authentication » > « Sign In / Providers » > « Email », désactiver « Confirm email » (le service d'e-mails gratuit de Supabase n'envoie pas d'e-mails aux élèves).
4. Coller l'adresse du projet et la clé publique (« Publishable key ») dans `const CLOUD={url:'',key:''}` en haut de la partie comptes de `index.html`.

La clé publique peut être visible : les règles de sécurité de `supabase.sql` font que chaque compte ne peut lire et modifier que ses propres notes. Ne jamais mettre la clé secrète (« secret » ou « service_role ») dans le site.
