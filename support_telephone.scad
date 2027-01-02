h1=60; //hauteur de la base
h2=40; //hauteur de l'évidement pour le cable USB
l1=70; //largeur du support
l2=20; //largeur du l'évidement pour le cable USB
p1=60; //profondeur du support
d1=10; //diamètre des arrondis
h3=120; //hauteur du dossier
difference()
{
    rotate([-15,0,0])difference()
    {
        union()
        {
            cube([l1,p1,h1]);
            translate([0,d1*2,0])cube([l1,p1-d1*2,h3]);
            translate([0,d1/2,h1]) rotate([0,90,0]) cylinder(d=10,h=l1);
            translate([0,d1/2*5,h3]) rotate([0,90,0]) cylinder(d=10,h=l1);
        }
        translate([-0.1,d1/2*3,h1]) rotate([0,90,0]) cylinder(d=10,h=l1+0.2);
        translate([(l1/2)-(l2/2),-0.1,h1-h2])cube([l2,p1+0.2,h3]);
    }
    translate([-0.1,+2,-h1]) cube([l1+0.2,p1+0.2,h1]);
    translate([-0.1,60,0]) cube([l1+0.2,p1+0.2,h3]);
}