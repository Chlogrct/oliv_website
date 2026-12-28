# oliv_website

Site personnel publié avec GitHub Pages : https://chlogrct.github.io/oliv_website/

Tout se modifie directement sur github.com, sans rien installer. On peut aussi [voir le site sur son ordinateur](#voir-le-site-sur-son-ordinateur-avec-vs-code-facultatif) avant de publier.

## Modifier un texte

1. Sur github.com, cliquer sur le fichier de la page (voir le tableau ci-dessous).
2. Cliquer sur l'icône crayon (« Edit this file »).
3. Remplacer le texte entre crochets `[...]` par le vrai contenu (en enlevant les crochets).
4. Cliquer sur « Commit changes ».
5. Le site est à jour 1 à 2 minutes après.

| Ce que je veux changer | Fichier |
|---|---|
| Prénom, nom, poste, labo, email, photo, liens HAL/ORCID | `_config.yml` |
| Texte de présentation et actualités de l'accueil | `index.md` |
| Axes et projets de recherche | `recherche.md` |
| Postes, diplômes | `parcours.md` |
| Publications | `publications.md` |
| Cours | `enseignement.md` |
| Polices et couleurs du site | `assets/style.css` (bloc « CHARTE GRAPHIQUE » en haut) |

## Changer la photo

1. Ouvrir le dossier `images`, cliquer sur « Add file » puis « Upload files » et déposer la photo (ex : `photo.jpg`).
2. Dans `_config.yml`, remplacer `photo: "images/photo.svg"` par `photo: "images/photo.jpg"`.

## Ajouter une publication avec un PDF

1. Ouvrir le dossier `pdfs`, « Add file » puis « Upload files », déposer le PDF.
   Conseil : un nom simple sans espaces ni accents, ex : `dupont-2026-revue.pdf`.
2. Dans `publications.md`, copier une ligne qui commence par `-`, la coller en haut de la bonne rubrique, et écrire à la fin : `[PDF](pdfs/dupont-2026-revue.pdf)`

## Petit mémo Markdown

| J'écris | Ça donne |
|---|---|
| `## Titre` | un titre de section |
| `- texte` | un élément de liste |
| `**texte**` | **gras** |
| `*texte*` | *italique* |
| `[texte](https://adresse)` | un lien |

Une ligne vide sépare deux paragraphes.

## Ajouter une page au menu

1. Créer un fichier, par exemple `colloques.md`, qui commence par :

   ```
   ---
   layout: default
   title: Colloques
   ---
   ```

2. Dans `_config.yml`, section `menu`, ajouter :

   ```
     - titre: "Colloques"
       lien: "colloques.html"
   ```

## Voir le site sur son ordinateur avec VS Code (facultatif)

Pratique pour essayer des changements avant de les mettre en ligne. Il faut Windows, une connexion internet et deux logiciels gratuits (garder les options proposées par défaut à l'installation) :

- [VS Code](https://code.visualstudio.com), pour modifier les fichiers
- [Git](https://git-scm.com/download/win), pour récupérer le site et publier les changements

Si VS Code était ouvert pendant l'installation de Git, le fermer et le rouvrir.

**1. Cloner le dépôt dans VS Code** (la première fois seulement)

1. Sur la [page du dépôt GitHub](https://github.com/Chlogrct/oliv_website), cliquer sur le bouton vert « Code », onglet « Local », puis « HTTPS », et cliquer sur l'icône de copie à droite de l'adresse :

   ```
   https://github.com/Chlogrct/oliv_website.git
   ```

2. Dans VS Code, appuyer sur Ctrl + Maj + P, taper `Git: Clone` et appuyer sur Entrée.
3. Coller l'adresse et appuyer sur Entrée.
4. Choisir le dossier où ranger le site (ex : Documents).
5. Quand VS Code propose d'ouvrir le dépôt cloné, cliquer sur « Ouvrir ». S'il demande si l'on fait confiance aux auteurs, répondre oui.

Les fois suivantes : menu « Fichier », « Ouvrir le dossier », choisir `oliv_website`. Puis Ctrl + Maj + P, `Git: Pull`, pour récupérer les dernières modifications faites en ligne.

**2. Lancer le site en local**

1. Menu « Terminal », « Nouveau terminal ». Un panneau s'ouvre en bas.
2. Y coller cette ligne et appuyer sur Entrée :

   ```
   powershell -ExecutionPolicy Bypass -File apercu/apercu.ps1
   ```

3. Le site s'ouvre dans le navigateur. Sinon, ouvrir l'adresse affichée dans le terminal (en général http://localhost:4000).

**3. Modifier et regarder**

1. Dans VS Code, ouvrir un fichier (ex : `index.md`), le modifier et enregistrer (Ctrl + S).
2. Dans le navigateur, appuyer sur F5 : la modification apparaît.
3. Pour arrêter : cliquer dans le terminal et faire Ctrl + C.

**4. Mettre les changements en ligne**

L'aperçu ne publie rien. Quand le résultat convient :

1. Dans VS Code, cliquer sur l'icône « Contrôle de code source » à gauche (Ctrl + Maj + G). Les fichiers modifiés sont listés.
2. Écrire un court message (ex : « Ajout d'une publication ») et cliquer sur « Commit » (ou « Validation »). Si VS Code propose d'indexer tous les changements, répondre oui.
3. Cliquer sur « Synchroniser les modifications ». La première fois, une fenêtre demande de se connecter à GitHub : il faut un compte qui a le droit de modifier le dépôt.
4. Le site est à jour 1 à 2 minutes après.

Si ça ne marche pas :

| Problème | Solution |
|---|---|
| VS Code ne trouve pas `Git: Clone` ou dit que Git est introuvable | Installer Git (lien plus haut), puis fermer et rouvrir VS Code. |
| Au premier commit, Git demande `user.name` et `user.email` | Dans le terminal, lancer `git config --global user.name "Prénom Nom"` puis `git config --global user.email "adresse@exemple.fr"`, avec ses informations (elles seront visibles publiquement sur GitHub). |
| Le terminal dit que `apercu/apercu.ps1` n'existe pas | Le mauvais dossier est ouvert dans VS Code : menu « Fichier », « Ouvrir le dossier », et choisir `oliv_website`. |
| « Erreur dans _config.yml » dans le navigateur | Un guillemet a été oublié dans `_config.yml`. |
| La page ne s'affiche plus | Le terminal a été fermé : relancer l'étape 2. |

L'aperçu est très proche du site en ligne, à de petits détails de typographie près.

## En cas de problème

Si le site ne se met plus à jour après une modification, c'est souvent un guillemet oublié dans `_config.yml`. L'onglet « Actions » du dépôt GitHub montre en rouge la modification qui a échoué : il suffit de la corriger.
