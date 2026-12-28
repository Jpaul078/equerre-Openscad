/*
  Support / equerre de rangement inspire de la photo fournie
  Modele parametrique OpenSCAD - dimensions en mm.

  Le modele est une interpretation de la photo : aucune cote n'etant visible,
  les valeurs ci-dessous sont des valeurs de depart a adapter a votre usage.
*/
// Patte 
h1 = 35; // hauteur de la patte
l1 = 20; // largeur de la patte
e1 = 3; // épaisseur de la patte
d1 = 3; // diamètre des trous
s1 = 8; // espacement entre les trous
n1 = 3; // nombre de trous

trous_rainure_perpendiculaire = true; // true / false

// rainure_fond
e2a = e1; //épaisseur du fond
e2b = e2a; //épaisseur ddes parrois
l2 = 20; // largeur de la rainure_fond
L2 = 80; // longueur de la rainure_fond
h2 = l2; // hauteur de la rainure_fond

// Rainure_perpendiculaire
e3a = e2a; //épaisseur du fond
e3b = e2b; //épaisseur des parrois
l3 = l2; // largeur de la rainure_perpendiculaire
L3 = 30; // longueur de la rainure_perpendiculaire
h3 = l3; // hauteur de la rainure_perpendiculaire
L3a = 15; // longueur de l'évidement

option = "T_seul"; // photo, pattes, T_seul

vue = "assemble"; // patte, rainure_fond, rainure_perpendiculaire, rainures, assemble

module patte()
{
    difference()
    {
        union()
        {
            cube([l1,e1,h1-(l1/2)]);
            translate([l1/2,e1,h1-l1/2]) rotate([90,0,0])cylinder(d=l1,h=e1, $fn=68);
        }
        for (i=[0:n1-1])
        {
            translate([l1/2,e1+0.1,h1-l1/2-(i*s1)]) rotate([90,0,0]) cylinder(d=d1,h=e1+0.2, $fn=68);
        }
    }
}

module rainure_fond()
{
    difference()
    {
        cube([L2,l2,h2]);
        translate([-0.1,e2b,e2a])cube([L2+0.2,l2-2*e2b,h2]);
        translate([(L2-l2+2*e2a)/2,l2/2,e2a])cube([l2-2*e2a,l2,h2]);
        if (option == "T_seul")
        {
             for (i=[0:n1-1])
            {
                translate([L2-l2/2-(i*s1),l2/2,-0.1]) cylinder(d=d1,h=e2a+0.2, $fn=68);
                translate([l2/2+(i*s1),l2/2,-0.1]) cylinder(d=d1,h=e2a+0.2, $fn=68);
            }
        }
    }
    if (option == "pattes")
    {
        #translate([L2,0,0])rotate([90,0,90]) patte();
        #translate([0,l2,0]) rotate([90,0,-90]) patte();
    }
}

module rainure_perpendiculaire()
{
    difference()
    {
        cube([l3,L3,h3]);
        translate([e3b,-0.1,e3a])cube([l3-2*e3b,L3+0.2,h3]);
        if (option == "photo")
        {
            translate([l3/2-d1/2,(L3-L3a)/2,-0.1])cube([d1,L3a,e3a+0.2]);
            translate([l3/2,(L3-L3a)/2,-0.1]) cylinder(d=d1, h=e3a+0.2, $fn=68);
            translate([l3/2,(L3-L3a)/2+L3a,-0.1]) cylinder(d=d1, h=e3a+0.2, $fn=68);
        } else if (option == "T_seul")
        {
             for (i=[0:n1-1])
            {
                translate([l3/2,L3-l3/2-(i*s1),-0.1]) cylinder(d=d1,h=e3a+0.2, $fn=68);
            }
        }
    }
    if (option == "pattes")
    {
        #translate([l3,L3,0])rotate([90,0,180]) patte();
    }
}

if (vue == "patte")
{
    patte();
} else if (vue == "rainure_fond")
{
    rainure_fond();
} else if (vue == "rainure_perpendiculaire")
{
    rainure_perpendiculaire();
} else if (vue == "rainures")
{
    rainure_fond();
    translate([(L2-l2)/2,l2,0])rainure_perpendiculaire();
} else if (vue == "assemble")
{
    rainure_fond();
    if (option == "photo")
    {
        translate([(L2-l1)/2,0,0]) patte();
    }
    translate([(L2-l2)/2,l2,0]) rainure_perpendiculaire();
}
