/* PolishRack — all dimensions in millimeters.
   Matches polishrack.py: 5 x 5 bottle recesses, flush side edges,
   R5 front ledges, open sides/underside, no bottom panel or text frame.
   Overall bounds including raised text: 188 x 211 x 182 mm.
   Select part="body" or "text" to export separate color meshes at the
   same origin; part="all" displays the complete printable object.
   CLI logging: openscad -o /tmp/polishrack.stl polishrack.scad 2>polishrack.scad.log
*/
part = "all"; // [all,body,text]
rows = 5;
columns = 5;
step_rise = 40;
hole_width = 34;
hole_depth = 20;
hole_rim_radius = 1;
hole_gap = 3;
row_margin = 4;
end_margin = 3;
bottle_floor = 2;
front_radius = 5;
shell_wall = 3;
label = "Naked Nails";
label_font = "Arial:style=Bold";
label_height = 12;
label_raise = 1;
label_anchor = 0.8;
// Fusion's rendered bold lettering has this measured height/nominal ratio.
label_glyph_ratio = 1.0164;
$fn = 96;
eps = 0.02;
row_pitch = hole_width + 2*row_margin;
column_pitch = hole_width + hole_gap;
width = 2*end_margin + columns*hole_width + (columns-1)*hole_gap;
depth = rows*row_pitch;
tread_thickness = hole_depth + bottle_floor;
height = tread_thickness + (rows-1)*step_rise;
function top(row) = tread_thickness + row*step_rise;
assert(rows >= 1 && columns >= 1);
assert(shell_wall > 0 && shell_wall < row_margin);
assert(front_radius > 0 && front_radius < tread_thickness);
assert(hole_rim_radius < bottle_floor);
assert(part == "all" || part == "body" || part == "text");
echo(bottles=rows*columns, bounds_mm=[width,depth+label_raise,height]);

$vpr = [65, 0, 360*$t];
$vpt = [width/2, depth/2, height/2];

module staircase() {
    for (row=[0:rows-1])
        translate([0,row*row_pitch,0])
            cube([width,row_pitch,top(row)]);
}

// Remove the outside of a quarter-cylinder along each front/top edge.
// This roundover changes only Y/Z, keeping both side planes flush.
module ledge_trim(row) {
    z = top(row);
    translate([-eps,row*row_pitch-eps,z-front_radius])
        difference() {
            cube([width+2*eps,front_radius+eps,front_radius+eps]);
            translate([-eps,front_radius+eps,0])
                rotate([0,90,0])
                    cylinder(h=width+4*eps,r=front_radius);
        }
}

// Revolved cutter: cylindrical recess with a true circular R1 entry lip.
module bottle_recess() {
    r = hole_width/2;
    f = hole_rim_radius;
    rotate_extrude(convexity=4)
        polygon(concat(
            [[0,-hole_depth],[r,-hole_depth],[r,-f]],
            [for (a=[0:5:90]) [r+f-f*cos(a),-f+f*sin(a)]],
            [[r+f,eps],[0,eps]]));
}

module open_underside() {
    // Each successive cavity reaches the back, forming one stepped void.
    // The lowest tread keeps its bottle floors; there is no bottom panel
    // enclosing the cavity beneath the upper steps.
    if (rows > 1)
        for (row=[1:rows-1])
            translate([-eps,row*row_pitch+shell_wall,-eps])
                cube([width+2*eps,
                      depth-shell_wall-(row*row_pitch+shell_wall),
                      row*step_rise+eps]);
}

module lettering_2d() {
    // Resize the actual glyph bounds rather than OpenSCAD's font em box.
    resize([0,label_height*label_glyph_ratio],auto=true)
        text(label,size=label_height,font=label_font,
             halign="center",valign="center",spacing=1);
}

module lettering(anchor_only=false) {
    center_z = (1+tread_thickness-front_radius)/2;
    // Local text X/Y become world X/Z; extrusion points toward -Y.
    translate([width/2,label_anchor,center_z])
        rotate([90,0,0])
            linear_extrude(height=label_anchor+(anchor_only ? eps : label_raise),
                           convexity=10)
                lettering_2d();
}

module rack_body() {
    difference() {
        staircase();
        for (row=[0:rows-1]) ledge_trim(row);
        for (row=[0:rows-1],column=[0:columns-1])
            translate([end_margin+hole_width/2+column*column_pitch,
                       (row+0.5)*row_pitch,top(row)])
                bottle_recess();
        open_underside();
        lettering(anchor_only=true);
    }
}

module PolishRack() {
    if (part == "all" || part == "body")
        color([247/255,140/255,185/255]) rack_body();
    if (part == "all" || part == "text")
        color([20/255,20/255,20/255]) lettering();
}
PolishRack();
