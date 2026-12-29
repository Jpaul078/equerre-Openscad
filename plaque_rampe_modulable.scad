
    $fn=68;

// Paramètres du tore (en mm et degrés)
rayon_majeur    = 3.5;  // Distance entre le centre du tore et le centre du tube
rayon_tube      = 1.5;   // Rayon de la section du tube
angle_ouverture = 225; // 360 = tore fermé, < 360 = tore ouvert
segments_anneau = 64;  // Finesse sur un tour complet (360°)
segments_tube   = 32;  // Finesse de la section ronde

module tore(R, r, angle = 360, fn_anneau = 64, fn_tube = 32) {
    if (angle > 0 && angle < 360) {
        rotate_extrude(angle = angle, convexity = 10, $fn = fn_anneau)
            translate([R, 0, 0])
                circle(r = r, $fn = fn_tube);
    } else if (angle >= 360) {
        rotate_extrude(angle = 360, convexity = 10, $fn = fn_anneau)
            translate([R, 0, 0])
                circle(r = r, $fn = fn_tube);
    }
}

// Exemples d'appel
//tore(rayon_majeur, rayon_tube, angle_ouverture, segments_anneau, segments_tube);

// paramètres plaque
L=65; //longueur de la plaque
l=45; //largeur de la plaque
e=3; //epaisseur de la plaque

// paramètres anneau carré
da=3; //diamétre de l'anneau
la=7; //longueur des cylindres

// paramètres crochet
db=da; //diamétre de l'anneau
lb=la; //longueur des cylindres

// parapètres rainures
lc=1.5; // largeur des rainures
hc=1.5; // profondeur des rainures
nc=5; // nombre de rainures

vue = "assemble"; // assemble, crochet

option_rainures=true; // true/false

module anneau_carre()
{
    cylinder(d=da,la);
    rotate([-90,0,0]) cylinder(d=da,la);
    translate([0,la,0]) cylinder(d=da,la);
    sphere(d=da);
    translate([0,la,0]) sphere(d=da);
}
module crochet()
{
    echo (lb);
    cylinder(d=db,h=lb);
    translate([-rayon_majeur,0,lb]) rotate([90,0,0])tore(rayon_majeur, rayon_tube, angle_ouverture, segments_anneau, segments_tube);
}

module plaque()
{
    if (option_rainures == true)
    {
        difference()
        {
            cube([L,l,e]);
            for (i=[1:nc])
            {
                translate([i*(L/nc-1),0,e/2]) cube([lc,l,hc+0.1]);
            }
        }
    }
    else
    {
        cube([L,l,e]);
    }
}

if (vue == "assemble")
{
    plaque();
    rotate([0,45,0])
    {
        translate([-la,da/2,da/2])rotate([0,90,0]) anneau_carre();
        translate([-la,l-la-da/2,da/2])rotate([0,90,0]) anneau_carre();
    }
    translate([L-db/2,(lb+db)/2,db/2]) rotate([0,45,0]) crochet();
    translate([L-db/2,l-(lb+db)/2,db/2]) rotate([0,45,0]) crochet();
} else if (vue == "crochet")
{
    crochet();
}

translate([-L-la/2,0,0]) if (vue == "assemble")
{
    plaque();
    rotate([0,45,0])
    {
        translate([-la,da/2,da/2])rotate([0,90,0]) anneau_carre();
        translate([-la,l-la-da/2,da/2])rotate([0,90,0]) anneau_carre();
    }
    translate([L-db/2,(lb+db)/2,db/2]) rotate([0,45,0]) crochet();
    translate([L-db/2,l-(lb+db)/2,db/2]) rotate([0,45,0]) crochet();
}