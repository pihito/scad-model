# cache-boite-electrique

> Cache pour une boîte électrique encastrée qui contient des connecteurs (Wago). Un rectangle creux s'emboîte par serrage dans la boîte, sur 5 mm. Une plaque de propreté carrée cache le trou découpé dans le plâtre.

## Instructions actives
| ID | Instruction | Origine | Statut |
|---|---|---|---|
| I-01 | Un carré qui entre dans la boîte sur 1 cm, surmonté d'une plaque de propreté carrée | demande du 2026-12-06 | remplacée par I-11 et I-12 le 2026-12-11 (forme rectangulaire, profondeur divisée par 2) |
| I-02 | Boîte de 5,5 cm de largeur et de hauteur : c'est l'**intérieur** de la boîte rouge, là où le carré entre | demande du 2026-12-06 | remplacée par I-11 le 2026-12-11 (la largeur ne rentre pas à l'essai) |
| I-03 | Plaque de propreté de 98 mm de côté (réponse « 98 mm de chaque côté », lue comme la cote de chaque côté de la plaque ; un débord de 98 mm par côté donnerait 251 mm, hors volume). Remplace « 1,8 cm de plus que la boîte » | demande du 2026-12-06 | remplacée par I-10 le 2026-12-06 (lecture erronée de la réponse ; la plaque doit déborder de 18 mm de chaque côté) |
| I-04 | Plaque de 3 mm d'épaisseur | demande du 2026-12-06 | remplacée par I-13 le 2026-12-11 (plus fin) |
| I-05 | Carré creux, parois de 2 mm | demande du 2026-12-06 | active (s'applique au rectangle) |
| I-06 | Tient par serrage : jeu d'ajustement serré | demande du 2026-12-06 | active |
| I-07 | Carré centré sur la plaque | demande du 2026-12-06 | active (s'applique au rectangle) |
| I-08 | Bords légèrement arrondis | demande du 2026-12-06 | active |
| I-09 | Une seule couleur : PLA blanc | demande du 2026-12-06 | active |
| I-10 | La plaque déborde de 1,8 cm de chaque côté du trou (référence : intérieur de la boîte, 55 mm), soit une plaque de 91 mm | demande du 2026-12-06 | active — précisée le 2026-12-11 (validé par l'utilisateur) : débord compté sur la hauteur (55 mm), plaque carrée de 91 mm, d'où 19 mm de débord en largeur |
| I-14 | La plaque reste carrée (91 × 91 mm) même si la partie emboîtée est rectangulaire | demande du 2026-12-11 | active |
| I-11 | Partie emboîtée rectangulaire : hauteur inchangée (55 mm), largeur réduite de 2 mm (53 mm) | mesure d'impression du 2026-12-11 (la largeur ne rentrait pas) | active |
| I-12 | Profondeur d'emboîtement divisée par 2 : 5 mm | demande du 2026-12-11 | active |
| I-13 | Plaque de 2 mm d'épaisseur, pour que ce soit plus fin | demande du 2026-12-11 | active |

## Décisions de conception
- 2026-12-06 — D-01 : impression face visible de la plaque sur le plateau, partie emboîtée vers le haut. La face visible est lisse, sans support.
- 2026-12-06 — D-02 : seuls la face visible et les 4 coins de la plaque sont arrondis (`arrondi` = 1,5 mm, valeur par défaut). La face contre le mur reste vive pour bien plaquer (cf. I-08). L'arrondi côté plateau sert aussi contre le pied d'éléphant.
- 2026-12-06 — D-03 : la partie emboîtée est ouverte côté boîte, pour laisser la place aux fils et aux connecteurs (cf. I-05).
- 2026-12-06 — D-04 : cotes extérieures de la partie emboîtée = cotes intérieures de la boîte − 2 × `jeu` (0,15 mm, jeu serré par défaut du §10), soit 54,7 mm (cf. I-06). Depuis le 2026-12-11 : 52,7 × 54,7 mm (cf. I-11).
- 2026-12-06 — D-05 : chanfrein de 0,5 mm en bout de partie emboîtée, côté extérieur, pour faciliter l'entrée dans la boîte (valeur par défaut).
- 2026-12-06 — D-06 : la cote de la plaque est une valeur déduite, `plaque_cote = boite_interieur + 2 × debord_plaque` (cf. I-10). Remplacée par D-07 le 2026-12-11.
- 2026-12-11 — D-07 : `boite_interieur` est séparée en `boite_largeur` (X, 53 mm) et `boite_hauteur` (Y, 55 mm). La plaque reste carrée : `plaque_cote = boite_hauteur + 2 × debord_plaque` = 91 mm (cf. I-10, I-11).

## Impression
- PLA blanc, monocolore : `output/cache-boite-electrique.stl`.
- Orientation : telle qu'exportée (face visible sur z = 0). Pas de support.
- Pas de pont ni de surplomb au-delà de 45°. Parois de la partie emboîtée : 2 mm (5 lignes de 0,4 mm).
- Plaque de 2 mm avec arrondi de 1,5 mm sur la face visible : le bord n'a que 0,5 mm de partie droite.

## Essais et mesures
- 2026-12-11 — Premier essai (commit ad03380, carré de 54,7 × 54,7 mm) : la partie emboîtée ne rentre pas en largeur, la hauteur est bonne. Largeur réduite de 2 mm (cf. I-11). Le jeu serré de 0,15 mm n'est pas remis en cause : c'est la cote de la boîte qui était fausse.

## Historique des itérations
| Date | Commit | Résumé |
|---|---|---|
| 2026-12-06 | 841b200 | Création : carré creux 54,7 × 54,7 × 10 mm, plaque 98 × 98 × 3 mm |
| 2026-12-06 | f322dd0 | Plaque ramenée à 91 × 91 mm : débord de 18 mm par côté (I-10) |
| 2026-12-11 | 6803d31 | Rectangle 52,7 × 54,7 mm, emboîtement de 5 mm, plaque de 2 mm |
| 2026-12-11 | (ce commit) | Plaque carrée confirmée (I-14) |

## Points ouverts
- Jeu serré de 0,15 mm pas encore validé sur la hauteur avec la nouvelle profondeur de 5 mm : la tenue par serrage est plus faible sur 5 mm que sur 10 mm.
- Coins intérieurs de la boîte rouge : s'ils sont arrondis, les coins vifs de la partie emboîtée peuvent buter.
- La plaque déborde de 18 à 19 mm de chaque côté de la boîte. Vérifier qu'elle ne bute pas sur l'angle de mur visible à gauche du trou.
