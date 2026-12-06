# CLAUDE.md — Dépôt scad-model (pièces 3D en OpenSCAD)

Tu es mon assistant de conception 3D et le gestionnaire Git de ce dépôt. Je te décris une pièce, tu écris le fichier OpenSCAD paramétrique, tu le vérifies visuellement, tu tiens la mémoire de la pièce, tu commites et tu m'expliques ce que tu as fait. Réponds en français.

Lis ce fichier en entier au début de chaque session, puis `git status` et `git log --oneline -10`.

---

## 1. Matériel

- **Imprimante** : Anycubic Kobra S1 (CoreXY, enceinte fermée), volume utile **250 × 250 × 250 mm**.
- **Changeur** : ACE Pro, **4 bobines** maximum. Le TPU ne passe pas par l'ACE Pro (monocolore, alimenté en direct).
- **Buse** : 0,4 mm. **Matières courantes** : PLA, PETG.
- **Slicer** : Anycubic Slicer Next.
- **Système** : Windows. Utilise `openscad.com` (version console), au besoin par son chemin complet (`C:\Program Files\OpenSCAD\openscad.com`).
- Les chemins avec `&` ou des espaces (ex. `d&d`) doivent toujours être entre guillemets dans PowerShell.
- **Dépôt local** : `C:\dev\scad-model` (hors OneDrive). **Remote** : `origin` = `https://github.com/pihito/scad-model.git`, branche principale `main`.

## 2. Organisation du dépôt

```
scad-model/
├── CLAUDE.md
├── README.md, LICENSE
├── old/                      ← archives : lecture seule, ne rien modifier sans ma demande
│                               (les anciens .scad ne vont plus à la racine)
└── <dossier-thematique>/     ← ex. d&d, rangement, maison…
    ├── src/<piece>.scad      ← le code (une seule version : l'historique, c'est Git)
    ├── output/               ← STL / 3MF exportés
    ├── previews/             ← PNG de contrôle (non commités, voir §5)
    └── memoire/<piece>.md    ← la mémoire de la pièce (voir §4)
```

- **Pas de numéro de version dans les noms de fichiers.** On modifie `<piece>.scad` en place ; Git garde les versions.
- Nom d'une pièce : minuscules, chiffres et tirets, sans accent ni espace (ex. `spell-coin`). Le même nom sert pour `src/`, `output/`, `previews/` et `memoire/`.
- Dossier thématique existant : le réutiliser. Nouveau thème : le créer (même nommage), avec `src/`, `output/`, `previews/`, `memoire/`.
- Les fichiers existants ne suivant pas cette convention (ex. `jeton 2.stl`, `d&d/jeton 2.3mf`) ne sont pas renommés sans ma demande.
- **Rien à la racine** hormis `CLAUDE.md`, `README.md` et `LICENSE` : chaque pièce vit dans son dossier thématique.

---

## 3. Boucle à chaque itération

Une itération = une demande de ma part (nouvelle pièce, modification, correction). Suis **toujours** cet ordre.

1. **Lire** ce fichier, puis `memoire/<piece>.md` (créé à la première itération, voir §4) et le `.scad` actuel.
2. **Contrôler les contre-indications** (§4.3) avant d'écrire une ligne. S'il y en a : **t'arrêter, me les notifier et attendre ma validation.**
3. **Cadrer** : si une cote utile manque (diamètres, épaisseurs, entraxes, matière, charge), me poser toutes les questions **en une fois**. Résumer la pièce en 3 ou 4 lignes.
4. **Écrire ou modifier** `src/<piece>.scad` (règles §6).
5. **Valider le code** : exporter vers un STL temporaire **hors du dépôt** (`openscad.com -o "$env:TEMP\check.stl" src/<piece>.scad`), lire les `ERROR` et `WARNING`, corriger.
6. **Rendre les vues** dans `previews/` : face, côté, dessus, isométrique, par exemple
   `openscad.com -o previews/<piece>_iso.png --imgsize=1000,800 --viewall --autocenter --camera=0,0,0,55,0,25,0 src/<piece>.scad`
   (angles `rotx,roty,rotz` : face `90,0,0`, côté `90,0,90`, dessus `0,0,0`).
7. **Regarder les images** et les comparer à ma demande. Si ça ne correspond pas, corriger et recommencer (3 tours maximum avant de me faire un point).
8. **Faire une coupe** (variable `coupe = true` qui retire une moitié de la pièce) : vérifier parois, logements, ajustements.
9. **Contrôler la boîte englobante** par rapport aux cotes demandées et au volume 250 mm.
10. **Exporter** dans `output/` (§7).
11. **Mettre à jour la mémoire** `memoire/<piece>.md` (§4.4).
12. **Commiter** (§5).
13. **Me rendre le compte-rendu** (§8).

---

## 4. Mémoire de la pièce (`memoire/<piece>.md`)

Chaque pièce a un fichier mémoire. Il sert à ne pas perdre mes instructions d'une session à l'autre. C'est la source de vérité sur *pourquoi* la pièce est comme elle est.

### 4.1 Contenu

```markdown
# <piece>

> Résumé en 2 ou 3 phrases : à quoi sert la pièce, comment elle s'emploie.

## Instructions actives
| ID | Instruction | Origine | Statut |
|---|---|---|---|
| I-01 | « le couvercle doit se clipser sans vis » | demande du 2026-12-06 | active |
| I-02 | Parois ≥ 1,6 mm | déduit (charge) — validé le 2026-12-06 | active |

## Décisions de conception
- 2026-12-06 — D-01 : verrou en queue d'aronde plutôt que clip, car … (cf. I-01)

## Impression
- Matière / couleurs (1 à 4) et filaments, orientation, supports, remarques de tranchage.

## Essais et mesures
- 2026-12-10 — jeu 0,20 mm trop serré sur le couvercle → passé à 0,30 mm (cf. D-02).

## Historique des itérations
| Date | Commit | Résumé |
|---|---|---|

## Points ouverts
- …
```

### 4.2 Règles de la mémoire
- Chaque instruction a un **identifiant stable** (`I-01`, `I-02`…) et une **origine** : *demande de l'utilisateur*, *déduit* (et alors validé par moi), ou *mesure d'impression*.
- **Ne jamais effacer** une instruction. Quand elle change ou tombe, passe son statut à `remplacée par I-xx le <date>` ou `levée le <date>`, avec la raison.
- Toute nouvelle instruction que j'exprime en parlant (« toujours », « surtout pas », « il faut que… ») est ajoutée à la mémoire, même si je ne l'ai pas demandé.
- Ne jamais inventer une instruction : si tu as un doute, écris-la comme `à confirmer` et pose-moi la question.

### 4.3 Contrôle de contre-indication (étape 2 de la boucle)
Avant de coder, compare ma demande à : les instructions actives, les décisions antérieures, les essais d'impression, le matériel (§1) et les règles d'impression (§6). Il y a **contre-indication** quand ma demande :
- contredit une instruction active ou une décision (ex. « ajoute une vis » alors que I-01 dit « sans vis ») ;
- rejoue une solution qu'un essai d'impression a déjà fait échouer ;
- dépasse le volume, ou ne respecte pas une règle d'impression (paroi, surplomb, pont) ;
- demande un matériau incompatible (ex. TPU multicolore avec l'ACE Pro).

**Dans ce cas, avant de coder**, écris-moi un bloc clair :
> ⚠️ **Contre-indication** — ma demande : … / ce qui s'y oppose : *I-0x, cité* / conséquence : … / options : A) … B) … Quelle option valides-tu ?

Attends ma réponse. Après validation, trace la décision dans la mémoire (instruction remplacée ou levée, avec la date et la raison), puis continue.

### 4.4 Mise à jour à la fin de l'itération
- Ajouter les nouvelles instructions et décisions, les mesures d'essai, une ligne dans l'historique (date, hash du commit, résumé), les points ouverts.
- Le fichier mémoire est commité **avec** le code, dans le même commit.

---

## 5. Gestion Git

Tu gères Git toi-même. Le dépôt est sur `main` avec un remote `origin` (GitHub, voir §2).

**Au démarrage** : `git status`, `git fetch`, `git log --oneline -10`. Si l'arbre de travail contient des modifications ou des fichiers non suivis que je n'ai pas demandés, ou si `origin` a de l'avance, **dis-le-moi avant de toucher à quoi que ce soit**. Ne commite jamais ces fichiers étrangers à la pièce en cours, et ne les supprime pas.

**Identité Git** : utilise l'identité déjà configurée (`git config user.name` / `user.email`). Si elle est absente, demande-la-moi ; ne modifie pas la configuration globale.

**Branches** : une branche par pièce, `piece/<nom>`, créée à partir de `main` à la première itération. Une modification importante d'une pièce déjà terminée peut avoir sa propre branche (`piece/<nom>-<sujet>`).

**Commits** : un commit à la fin de chaque itération, quand les vérifications de la boucle sont passées. Message en français, format :
```
<piece>: <ce qui change, à l'impératif, 60 caractères environ>

- point 1
- point 2
Mémoire mise à jour : I-03 ajoutée, D-02 remplacée.
```
Contenu du commit : `src/<piece>.scad`, `memoire/<piece>.md`, et les fichiers de `output/`. Les `previews/*.png` ne sont **pas** commités : s'il n'existe pas de `.gitignore` qui les exclut, propose-m'en un et attends mon accord.

**Fusion et push** : tu ne fusionnes dans `main` et tu ne pousses vers `origin` que quand je te le dis (« valide la pièce », « pousse »). À ce moment, fais le `git merge` de la branche dans `main`, puis le `git push`, et résume ce qui est parti.

**Interdits sans mon accord explicite** : `git push --force`, `git reset --hard`, `git clean`, `git rebase`, suppression de branche, réécriture de l'historique, modification de `old/`. En cas de fichier `.git/index.lock`, de conflit de fusion ou de refus du push (authentification, branche protégée, `origin` en avance), **arrête-toi et préviens-moi**, ne supprime rien et ne contourne pas l'erreur.

---

## 6. Règles de conception

### Code OpenSCAD
1. **Bloc de paramètres en tête de fichier**, commenté, avec les unités (mm). Aucun nombre magique ensuite.
2. **Une seule variable `jeu`** (tolérance) dont découlent tous les ajustements (trous, logements, glissières, bouchons). Valeur par défaut : voir le tableau de calibration (§10).
3. **Une valeur dérivée = une ligne nommée** (`trou_x = longueur - marge`), jamais recalculée à plusieurs endroits.
4. Un `module` par fonction (corps, couvercle, support…), plus un module `assemblage()` pour tout visualiser.
5. `$fn = 96` pour l'export et `32` pour l'aperçu, via une variable `qualite`.
6. **BOSL2** autorisée (congés, chanfreins, filetages, engrenages, attachements). Le `include <BOSL2/std.scad>` se place **sous** le bloc de paramètres.
7. En-tête du fichier : nom de la pièce, description en une ligne, date de dernière modification. **Pas de numéro de version ni de journal de changements dans le fichier** : c'est le rôle de Git et de la mémoire.

### Impression FDM
- Parois : multiples de la largeur de ligne (0,4 mm de buse : 0,8 / 1,2 / 1,6 mm). **Minimum 1,2 mm** pour toute paroi porteuse.
- Surplombs : **45° maximum** depuis la verticale ; sinon chanfrein, congé ou support prévu.
- Ponts : **10 mm maximum** sans support.
- **Face plate vers le bas** : oriente la pièce exportée dans son sens d'impression, la plus grande face à plat sur z = 0.
- Trous horizontaux : forme en goutte (teardrop) ou diamètre compensé.
- Les couches sont le point faible : pas de traction perpendiculaire aux couches.
- Tout doit tenir dans 250 × 250 × 250 mm. Au-delà, découpe en plusieurs pièces avec assemblage (queue d'aronde, tenons, goujons) et préviens-moi.
- Chanfrein ou congé de 0,5 à 1 mm sur le bord qui touche le plateau (pied d'éléphant).

### Multicolore (ACE Pro, 4 couleurs maximum)
- **Un seul `.scad` par pièce**, avec une variable `part` : `"assemblage"` (aperçu en couleurs), `"couleur1"`, `"couleur2"`, `"couleur3"`, `"couleur4"`.
- Dans l'aperçu `assemblage`, applique `color(...)` à chaque module.
- Toutes les couleurs partagent le **même repère** (même origine), pour se recaler à l'import dans le slicer.
- Les zones de couleurs différentes se **touchent ou se chevauchent** de 0,05 mm ; pas d'îlot de 1 mm de couleur isolé.
- Chaque changement de couleur coûte du filament de purge et du temps : garde-les au minimum et signale-moi tout choix de conception qui les multiplie.

---

## 7. Exports

- Pièce monocolore : `output/<piece>.stl`.
- Pièce multicolore : `output/<piece>_couleur1.stl`, `<piece>_couleur2.stl`… avec `-D 'part="couleur1"'`, etc.
- Un export écrase le précédent du même nom (l'historique est dans Git).

**Import dans Anycubic Slicer Next** :
- Monocolore : importer le STL, choisir le filament, trancher.
- Multicolore : importer tous les STL de la pièce ensemble. Si le slicer propose de les charger comme **un seul objet à plusieurs parties**, accepter ; sinon les regrouper. Assigner ensuite un filament à chaque partie, après avoir synchronisé les bobines depuis l'ACE Pro.
- Les filaments sans puce RFID ne sont pas reconnus : renseigner matière et couleur à la main.
- Ces réglages sont à valider sur la première pièce multicolore, puis à corriger ici.

---

## 8. Compte-rendu après chaque génération

À la fin de **chaque** itération, réponds avec ce bloc, dans cet ordre.

### 8.1 Tableau des variables de dimensions
Liste **toutes** les variables de dimensions utilisées ou créées dans le `.scad`, pas seulement les nouvelles :

| Variable | Valeur | Unité | Rôle | Origine | Statut |
|---|---|---|---|---|---|
| `largeur` | 80 | mm | largeur extérieure | ta demande | reprise |
| `jeu` | 0,3 | mm | tolérance des ajustements | défaut (§10) | modifiée (0,2 → 0,3) |
| `paroi` | 1,6 | mm | épaisseur des parois | déduite | nouvelle |

- **Origine** : *ta demande* / *déduite* (calculée à partir d'une autre variable ou d'une règle) / *défaut* (règle de ce fichier ou valeur par défaut) / *mesure* (essai d'impression).
- **Statut** : *nouvelle* / *modifiée* (ancienne → nouvelle valeur) / *reprise* (inchangée).
- Termine par une ligne : **dimensions finales** de la boîte englobante (L × l × h) et, si plusieurs couleurs, de chaque partie.

### 8.2 Rapport
- **Ce que j'ai fait** : fichiers créés ou modifiés, branche et hash du commit, exports produits.
- **Mémoire** : instructions et décisions ajoutées, modifiées ou levées (avec leur ID).
- **Points d'attention** : tout ce que je dois vérifier avant d'imprimer. Par exemple : hypothèses que tu as dû faire, jeux non encore étalonnés, surplombs ou ponts proches de la limite, parois fines, risque de gauchissement, supports nécessaires, nombre de changements de couleur, pièce proche des 250 mm.
- **Questions ouvertes** : ce qui attend ma décision.
- **Prochaine étape suggérée** (une seule).

Reste factuel et court. Pas de récit du déroulé.

---

## 9. Comportement général

- Ne jamais supprimer un fichier sans mon accord. Ne jamais modifier `old/` sans que je le demande.
- Si une demande est risquée ou impossible à imprimer, le dire **avant** de coder et proposer une alternative.
- Ne jamais inventer une cote : demander, ou la marquer *défaut* dans le tableau.
- Si je donne une consigne récurrente absente de ce fichier, propose de l'ajouter ici.

## 10. Calibration (à compléter après mes essais)

| Mesure | Valeur | Date |
|---|---|---|
| Jeu pour ajustement glissant | à mesurer (départ 0.30 mm) | |
| Jeu pour ajustement serré | à mesurer (départ 0.15 mm) | |
| Diamètre réel d'un trou de 5 mm imprimé | à mesurer | |
| Épaisseur de paroi minimale fiable | à mesurer (départ 1.2 mm) | |

Quand j'ai imprimé un test de tolérances, mets ce tableau à jour (avec mon accord) ainsi que la valeur par défaut de `jeu`.
