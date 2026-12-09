# Gardez le parc en mouvement — Semaine de la qualité 2026

Jeu HTML en un seul fichier, en français et en anglais, pour la Semaine mondiale de la qualité, du 9 au 13 novembre 2026,
sur le thème « Quality: Powering Performance ». Il reprend la vraie implantation du parc éolien en mer du Calvados :
64 éoliennes, 13 strings, l'OSS et les distances réelles.

Le jeu fonctionne de deux façons, avec le même fichier `index.html` :

- **Lien partagé + favori** : chacun joue depuis son PC, identifié par son compte EDF.
- **Stand** : le jeu tourne sur un PC, ouvert en local.

## 1. Lien partagé + favori (chacun sur son PC)

**Pourquoi un favori ?** Ouvert depuis un lien OneDrive ou SharePoint, un `.html` s'affiche dans un *aperçu isolé*
qui n'a le droit ni d'écrire ni de parler à SharePoint. Le favori charge le jeu **à l'intérieur de la vraie page
SharePoint**, avec le compte de la personne : le jeu sait qui joue et peut enregistrer son score.

**Mise en place (organisateur)**
1. `index.html` est dans le dossier **QualityWeek2026 du site d'équipe EDFRE_Offshore_COUrseulles**. Le lien de partage de ce dossier
   est réglé dans `CONFIG.sharepoint.lienDossier` (et le site dans `origine`) : le favori ouvre ce lien quand on clique
   en dehors du site, puis lit le chemin du dossier dans l'adresse de la page. Aucun chemin à saisir à la main.
2. Le sous-dossier **`donnees`** est créé par le premier joueur s'il n'existe pas (ou créez-le vous-même).
3. Les membres du site peuvent en général déjà modifier. Sinon, donnez le droit **« Peut modifier » sur `donnees`** :
   - **Recommandé : « Personnes spécifiques »** : ajoutez les collègues ou un groupe (l'équipe Teams, une liste de diffusion). L'accès est immédiat.
   - **Par lien** « Personnes d'EDF disposant du lien » + « Peut modifier » : SharePoint n'active l'accès qu'une fois que chacun a ouvert ce lien.
     Copiez-le dans le panneau organisateur (champ « Lien de partage… », bouton 🔓) : un joueur sans accès verra alors
     « 🔓 Activer mon accès », puis « Réessayer », et ses parties jouées entre-temps sont enregistrées.
4. Partagez le lien du dossier (ou de `index.html`).
5. **Déplacer le jeu** (autre dossier, autre site) : copiez `index.html` (et `donnees` pour garder les scores), puis déposez à côté
   un fichier **`lien-dossier.txt`** contenant le lien de partage du nouveau dossier (ou saisissez-le dans le panneau organisateur,
   bouton 📁 « Enregistrer le lien du dossier »). Rien à modifier dans le code : les favoris générés par le jeu et le bouton
   « Ouvrir le dossier » utilisent ce lien, l'adresse du site s'en déduit, et un joueur qui arrive avec un ancien favori voit
   « 📌 Le jeu a déménagé » avec le nouveau favori à glisser.
6. **Reprendre les scores de l'ancien dossier** (OneDrive personnel) : dans l'ancien `donnees`, sélectionnez les fichiers
   `joueur-….json` › **Copier vers** › le dossier `donnees` du site d'équipe. Les signatures ne dépendent pas de l'emplacement :
   ces scores (y compris ceux de l'ancien Sprint de 90 s) réapparaissent tels quels dans les classements.
7. Si une ancienne copie d'`index.html` traîne dans votre OneDrive personnel, supprimez-la : les anciens favoris tomberont alors
   sur une erreur, et chacun installera le nouveau favori.

**Pour jouer (participants)**
1. Ouvrir le lien partagé : l'aperçu affiche un **mode d'emploi** avec un gros bouton jaune « ⬆ Glissez-moi dans la barre des favoris ».
2. **Glisser ce bouton dans la barre des favoris** d'Edge (Ctrl+Maj+B pour l'afficher). Si le glisser ne marche pas,
   le mode d'emploi donne le code à coller dans un favori.
3. Ouvrir le dossier `QualityWeek2026` dans le navigateur, puis **cliquer sur le favori** : le jeu se lance,
   le nom est déjà rempli et les scores s'enregistrent.

**Sécurité de SharePoint.** SharePoint n'exécute que les scripts qui portent son jeton de sécurité. Le favori reprend ce jeton,
et sinon lance le jeu autrement. Si le jeu ne démarre pas, le favori affiche la raison exacte : envoyez-la, avec une capture de la console (F12).
Les polices Google sont bloquées par SharePoint : le jeu utilise alors les polices du système, sans gêne.
Cliqué en dehors du OneDrive (onglet vide, Teams, autre site), le favori **emmène d'abord dans le dossier QualityWeek2026** ;
un 2ᵉ clic, une fois dans le dossier, lance le jeu. L'écran d'installation propose aussi un bouton « 📁 Ouvrir le dossier QualityWeek2026 ».
L'adresse du OneDrive est réglée dans `CONFIG.sharepoint.origine`.
Quand le code du favori change (nouvelle version), il faut **refaire le glisser** du bouton jaune.
Si SharePoint bloque le jeu (ancien favori, ou simple aperçu), la page affiche d'elle-même un écran « Pour jouer, installez le favori ⭐ »
avec le bon bouton à glisser. Ce bouton et le lien du dossier sont recopiés dans `index.html` par `node outils/favori-statique.js index.html` :
relancez cette commande si vous changez `CONFIG.sharepoint.dossier` ou `origine`.

**Données et anti-triche**
- Chaque joueur écrit **uniquement son fichier** : `donnees/joueur-<adresse e-mail>.json` (ses parties, sa carrière, son temps de jeu).
- Les fichiers de scores sont **chiffrés** (AES-GCM) : on ne voit qu'une suite illisible (`QW26$…`), et la moindre retouche les rend
  inutilisables. Les anciens fichiers en clair restent lus et sont chiffrés au prochain enregistrement. Pour lire un fichier :
  le bouton « Télécharger les JSON » du panneau organisateur (en clair), ou `node outils/lire-scores.js joueur-….json`.
- Chaque fichier est aussi **signé**. Un fichier modifié à la main ne passe plus le contrôle : ses scores sont écartés des classements
  et apparaissent grisés avec ⚠ dans le panneau organisateur. Les scores impossibles (trop élevés, partie trop courte) sont écartés aussi.
- SharePoint garde l'historique des versions et l'auteur de chaque modification.
- Limite honnête : un développeur déterminé pourrait recalculer une signature. Pour un jeu interne, c'est largement suffisant.

## 2. Stand (le jeu tourne sur un PC)

Le jeu écrit des fichiers JSON à côté de lui, dans le dossier OneDrive synchronisé. Seul ce PC écrit dans ces fichiers :
les joueurs ne peuvent pas les modifier.

| Fichier | Rôle |
| --- | --- |
| `qualite2026-scores.json` | créé par le jeu : toutes les parties (nom, mode, score, temps de jeu…) |
| `qualite2026-carrieres.json` | créé par le jeu : les carrières, une par nom de joueur |

**Mise en route**

1. Placez `index.html` dans le dossier OneDrive synchronisé (par exemple `QualityWeek2026`).
2. Ouvrez-le avec **Edge** (ou Chrome) **depuis l'Explorateur Windows** : clic droit › Ouvrir avec › Microsoft Edge.
   Ne passez pas par l'aperçu du site OneDrive ou SharePoint : il interdit l'écriture de fichiers, et le jeu affiche alors un avertissement.
3. Ouvrez le panneau organisateur (5 clics sur le logo), cliquez sur **« 📁 Choisir le dossier des scores »**, sélectionnez ce même dossier,
   puis acceptez l'autorisation de modification. Les joueurs, eux, n'ont jamais de dossier à choisir.
4. Aux lancements suivants, le jeu retrouve le dossier tout seul. Edge peut redemander l'autorisation : dans le panneau organisateur,
   le bouton devient **« 🔌 Autoriser le dossier »**, un clic suffit. Si le poste interdit au navigateur de mémoriser le dossier, rechoisissez-le à chaque lancement.

- Tant que le dossier n'est pas relié, les scores sont gardés dans le navigateur. Ils sont versés dans les fichiers dès que le dossier est relié.
- OneDrive conserve l'historique des versions des fichiers : en cas d'erreur, on peut revenir en arrière.
- Firefox ne sait pas écrire de fichiers : utilisez Edge ou Chrome.

## Les deux façons de jouer

- **⚡ Sprint 3 min, pour tout le monde.** Une journée (6 h → 22 h) en 3 minutes (trois shifts d'une minute). Avant de jouer, une carte présente les règles en 20 secondes,
  puis un écran propose une des quatre animations (sans choix en 5 s, c'est le CTV qui appareille ; « Passer » lance la partie).
  **Pensé pour ceux qui ne jouent jamais** : pas de panne pendant les 10 premières secondes, et à la première partie (une fois par
  navigateur) un **guide pas à pas** : la première panne fige le jeu, tout s'assombrit sauf l'éolienne, une main montre où cliquer,
  puis « Choisis Réparer », « Le bateau y va tout seul », « Réparée, surveille-la » ; la même éolienne retombe ensuite et la pause
  « 2ᵉ défaut » fait découvrir la fiabilisation. Bouton « Passer le guide ».
  Les pannes sont bien visibles : halo orange (rouge si l'éolienne est arrêtée) qui pulse, grosse bulle, ondes au moment de la panne.
  On clique sur une éolienne orange et on choisit **Réparer** (rapide) ou **Fiabiliser** (plus long, mais le défaut ne revient presque plus : l'éolienne devient dorée).
  Au 1er défaut, on répare et on observe : la fiabilisation n'est possible qu'**à partir du 2ᵉ défaut** (la cause est alors confirmée).
  À ce moment, le jeu se met en pause une fois : « C'est la 2ᵉ fois que cette éolienne a un problème : il serait temps de la fiabiliser, tu ne penses pas ? »
  On n'a que **3 kits de fiabilisation** : impossible de tout fiabiliser, il faut garder les kits pour celles qui reviennent le plus (Pareto).
  Chaque défaut coûte **50 points** (coût de la non-qualité), détaillé en fin de partie.
  Il n'y a pas de pièces, de carburant ni de météo à gérer. Tous les joueurs d'une même journée ont le même vent, pour un classement équitable.
  Rythme posé, vérifié au bot : 11 à 18 défauts par partie, concentrés sur 5 éoliennes exposées ; fiabiliser les récidivistes rapporte
  environ 10 % de points de plus que courir d'une panne à l'autre.
  **Pour choisir « j'y vais ou pas ? »** : au survol d'une éolienne (et dans son menu), une info-bulle donne son état, les MW perdus
  avec le vent qu'il fait là-bas, l'urgence (🔴 / 🟠 / 🟢 « peut attendre »), le temps avant l'arrêt de sécurité et le trajet.
  L'énergie se voit filer le long des câbles vers l'OSS ; le bateau commente (« Aïe aïe aïe, erreur sur D04 ! », « Go la team ! »,
  « Hey les gars… café ? » quand personne ne donne d'ordre), glisse des blagues (« Pareto, c'est pas un footballeur ⚽ »)
  et chante des airs de marins traditionnels (« Il était un petit navire 🎵 », « Thunder… THUNDERSTRUCK ⚡ »), avec des jeux de mots (« On est bien câblés ! », « Ça va être raccord 🔌 »).
- **🧭 Carrière, pour ceux qui accrochent.** Des journées de 3 minutes, reprises avec son nom. Chaque soir, l'électricité vendue,
  moins les pièces, le carburant et les rotors remplacés, donne un budget pour améliorer le bateau à la base.
  Une mécanique s'ajoute chaque jour :
  - jour 1 : les pièces et la base ;
  - jour 2 : le **briefing du matin** (voir plus bas), le carburant, le brouillard et la houle ;
  - jour 3 : le dépôt de pièces de l'OSS et les dauphins ;
  - jour 4 : les grains (au-delà de 1,5 m de houle, transfert impossible) et le défaut du transformateur de l'OSS (−50 %) ;
  - jour 5 : les défauts de câble et les incendies.

**Le briefing du matin (Carrière, à partir du jour 2).** À 6 h, avant d'appareiller, la carte montre le journal d'hier
(badges « hier ×N » sur les éoliennes qui ont eu des défauts). On clique sur les éoliennes à fiabiliser, dans l'ordre de passage :
le trajet s'affiche en jaune, avec les kilomètres, le temps estimé et les pièces nécessaires. Puis on valide, et le bateau part sur ce plan.
Pendant la journée, la tournée restante reste tracée en pointillés.

**Les améliorations du bateau (Carrière)** : moteurs (vitesse), soute (pièces à bord), réservoir (carburant),
**techniciens à bord** (un technicien de plus par niveau, interventions plus courtes), radar météo, supervision SCADA,
et le **planificateur** : 8 puis 10 ordres dans la barre du bas, et le bouton « Optimiser le trajet » au briefing.

**Ce qu'on voit à l'écran**
- Le **vent** varie, avec des rafales et des accalmies, et la production suit la courbe de puissance des éoliennes : c'est une énergie intermittente.
- Une éolienne en défaut est d'abord **bridée à 40 %**. Négligée, elle passe en arrêt de sécurité, puis peut prendre feu et exploser.
  Si elle explose, toutes les éoliennes situées après elle sur le string sont coupées.
- Les **éoliennes fiabilisées sont dorées**. Des mouettes, des dauphins et un cargo animent la mer.
- En fin de partie, un vrai **diagramme de Pareto** : les défauts par éolienne, du plus fréquent au plus rare, la courbe cumulée et le seuil de 80 %.
  On y voit d'un coup d'œil que quelques éoliennes « plus exposées » font l'essentiel des défauts.
- À chaque **relève**, un compte rendu du shift s'affiche à côté du bilan : interventions du shift, récidives depuis le matin,
  coût de la non-qualité et préconisation de l'équipe pour le shift suivant.
- Après ce compte rendu, **📋 Planifier le shift** : jeu en pause, on remplit la barre d'ordres sur la carte (réparer les éoliennes
  en défaut, fiabiliser celles revenues 2 fois), avec les préconisations de l'équipe en rouge et le trajet affiché, puis on valide.
- Le Chef d'Équipe CTV estime le **carburant gaspillé** : la route réellement faite comparée à un enchaînement des éoliennes voisines
  (≈ 6 L/km), avec un exemple d'aller-retour inutile (« depuis E06, on est parti à A09 alors que C06 était à 2 km »).
- En fin de journée, le compte rendu de la réunion **s'affiche tout seul** (« Voir mes résultats ▶ » pour passer au score) ; le bouton **📋 Compte rendu** le rouvre : le Chef d'Équipe CTV dit ce qui a été réparé et fiabilisé,
  le Responsable Qualité interprète (« ça fait 3 fois qu'on la répare : il y a un vrai souci, il faut la fiabiliser au plus tôt demain »),
  le Superviseur SCADA donne le Pareto et le coût de la non-qualité, puis viennent les **préconisations de l'équipe** pour demain, point par point (au joueur de décider).
  En Carrière, ces priorités apparaissent au briefing du lendemain (badge rouge « priorité »).
- L'écran de fin remercie le joueur et propose **Pile Poil**, l'autre jeu du projet.

**L'accueil** est en fête : guirlande, confettis, ballons « Q » à éclater d'un clic, feux d'artifice (plus nombreux le jeudi 12 novembre).
L'onglet **Animations** propose quatre petits films : le CTV qui appareille ; « Réparer ou fiabiliser ? » (34 s, sur trois jours,
avec la courbe du coût de la non-qualité) ; « J'ai vu ça, je capitalise » (34 s : une Lessons Learnt créée dans WAVE, son circuit
Qualité, retrouvée et likée par un collègue, et trois défauts évités ailleurs) ; une journée au parc en accéléré jusqu'au feu d'artifice.

Le vocabulaire reste neutre vis-à-vis du constructeur : on parle de « défauts » et d'éoliennes « plus exposées » (houle, embruns),
jamais de matériel peu fiable. Pour retirer les incendies et les explosions, passez `incendies: false` dans `CONFIG`,
en haut du script : une éolienne négligée s'arrêtera alors simplement.

## Panneau organisateur

Sur l'accueil, **cliquez 5 fois rapidement sur le logo du parc** (en haut à gauche). Il n'y a pas de mot de passe.
On y trouve aussi le bouton **⭐ Favori à partager**, à glisser dans sa barre de favoris.

- **Parties** : date, nom, mode, score, temps de jeu. On peut corriger un nom ou un score, supprimer des lignes ou tout effacer.
- **Carrières** : jour atteint, énergie cumulée, budget, temps total. On peut supprimer des carrières.
- On peut aussi changer le dossier des scores et télécharger les deux fichiers JSON.

Toutes les modifications sont aussitôt écrites : dans les fichiers du dossier (stand) ou dans le fichier du joueur concerné (lien partagé).

## Réglages utiles (dans `index.html`, objet `CONFIG` et `PARAMS`)

- `dureeShift` : durée d'un shift (30 s en Sprint, 60 s en Carrière).
- `incendies` : `false` pour désactiver le feu et les explosions.
- `prixMWh`, `prixPiece`, `prixPlein`, `prixRemplacement`, `stockOSS` : l'économie de la Carrière.
- `PARAMS.risqueFragile` / `risqueNormal` : la fréquence des défauts. Actuellement, il y en a environ 15 à 25 par Sprint selon la façon de jouer.

L'équilibrage a été vérifié avec un bot qui joue des centaines de parties. Dans tous les modes,
fiabiliser les éoliennes qui reviennent souvent divise le nombre de défauts par deux environ par rapport à
« courir d'une panne à l'autre ». En Carrière, cela rapporte aussi nettement plus de budget.
