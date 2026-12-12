# porte-telecommande

> Support mural pour une télécommande de 45 × 16 mm. C'est un bac en U : un fond, deux rebords latéraux et un bac en bas. Deux clips latéraux à lèvre retiennent la télécommande. Elle s'insère par le haut et repose dans le bac.

## Instructions actives
| ID | Instruction | Origine | Statut |
|---|---|---|---|
| I-01 | Porte-télécommande inspiré des photos fournies | demande du 2026-12-11 | active |
| I-02 | Largeur totale 50 mm, hauteur totale 62 mm | demande du 2026-12-11 | active |
| I-03 | Épaisseur des bords 2 mm | demande du 2026-12-11 | active |
| I-04 | Profondeur 10 mm | demande du 2026-12-11 | active |
| I-05 | Deux clips latéraux, à 20 mm du bas, de 25 mm de long | demande du 2026-12-11 | active |
| I-06 | Haut du clip à 18 mm du fond | demande du 2026-12-11 | remplacée par I-07 le 2026-12-11 (la télécommande de 16 mm ne passait pas sous la lèvre) |
| I-07 | Haut du clip à 20,4 mm du dos : 2 (fond) + 16 (télécommande) + 0,4 (jeu) + 2 (lèvre) | validé le 2026-12-11 (option A) | active |
| I-08 | Lèvre des clips de 5 mm vers l'intérieur | demande du 2026-12-11 | active |
| I-09 | Lèvre en chanfrein à 45° | validé le 2026-12-11 | levée le 2026-12-11 (le chanfrein empiétait sur la place de la télécommande, cf. D-01) |
| I-10 | Pas de fentes dans le fond derrière les clips (« on essaye sans ») | demande du 2026-12-11 | active |
| I-11 | Télécommande : 45 mm de large, 16 mm d'épaisseur | demande du 2026-12-11 | active |
| I-12 | Pas de trous de vis | demande du 2026-12-11 | active |
| I-13 | Enroulement du haut vers l'avant, rayon 5 mm (essai) | demande du 2026-12-11 | active |
| I-14 | PLA | demande du 2026-12-11 | active |
| I-15 | Impression debout, bac du bas sur le plateau | validé le 2026-12-11 (option A) | active |
| I-16 | Rebords latéraux de 10 mm sur toute la hauteur, plus le bac en bas | déduit de la 2ᵉ photo — validé le 2026-12-12 | active |
| I-17 | Arrondir les angles du haut des rebords, côté avant, pour éviter l'angle saillant quand on glisse la télécommande | demande du 2026-12-12 | active |

## Décisions de conception
- 2026-12-11 — D-01 : la pièce s'imprime debout (cf. I-15). Les lèvres se construisent alors verticalement, sans surplomb ni chanfrein. Les clips fléchissent dans le plan des couches, ce qui les rend plus solides. C'est une exception à la règle « plus grande face à plat » du §6.
- 2026-12-11 — D-02 : pour l'impression debout, une rampe à 45° sous chaque clip (de y = 9,6 à 20 mm, dans l'épaisseur du rebord) et un départ de lèvre en rampe à 45° (de y = 20 à 25 mm). La lèvre a ses 5 mm pleins de 25 à 45 mm.
- 2026-12-11 — D-03 : enroulement du haut arrondi à l'extérieur (R 5 mm) mais face intérieure à 45°, pour éviter le surplomb en impression debout. Il s'étend entre les rebords, qui montent jusqu'en haut.
- 2026-12-11 — D-04 : `jeu` = 0,3 mm (glissant, §10) pour les contrôles. La place sous les lèvres est de 16,4 mm, l'intérieur de 46 mm. Des `assert` vérifient que la télécommande passe.
- 2026-12-11 — D-05 : chanfrein de 0,5 mm sur le contour de la face posée (pied d'éléphant).
- 2026-12-12 — D-06 : angle haut-avant de chaque rebord arrondi, `arrondi_haut` = 5 mm (défaut, égal au rayon de l'enroulement : le haut de la pièce garde un profil continu). Convexe vers le haut en impression debout, donc sans surplomb (cf. I-17).

## Impression
- PLA, une couleur : `output/porte-telecommande.stl`, déjà orienté debout (bac du bas sur z = 0).
- Encombrement à l'impression : 50 × 20,4 mm au sol, 62 mm de haut. Une bordure (brim) de 3 à 5 mm est conseillée pour la stabilité.
- Pas de support. Pas de surplomb au-delà de 45°, pas de pont.

## Essais et mesures
- 2026-12-12 — 1ʳᵉ impression en PLA (commit 4a8eee8) : la télécommande entre dans son support. L'angle vif en haut des rebords gêne quand on la glisse → arrondi (cf. I-17, D-06).

## Historique des itérations
| Date | Commit | Résumé |
|---|---|---|
| 2026-12-11 | 4a8eee8 | Création : bac en U 50 × 62 × 10 mm, clips à 20,4 mm avec lèvres de 5 mm, enroulement R 5, impression debout |
| 2026-12-12 | 03bd5cd | I-16 confirmée : rebords latéraux sur toute la hauteur (pas de changement de géométrie) |
| 2026-12-12 | (ce commit) | Angles haut-avant des rebords arrondis (R 5 mm) |

## Points ouverts
- Insertion : l'ouverture entre les lèvres est de 36 mm pour une télécommande de 45 mm. Elle s'insère donc en glissant par le haut, pas en forçant de face. L'enroulement du haut (5 mm) réduit la place près du dos sur les 5 derniers mm : à vérifier à l'essai.
- Rigidité des clips en PLA à surveiller à l'usage.
- Rayon de l'arrondi du haut (5 mm) à valider à la prochaine impression.
