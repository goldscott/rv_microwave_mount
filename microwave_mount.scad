height=6;
hole_space=15.5;
post_height=5;
post_d=9;
hole_d=4.5;
chamfer_h=1.8;
$fn=64;
difference(){

//body
union(){
//main conical body
cylinder(height, d1=40, d2=20);

//screw posts
translate([0,hole_space,0])
cylinder(post_height, d=post_d);

translate([0,-hole_space,0])
cylinder(post_height, d=post_d);
}//body union


//remove cylindrical section of body
translate([0,0,-.5]){
cylinder(height+1, d=15);
}

//screw holes
translate([0,hole_space,-.5]){
    cylinder(height+1, d=hole_d);
}
translate([0,-hole_space,-.5]){
    cylinder(height+1, d=hole_d);
}

//hole chamfer
translate([0,hole_space,post_height-chamfer_h+.1]){
    cylinder(chamfer_h, d1=hole_d,d2=7.5);
}
translate([0,-hole_space,post_height-chamfer_h+.1]){
    cylinder(chamfer_h, d1=hole_d,d2=7.5);
}
}//difference
