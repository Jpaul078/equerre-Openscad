
    $fn=68;

d1=33; // diamètre du cylindre central
l1=100; // longueur du cylindre central
e1=3; // epaisseur du cylindre central
d2=25; // diamètre des autres cylindres
l2=75; // longueur des autres cylindres 
e2=3; // epaisseur des autres cylindres
c3=30; // coté des renforts verticaux
e3=3; // épaisseur des renforts verticaux
c4=40; // coté du renfort horizontal
e4=3; // épaisseur du renfort horizontal
d4=5; // diamètre du trou du renfort horizontal

vue = "assemble"; // assemble, renfort_vertical, renfort_horizontal, cylindre_central, autre_cylindre

module cylindre_central()
{
    difference()
    {
        cylinder(d=d1+2*e1,h=l1);
        translate([0,0,-0.1]) cylinder(d=d1,h=l1+0.2);
    }
}

module autre_cylindre()
{
    difference()
    {
        cylinder(d=d2+2*e2,h=l2);
        translate([0,0,-0.1]) cylinder(d=d2,h=l2+0.2);
    }
    translate([d2/2,0,d1/2])renfort_vertical();
}

module renfort_vertical()
{
    translate([0,-e3/2,0]) // centrage sur l'axe
    {
        difference()
        {
            cube([c3,e3,c3]);
            translate([0,-0.1,c3]) rotate([0,45,0]) cube([c3*1.4143,e3+0.2,c3*1.414]);
        }
    } 
}

module renfort_horizontal()
{
    translate([-c4*1.414/2,-c4*1.414/2,0])rotate([0,0,-45])
    {
        difference()
        {
            cube([c4,c4,e4]);
            translate([0,0,-0.1]) rotate([0,0,-45]) cube([c4*1.4143,c4*1.414,e4+0.2]);
            translate([c4/3,c4/1.5,-0.1])cylinder(d=d4,h=e4+0.2); // positionnement du trou
        }
    } 
}

if (vue == "assemble")
{
    cylindre_central();
    rotate([0,-90,180]) autre_cylindre();
    rotate([0,-90,-225]) autre_cylindre();
    rotate([0,-90,0]) autre_cylindre();
    rotate([0,-90,45]) autre_cylindre();
    translate([0,(-d1-e1)/2,-e4/2]) renfort_horizontal();
} else if (vue == "autre_cylindre")
{
    autre_cylindre();
} else if (vue == "renfort_vertical")
{
    renfort_vertical();
} else if (vue == "renfort_horizontal")
{
    renfort_horizontal();
}


