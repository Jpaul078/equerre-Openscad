/* [Personnalisation du biscuit] */
// Forme de l'emporte-pièce
forme = "carreau"; // [coeur, pique, trefle, carreau]

// Prénom gravé sur la pâte
prenom = "Plume";

// Taille globale (mm)
taille = 75; // [40:120]

// Taille de la police (mm)
taille_texte = 11; // [5:25]

// Courbure des côtés du carreau (0 = droit, plus haut = plus creusé)
courbure_carreau = 0.22; // [0:0.02:0.35]

// Police installée sur l'ordinateur
police = "Liberation Sans:style=Bold";

/* [Réglages d'impression] */
// Hauteur totale de la lame (mm)
hauteur_lame = 14; // [10:20]

// Épaisseur de la lame (mm)
epaisseur_lame = 1.2; // [0.8:0.2:2.4]

// Largeur du rebord d'appui (mm)
largeur_rebord = 4; // [2:8]

// Épaisseur du fond de maintien (mm)
epaisseur_fond = 2.4; // [1.6:0.4:4.0]

// Profondeur du relief du prénom dans la pâte (mm)
profondeur_texte = 3.5; // [1.5:0.5:6.0]

/* [Finesse] */
$fn = 64;

// --- Formes 2D centrées ---
module forme_coeur(s) {
    r = s * 0.23;
    translate([0, s * 0.04])
    hull() {
        translate([-r * 0.92, r * 0.65]) circle(r = r);
        translate([ r * 0.92, r * 0.65]) circle(r = r);
        translate([0, -s * 0.44]) circle(r = s * 0.03);
    }
}

module forme_carreau(s, creux = 0.22) {
    // Demi-diagonales : un peu plus large pour accueillir un prénom
    rx = s * 0.44;
    ry = s * 0.50;
    n = 28; // points par côté pour une courbe lisse

    // Fonction de courbe quadratique entre 2 sommets et un point de contrôle tiré vers le centre
    function quad(p0, p1, p2, t) =
        pow(1 - t, 2) * p0 + 2 * (1 - t) * t * p1 + pow(t, 2) * p2;

    haut   = [0, ry];
    droite = [rx, 0];
    bas    = [0, -ry];
    gauche = [-rx, 0];

    // Points de contrôle attirés vers [0,0] selon "creux"
    c1 = ((haut + droite) / 2) * (1 - creux);
    c2 = ((droite + bas)  / 2) * (1 - creux);
    c3 = ((bas + gauche)  / 2) * (1 - creux);
    c4 = ((gauche + haut) / 2) * (1 - creux);

    pts = concat(
        [for (i = [0 : n - 1]) quad(haut,   c1, droite, i / n)],
        [for (i = [0 : n - 1]) quad(droite, c2, bas,    i / n)],
        [for (i = [0 : n - 1]) quad(bas,    c3, gauche, i / n)],
        [for (i = [0 : n - 1]) quad(gauche, c4, haut,   i / n)]
    );

    // Léger arrondi sur les 4 pointes pour faciliter l'impression et le démoulage
    offset(r = s * 0.025)
        offset(delta = -s * 0.025)
            polygon(pts);
}

module forme_pique(s) {
    union() {
        rotate([0, 0, 180])
            translate([0, -s * 0.08])
                forme_coeur(s * 0.82);
        polygon([
            [0, -s * 0.05],
            [-s * 0.14, -s * 0.44],
            [ s * 0.14, -s * 0.44]
        ]);
    }
}

module forme_trefle(s) {
    r = s * 0.21;
    union() {
        translate([0, r * 1.15]) circle(r = r);
        translate([-r * 1.02, -r * 0.35]) circle(r = r);
        translate([ r * 1.02, -r * 0.35]) circle(r = r);
        circle(r = r * 0.65);
        polygon([
            [0, -r * 0.25],
            [-s * 0.12, -s * 0.45],
            [ s * 0.12, -s * 0.45]
        ]);
    }
}

module contour_forme() {
    if (forme == "coeur") {
        forme_coeur(taille);
    } else if (forme == "carreau") {
        forme_carreau(taille, courbure_carreau);
    } else if (forme == "pique") {
        forme_pique(taille);
    } else {
        forme_trefle(taille);
    }
}

// Ajustement automatique du texte selon la forme
decalage_y = (forme == "coeur")  ?  taille * 0.08 :
             (forme == "pique")  ? -taille * 0.06 :
             (forme == "trefle") ? -taille * 0.06 : 0;

// Réduit légèrement la taille du texte sur le carreau pour qu'il ne touche pas les bords creusés
taille_texte_ajustee = (forme == "carreau") ? taille_texte * 0.78 : taille_texte;

// --- Assemblage 3D ---
module emporte_piece() {
    // 1. Rebord plat pour appuyer avec les doigts
    linear_extrude(height = epaisseur_fond)
        difference() {
            offset(r = largeur_rebord) contour_forme();
            offset(r = -epaisseur_lame) contour_forme();
        }

    // 2. Fond plein
    linear_extrude(height = epaisseur_fond)
        contour_forme();

    // 3. Lame de découpe
    linear_extrude(height = hauteur_lame)
        difference() {
            contour_forme();
            offset(r = -epaisseur_lame) contour_forme();
        }

    // 4. Prénom en miroir
    translate([0, decalage_y, epaisseur_fond])
        linear_extrude(height = hauteur_lame - epaisseur_fond - profondeur_texte)
            mirror([1, 0, 0])
                text(
                    prenom,
                    size = taille_texte_ajustee,
                    font = police,
                    halign = "center",
                    valign = "center"
                );
}

emporte_piece();
