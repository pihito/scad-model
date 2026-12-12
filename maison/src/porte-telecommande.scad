// porte-telecommande
// Support mural pour télécommande : bac en U et deux clips latéraux à lèvre.
// Dernière modification : 2026-12-12

/* ===================== Paramètres (mm) ===================== */

// --- Télécommande ---
tel_largeur   = 45;    // largeur de la télécommande
tel_epaisseur = 16;    // épaisseur de la télécommande

// --- Corps ---
largeur    = 50;       // largeur totale (hors tout)
hauteur    = 62;       // hauteur totale (hors tout)
paroi      = 2;        // épaisseur du fond, des rebords, des clips et des lèvres
profondeur = 10;       // avancée des rebords (côtés et bac du bas), depuis le dos

// --- Clips latéraux ---
clip_bas       = 20;   // départ du clip, depuis le bas de la pièce
clip_longueur  = 25;   // longueur du clip
clip_hauteur   = 20.4; // haut du clip (dessus de la lèvre), depuis le dos
levre          = 5;    // avancée de la lèvre vers l'intérieur

// --- Haut de la plaque ---
rayon_enroulement = 5; // rayon de l'enroulement du haut vers l'avant
arrondi_haut      = 5; // arrondi de l'angle haut-avant des rebords latéraux

// --- Impression ---
jeu            = 0.3;  // tolérance des ajustements (§10 : glissant)
chanfrein_pied = 0.5;  // chanfrein contre le pied d'éléphant, face posée
angle_max      = 45;   // surplomb maximal admis (°), pour les rampes

// --- Rendu ---
vue     = "modele";    // "modele" (dos sur z = 0) ou "impression" (debout, bac du bas sur le plateau)
coupe   = false;       // true : coupe horizontale au milieu des clips
qualite = "apercu";    // "apercu" ou "export"

/* ===================== Valeurs dérivées ===================== */

$fn = (qualite == "export") ? 96 : 32;
e = 0.01;                                        // recouvrement pour les unions

interieur_largeur = largeur - 2 * paroi;         // place entre les rebords
clip_haut         = clip_bas + clip_longueur;    // fin du clip
dessous_levre     = clip_hauteur - paroi;        // face inférieure de la lèvre, depuis le dos
place_epaisseur   = dessous_levre - paroi;       // place sous la lèvre pour la télécommande
passage_levres    = interieur_largeur - 2 * levre; // ouverture entre les deux lèvres
rampe_clip        = (clip_hauteur - profondeur) / tan(angle_max); // rampe sous le clip (debout)
rampe_levre       = levre / tan(angle_max);      // rampe de départ de la lèvre (debout)
y_enroulement     = hauteur - rayon_enroulement; // départ de l'enroulement du haut
y_coupe           = clip_bas + clip_longueur / 2;

assert(interieur_largeur >= tel_largeur + 2 * jeu, "Télécommande trop large pour l'intérieur");
assert(place_epaisseur >= tel_epaisseur + jeu, "Télécommande trop épaisse pour passer sous les lèvres");
assert(rayon_enroulement > paroi, "Rayon d'enroulement inférieur à la paroi");
assert(arrondi_haut <= profondeur && arrondi_haut <= hauteur - clip_haut, "Arrondi du haut trop grand");

echo(str("Place en largeur : ", interieur_largeur, " mm ; sous les lèvres : ", place_epaisseur,
         " mm ; passage entre lèvres : ", passage_levres, " mm"));

/* ===================== Modules ===================== */
// Repère « modele » : X = largeur, Y = hauteur (bas en y = 0), Z = avancée depuis le dos (dos en z = 0).

// Extrude un profil 2D (u = Y, v = Z) sur l'axe X, de x = 0 à x = ep.
module extrude_x(ep) {
    rotate([90, 0, 90]) linear_extrude(ep) children();
}

// Fond plat, jusqu'au départ de l'enroulement.
module fond() {
    cube([largeur, y_enroulement + e, paroi]);
}

// Enroulement du haut vers l'avant : arrondi à l'extérieur,
// face intérieure à 45° pour s'imprimer debout sans support.
module enroulement() {
    translate([paroi - e, 0, 0])
    extrude_x(interieur_largeur + 2 * e)
    intersection() {
        translate([y_enroulement, rayon_enroulement]) circle(r = rayon_enroulement);
        translate([y_enroulement - e, 0]) square([rayon_enroulement + e, rayon_enroulement]);
        polygon([[y_enroulement - e, -1],
                 [y_enroulement - e, paroi],
                 [hauteur + 1, paroi + rayon_enroulement + 1 + e],
                 [hauteur + 1, -1]]);
    }
}

// Bac du bas.
module bac() {
    cube([largeur, paroi, profondeur]);
}

// Rebord latéral gauche, avec son clip (le droit est obtenu par symétrie).
// L'angle haut-avant est arrondi pour guider la télécommande à l'insertion.
module flanc() {
    extrude_x(paroi)
    hull() {
        square([hauteur - arrondi_haut, profondeur]);
        square([hauteur, profondeur - arrondi_haut]);
        translate([hauteur - arrondi_haut, profondeur - arrondi_haut]) circle(r = arrondi_haut);
    }
    clip();
}

// Clip : rehausse du rebord jusqu'à clip_hauteur, rampe à 45° dessous (impression debout),
// puis lèvre vers l'intérieur, qui démarre elle aussi en rampe à 45°.
module clip() {
    extrude_x(paroi)
    polygon([[clip_bas - rampe_clip, profondeur - e],
             [clip_bas, clip_hauteur],
             [clip_haut, clip_hauteur],
             [clip_haut, profondeur - e]]);
    translate([0, 0, dessous_levre])
    linear_extrude(paroi)
    polygon([[paroi - e, clip_bas],
             [paroi + levre, clip_bas + rampe_levre],
             [paroi + levre, clip_haut],
             [paroi - e, clip_haut]]);
}

// Chanfrein du pied d'éléphant sur le contour de la face posée (bas de la pièce, y = 0).
module gabarit_pied() {
    hull() {
        translate([chanfrein_pied, 0, chanfrein_pied])
            cube([largeur - 2 * chanfrein_pied, e, profondeur - 2 * chanfrein_pied]);
        translate([0, chanfrein_pied, 0]) cube([largeur, e, profondeur]);
    }
    translate([-1, chanfrein_pied, -1]) cube([largeur + 2, hauteur + 2, clip_hauteur + 2]);
}

module porte_telecommande() {
    intersection() {
        union() {
            fond();
            enroulement();
            bac();
            flanc();
            translate([largeur, 0, 0]) mirror([1, 0, 0]) flanc();
        }
        gabarit_pied();
    }
}

module assemblage() {
    color("white") porte_telecommande();
}

module rendu() {
    if (coupe)
        intersection() {
            assemblage();
            translate([-1, -1, -1]) cube([largeur + 2, y_coupe + 1, clip_hauteur + 2]);
        }
    else
        assemblage();
}

/* ===================== Sortie ===================== */

if (vue == "impression")
    rotate([90, 0, 0]) rendu();   // debout : le bac du bas (y = 0) sur le plateau
else
    rendu();
