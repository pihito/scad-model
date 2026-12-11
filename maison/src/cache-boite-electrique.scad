// cache-boite-electrique
// Cache de boîte électrique : rectangle creux emboîté par serrage + plaque de propreté.
// Dernière modification : 2026-12-11
//
// Repère : pièce dans son sens d'impression, face visible de la plaque sur z = 0,
// rectangle à emboîter vers le haut. Centrée en X et Y ; X = largeur, Y = hauteur sur le mur.

// ---------------------------------------------------------------- Paramètres

// Pilotage
qualite = "export";      // "export" ($fn 96) ou "apercu" ($fn 32)
coupe   = false;         // true : retire la moitié y < 0 pour contrôler l'intérieur

// Boîte électrique (mesures)
boite_largeur = 53;      // mm, largeur intérieure de la boîte rouge (55 trop large à l'essai)
boite_hauteur = 55;      // mm, hauteur intérieure de la boîte rouge
profondeur_emboitement = 5; // mm, profondeur du rectangle dans la boîte

// Tolérance (ajustement serré, §10 : départ 0,15 mm, non étalonné)
jeu = 0.15;              // mm, retiré de chaque côté du rectangle

// Rectangle emboîté
paroi_carre = 2;         // mm, épaisseur des parois du rectangle creux
chanfrein_entree = 0.5;  // mm, chanfrein extérieur en bout de rectangle pour l'entrée

// Plaque de propreté
debord_plaque = 18;      // mm, débord de la plaque de chaque côté, compté sur la hauteur de la boîte
plaque_epaisseur = 2;    // mm
arrondi = 1.5;           // mm, rayon des bords arrondis (face visible et coins)

// Fusion entre volumes (évite les faces coïncidentes)
epsilon = 0.01;          // mm

// ---------------------------------------------------------------- Dérivées

$fn = qualite == "export" ? 96 : 32;

carre_ext_largeur = boite_largeur - 2 * jeu;            // largeur extérieure du rectangle
carre_ext_hauteur = boite_hauteur - 2 * jeu;            // hauteur extérieure du rectangle
carre_int_largeur = carre_ext_largeur - 2 * paroi_carre;  // largeur du vide intérieur
carre_int_hauteur = carre_ext_hauteur - 2 * paroi_carre;  // hauteur du vide intérieur
plaque_cote     = boite_hauteur + 2 * debord_plaque;     // côté de la plaque carrée
hauteur_totale  = plaque_epaisseur + profondeur_emboitement;
taille_coupe    = plaque_cote + 2;                       // bloc qui retire la moitié

include <BOSL2/std.scad>

// ---------------------------------------------------------------- Modules

// Plaque de propreté : face visible (z = 0) et coins arrondis,
// face contre le mur (dessus à l'impression) laissée vive pour bien plaquer.
module plaque() {
    cuboid([plaque_cote, plaque_cote, plaque_epaisseur],
           rounding = arrondi, edges = [BOTTOM, "Z"], anchor = BOTTOM);
}

// Rectangle creux qui s'emboîte dans la boîte, ouvert côté boîte (fils et connecteurs).
module carre() {
    up(plaque_epaisseur - epsilon)
    difference() {
        cuboid([carre_ext_largeur, carre_ext_hauteur, profondeur_emboitement + epsilon],
               chamfer = chanfrein_entree, edges = TOP, anchor = BOTTOM);
        down(epsilon)
        cuboid([carre_int_largeur, carre_int_hauteur, profondeur_emboitement + 3 * epsilon],
               anchor = BOTTOM);
    }
}

module piece() {
    union() {
        plaque();
        carre();
    }
}

module assemblage() {
    color("white") piece();
}

// ---------------------------------------------------------------- Rendu

if (coupe) {
    difference() {
        assemblage();
        fwd(taille_coupe / 2) cube([taille_coupe, taille_coupe, 3 * hauteur_totale], center = true);
    }
} else {
    assemblage();
}
