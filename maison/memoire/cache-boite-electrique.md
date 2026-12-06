# cache-boite-electrique

> Cache pour une boîte électrique encastrée qui contient des connecteurs (Wago). Un carré creux s'emboîte par serrage dans la boîte, sur 10 mm. Une plaque de propreté carrée cache le trou découpé dans le plâtre.

## Instructions actives
| ID | Instruction | Origine | Statut |
|---|---|---|---|
| I-01 | Un carré qui entre dans la boîte sur 1 cm, surmonté d'une plaque de propreté carrée | demande du 2026-12-06 | active |
| I-02 | Boîte de 5,5 cm de largeur et de hauteur : c'est l'**intérieur** de la boîte rouge, là où le carré entre | demande du 2026-12-06 | active |
| I-03 | Plaque de propreté de 98 mm de côté (réponse « 98 mm de chaque côté », lue comme la cote de chaque côté de la plaque ; un débord de 98 mm par côté donnerait 251 mm, hors volume). Remplace « 1,8 cm de plus que la boîte » | demande du 2026-12-06 | remplacée par I-10 le 2026-12-06 (lecture erronée de la réponse ; la plaque doit déborder de 18 mm de chaque côté) |
| I-04 | Plaque de 3 mm d'épaisseur | demande du 2026-12-06 | active |
| I-05 | Carré creux, parois de 2 mm | demande du 2026-12-06 | active |
| I-06 | Tient par serrage : jeu d'ajustement serré | demande du 2026-12-06 | active |
| I-07 | Carré centré sur la plaque | demande du 2026-12-06 | active |
| I-08 | Bords légèrement arrondis | demande du 2026-12-06 | active |
| I-09 | Une seule couleur : PLA blanc | demande du 2026-12-06 | active |
| I-10 | La plaque déborde de 1,8 cm de chaque côté du trou (référence : intérieur de la boîte, 55 mm), soit une plaque de 91 mm | demande du 2026-12-06 | active |

## Décisions de conception
- 2026-12-06 — D-01 : impression face visible de la plaque sur le plateau, carré vers le haut. La face visible est lisse, sans support.
- 2026-12-06 — D-02 : seuls la face visible et les 4 coins de la plaque sont arrondis (`arrondi` = 1,5 mm, valeur par défaut). La face contre le mur reste vive pour bien plaquer (cf. I-08). L'arrondi côté plateau sert aussi contre le pied d'éléphant.
- 2026-12-06 — D-03 : le carré est ouvert côté boîte, pour laisser la place aux fils et aux connecteurs (cf. I-05).
- 2026-12-06 — D-04 : carré extérieur = intérieur de la boîte − 2 × `jeu` (0,15 mm, jeu serré par défaut du §10), soit 54,7 mm (cf. I-06).
- 2026-12-06 — D-05 : chanfrein de 0,5 mm en bout de carré, côté extérieur, pour faciliter l'entrée dans la boîte (valeur par défaut).
- 2026-12-06 — D-06 : la cote de la plaque devient une valeur déduite, `plaque_cote = boite_interieur + 2 × debord_plaque` (cf. I-10).

## Impression
- PLA blanc, monocolore : `output/cache-boite-electrique.stl`.
- Orientation : telle qu'exportée (face visible sur z = 0). Pas de support.
- Pas de pont ni de surplomb au-delà de 45°. Parois du carré : 2 mm (5 lignes de 0,4 mm).

## Essais et mesures
- Aucun essai pour l'instant.

## Historique des itérations
| Date | Commit | Résumé |
|---|---|---|
| 2026-12-06 | 841b200 | Création : carré creux 54,7 × 54,7 × 10 mm, plaque 98 × 98 × 3 mm |
| 2026-12-06 | (commit suivant) | Plaque ramenée à 91 × 91 mm : débord de 18 mm par côté (I-10) |

## Points ouverts
- Jeu serré de 0,15 mm pas encore étalonné : risque de serrage trop dur ou trop lâche.
- Coins intérieurs de la boîte rouge : s'ils sont arrondis, les coins vifs du carré peuvent buter.
- La plaque déborde de 18 mm de chaque côté de la boîte. Vérifier qu'elle ne bute pas sur l'angle de mur visible à gauche du trou.
