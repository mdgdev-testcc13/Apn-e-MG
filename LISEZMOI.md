# Apnée à sec : web app installable (PWA)

Fichiers : index.html (l'app), manifest.webmanifest (installation), sw.js (hors ligne), icons/.

## Mettre en ligne gratuitement (au choix)
- Netlify Drop : ouvrir https://app.netlify.com/drop et glisser le dossier `apnee-app`.
- GitHub Pages : déposer ces fichiers dans un dépôt, puis Settings → Pages → branche `main`.
- Cloudflare Pages ou Vercel : importer le dossier tel quel, sans build.

L'adresse doit être en HTTPS pour l'installation et le mode hors ligne.

## Installer sur le téléphone
- iPhone (Safari) : Partager → « Sur l'écran d'accueil ».
- Android (Chrome) : bouton « Installer » dans Réglages de l'app, ou menu ⋮ → « Installer l'application ».

## Mettre à jour
Modifier les fichiers puis changer `VERSION` dans sw.js pour que les téléphones récupèrent la nouvelle version.

## Activer les comptes (facultatif, environ 5 min)
Sans compte, l'app marche normalement et garde tout sur le téléphone. Avec un compte, la progression est sauvegardée en ligne et suit l'utilisateur sur tous ses appareils.

1. Créer un compte gratuit sur https://supabase.com, puis un nouveau projet.
2. Dans le projet : **SQL Editor** → coller tout le contenu de `supabase-setup.sql` → **Run**.
3. **Project Settings → API** (ou bouton « Connect ») : copier l'adresse du projet et la clé publique `anon` / `publishable` dans `config.js`.
   Ne jamais y mettre la clé `service_role` / `secret`.
4. **Authentication → URL Configuration** : mettre l'adresse de l'app en ligne (ex. `https://mon-apnee.netlify.app`) dans « Site URL » et dans « Redirect URLs ».
5. Remettre le dossier en ligne (glisser à nouveau sur Netlify Drop, ou pousser sur GitHub).

### Seulement vous et quelques invités
- **Authentication → Sign In / Providers** : désactiver « Allow new users to sign up ».
- **Authentication → Users → Invite user** : saisir l'e-mail de la personne. Elle reçoit un lien, arrive connectée dans l'app et choisit son mot de passe dans Réglages → Mon compte.
- Créez d'abord votre propre compte (ou invitez-vous) avant de fermer les inscriptions.

Chaque personne ne voit que ses propres données (règles de sécurité dans `supabase-setup.sql`).

### Bon à savoir
- Sur iPhone, les liens reçus par e-mail s'ouvrent dans Safari, pas dans l'app installée : confirmez votre e-mail, puis connectez-vous dans l'app avec votre e-mail et votre mot de passe.
- Hors connexion, les séances sont gardées sur le téléphone et envoyées au retour du réseau.
- Supabase met en pause les projets gratuits après une semaine sans aucune activité ; un clic sur « Restore » dans le tableau de bord les relance, sans perte de données.
