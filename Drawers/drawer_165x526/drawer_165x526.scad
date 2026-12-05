/*
  Drawer 165 x 526 -- millimeters, self-contained OpenSCAD.

  Part 1 has EXACT 490 x 110 mm internal plan dimensions. The spare space is
  divided into two side bins and one shallow full-width back bin.
  All bins are 65 mm high outside / 63 mm clear above their 2 mm floors.
  Walls are 2 mm. Inside/outside plan corners are R3; both top edges have
  R0.8 roundovers. Bottom edges remain flat.

  The long bin (494 mm outside) is split at its long-axis midpoint so each
  half fits the plate (H2D 325 x 320 mm). Joinery matches drawer_553x526_2: three
  floor dovetails plus a vertical dovetail in each side wall. Half A carries
  the male keys; lower half B straight down onto A. Side walls are thickened
  inward to 8 mm over a 32 mm pad at the seam, so the 110 mm clear width is
  locally 98 mm there; the 490 x 110 interior is unchanged elsewhere.
  Joints use 0.25 mm clearance per XY mating face and a 0.2 mm body seam.
  Side sockets have a 2 mm roof; the male rails stop below the rim.

  Leave part=0 for the full layout, or select 1..4 for a single upright bin
  at the origin before exporting STL. For part 1, section 1 = half A,
  section 2 = half B, section 0 = assembled preview (not a print object).
  Labels and the drawer outline are preview-only. Five printable pieces.

  Run OpenSCAD outside the sandbox. Record CLI console output beside this
  file as drawer_165x526.log. No external libraries or support scripts.
*/

/* [Drawer and bins] */
drawer_width = 165;
drawer_depth = 526;
edge_clearance = 1;
bin_height = 65;
wall = 2;
floor_thickness = 2;
corner_radius = 3;
top_edge_radius = 0.8;
bin_gap = 0.2;
long_inner_length = 490;
long_inner_width = 110;
side_front_fraction = 0.5;         // [0.1:0.05:0.9]

/* [View and export] */
part = 0;                         // [0:4]
section = 1;                      // [0:Assembled preview, 1:Half A, 2:Half B]
// Preview-only vertical separation of the long-bin halves.
assembly_lift = 0;                // [0:5:90]
show_labels = true;
show_drawer_outline = true;

/* [Dovetail joints] */
plate_width = 325;                // Bambu H2D
plate_depth = 320;
split_part = 1;                   // the long bin
joint_clearance = 0.25;
seam_gap = 0.2;
joint_projection = 8;
joint_corner_radius = 0.4;
floor_key_neck = 8;
floor_key_head = 12;
side_pad_thickness = 8;
side_pad_length = 32;
side_key_neck = 3;
side_key_head = 5;
side_roof = 2;
vertical_clearance = 0.2;

/* [Hidden] */
$fn = $preview ? 40 : 96;
profile_segments = max(8, ceil($fn/4));
rim_segments = $preview ? 8 : 16;
eps = 0.01;
usable_width = drawer_width - 2*edge_clearance;
usable_depth = drawer_depth - 2*edge_clearance;
long_outer_width = long_inner_width + 2*wall;
long_outer_depth = long_inner_length + 2*wall;
side_x = long_outer_width + bin_gap;
side_outer_width = usable_width - side_x;
side_front_depth = (long_outer_depth-bin_gap)*side_front_fraction;
side_rear_depth = long_outer_depth-bin_gap-side_front_depth;
back_y = long_outer_depth + bin_gap;
back_outer_depth = usable_depth-back_y;

// Label, INTERNAL long side, INTERNAL short side.
bins = [
    ["Long bin", long_inner_length, long_inner_width],
    ["Side front", side_front_depth-2*wall, side_outer_width-2*wall],
    ["Side rear", side_rear_depth-2*wall, side_outer_width-2*wall],
    ["Back bin", usable_width-2*wall, back_outer_depth-2*wall]
];

// X/Y within the inset usable area, rotate 90 degrees. Front is Y=0.
placements = [
    [0, 0, true],
    [side_x, 0, true],
    [side_x, side_front_depth+bin_gap, true],
    [0, back_y, false]
];

function outside_length(i) = bins[i][1] + 2*wall;
function outside_width(i) = bins[i][2] + 2*wall;
function placed_width(i) = placements[i][2] ? outside_width(i) : outside_length(i);
function placed_depth(i) = placements[i][2] ? outside_length(i) : outside_width(i);
function separated(i,j) =
    placements[i][0]+placed_width(i)+bin_gap <= placements[j][0]+eps ||
    placements[j][0]+placed_width(j)+bin_gap <= placements[i][0]+eps ||
    placements[i][1]+placed_depth(i)+bin_gap <= placements[j][1]+eps ||
    placements[j][1]+placed_depth(j)+bin_gap <= placements[i][1]+eps;

assert(part >= 0 && part <= 4 && part == floor(part), "part must be 0..4");
assert(section >= 0 && section <= 2 && section == floor(section),
       "section must be 0 (assembled), 1 (A), or 2 (B)");
assert(wall > 0 && floor_thickness > 0 && floor_thickness < bin_height);
assert(corner_radius > 0 && edge_clearance >= 0 && bin_gap >= 0);
assert(top_edge_radius >= 0 && top_edge_radius < wall/2);
assert(top_edge_radius < corner_radius && top_edge_radius < bin_height-floor_thickness);
assert(side_front_fraction > 0 && side_front_fraction < 1);
assert(long_inner_length == 490 && long_inner_width == 110,
       "The required long bin must keep its exact 490 x 110 mm interior");
for (i=[0:len(bins)-1]) {
    assert(min(bins[i][1],bins[i][2]) >= 2*corner_radius,
           str("Insufficient remaining space for ",bins[i][0]));
    assert(placements[i][0]>=0 && placements[i][1]>=0);
    assert(placements[i][0]+placed_width(i)<=usable_width+eps);
    assert(placements[i][1]+placed_depth(i)<=usable_depth+eps);
    if (i<len(bins)-1)
        for (j=[i+1:len(bins)-1])
            assert(separated(i,j),str("Bins collide: ",i+1," / ",j+1));
    echo(part=i+1,name=bins[i][0],
         inside=[bins[i][1],bins[i][2],bin_height-floor_thickness],
         outside=[outside_length(i),outside_width(i),bin_height]);
}
echo(drawer=[drawer_width,drawer_depth],usable=[usable_width,usable_depth],
     wall=wall,floor=floor_thickness,plan_corner_radius=corner_radius,
     top_edge_radius=top_edge_radius);

function fits_plate(length, width) =
    (length <= plate_width && width <= plate_depth) ||
    (width <= plate_width && length <= plate_depth);
function needs_split(i) = i == split_part-1;
function split_x(i) = outside_length(i)/2;
function half_length(i, half) = half == 1
    ? split_x(i)+joint_projection : split_x(i)-seam_gap/2;
function floor_key_centers(i) = [for (f=[0.25, 0.5, 0.75]) outside_width(i)*f];

assert(joint_clearance > 0 && seam_gap > 0 && joint_projection > 0);
assert(side_pad_thickness > side_key_head+2*joint_clearance+2,
       "Dovetail socket needs at least 1 mm retaining cheeks");
assert(side_pad_length/2 > joint_projection+joint_clearance+corner_radius);
assert(side_key_head > side_key_neck && floor_key_head > floor_key_neck);
assert(side_roof > vertical_clearance && side_roof < bin_height-floor_thickness);
assert(joint_corner_radius > 0 && joint_corner_radius < side_key_neck/2);
for (i=[0:len(bins)-1]) {
    if (needs_split(i)) {
        assert(fits_plate(half_length(i,1), outside_width(i)) &&
               fits_plate(half_length(i,2), outside_width(i)),
               str("Split halves exceed plate: bin ", i+1));
        assert(outside_width(i)/4-floor_key_head/2-joint_clearance >
               side_pad_thickness+wall, "Floor key collides with side pad");
        echo(split_bin=i+1, midpoint=split_x(i),
             half_A=[half_length(i,1), outside_width(i), bin_height],
             half_B=[half_length(i,2), outside_width(i), bin_height],
             floor_dovetails=3, side_dovetails=2,
             seam_clear_width=bins[i][2]-2*(side_pad_thickness-wall));
    } else {
        assert(fits_plate(outside_length(i), outside_width(i)),
               str("Bin exceeds plate: ", bins[i][0]));
    }
}

// Circular plan corners. Their centers stay fixed while the rim profile
// shrinks the outside radius and enlarges the inside radius at the top.
function plan_arcs(i,inside=false) =
    let(length=inside ? bins[i][1] : outside_length(i),
        width=inside ? bins[i][2] : outside_width(i),r=corner_radius)
    [
        [r,r,180,270],
        [length-r,r,270,360],
        [length-r,width-r,0,90],
        [r,width-r,90,180]
    ];

function outline_points(i, inside=false, rim_offset=0) =
    let(origin=inside ? wall : 0, delta=inside ? rim_offset : -rim_offset)
    [for (arc=plan_arcs(i, inside)) for (j=[0:profile_segments])
        let(angle=arc[2]+(arc[3]-arc[2])*j/profile_segments,
            radius=corner_radius+(arc[3] > arc[2] ? delta : -delta))
        [origin+arc[0]+radius*cos(angle), origin+arc[1]+radius*sin(angle)]];

function rim_vertex(layer, inside, vertex, count) =
    layer*2*count+(inside ? count : 0)+(vertex % count);
function reverse_face(face) = [for (i=[len(face)-1:-1:0]) face[i]];

// One continuous solid for floor, straight walls and rounded rim. Avoids
// float slivers where an extrusion would meet a separate rim at the seam cut.
module bin(i) {
    r = top_edge_radius;
    count = len(outline_points(i));
    segments = r > 0 ? rim_segments : 0;
    layers = segments+2;
    points = [for (layer=[0:layers-1])
        let(angle=layer == 0 || segments == 0 ? 0 : 90*(layer-1)/segments,
            inset=layer == 0 ? 0 : r*(1-cos(angle)))
        for (inside=[false, true])
            let(z=layer == 0 ? (inside ? floor_thickness : 0)
                             : bin_height-r+r*sin(angle))
            for (p=outline_points(i, inside, inset)) [p[0], p[1], z]];
    right_hand_faces = concat(
        [for (k=[0:layers-2]) for (j=[0:count-1])
            [rim_vertex(k,false,j,count), rim_vertex(k,false,j+1,count),
             rim_vertex(k+1,false,j+1,count), rim_vertex(k+1,false,j,count)]],
        [for (k=[0:layers-2]) for (j=[0:count-1])
            [rim_vertex(k,true,j+1,count), rim_vertex(k,true,j,count),
             rim_vertex(k+1,true,j,count), rim_vertex(k+1,true,j+1,count)]],
        [[for (j=[count-1:-1:0]) rim_vertex(0,false,j,count)]],
        [[for (j=[0:count-1]) rim_vertex(0,true,j,count)]],
        [for (j=[0:count-1])
            [rim_vertex(layers-1,false,j,count), rim_vertex(layers-1,false,j+1,count),
             rim_vertex(layers-1,true,j+1,count), rim_vertex(layers-1,true,j,count)]]
    );
    // OpenSCAD polyhedron faces use clockwise order viewed from outside.
    polyhedron(points=points, faces=[for (face=right_hand_faces) reverse_face(face)],
               convexity=10);
}

// Local inward wall pads at the seam, with matching R3 corners and top rim.
function pad_points(inset=0) =
    [for (arc=[
        [corner_radius, corner_radius, 180, 270],
        [side_pad_length-corner_radius, corner_radius, 270, 360],
        [side_pad_length-corner_radius, side_pad_thickness-corner_radius, 0, 90],
        [corner_radius, side_pad_thickness-corner_radius, 90, 180]
    ]) for (j=[0:profile_segments])
        let(angle=arc[2]+(arc[3]-arc[2])*j/profile_segments,
            radius=corner_radius-inset)
            [arc[0]+radius*cos(angle), arc[1]+radius*sin(angle)]];

module side_pad() {
    count = len(pad_points());
    layers = rim_segments+2;
    r = top_edge_radius;
    points = [for (layer=[0:layers-1])
        let(angle=layer == 0 ? 0 : 90*(layer-1)/rim_segments,
            inset=r*(1-cos(angle)),
            z=layer == 0 ? 0 : bin_height-r+r*sin(angle))
            for (p=pad_points(inset)) [p[0], p[1], z]];
    faces = concat(
        [[for (j=[0:count-1]) j]],
        [for (k=[0:layers-2]) for (j=[0:count-1])
            [k*count+j, (k+1)*count+j,
             (k+1)*count+(j+1)%count, k*count+(j+1)%count]],
        [[for (j=[count-1:-1:0]) (layers-1)*count+j]]
    );
    if (r > 0)
        polyhedron(points=points, faces=faces, convexity=10);
    else
        linear_extrude(height=bin_height) polygon(points=pad_points());
}

module reinforced_bin(i) {
    union() {
        bin(i);
        for (y=[0, outside_width(i)-side_pad_thickness])
            translate([split_x(i)-side_pad_length/2, y, 0]) side_pad();
    }
}

// Rounded dovetail whose head widens away from the seam; root overlaps A by
// 3 mm. The same outline, offset by the clearance, cuts B's sockets.
module dovetail_outline(neck, head) {
    offset(r=joint_corner_radius)
        offset(delta=-joint_corner_radius)
            polygon(points=[[-3,-neck/2], [0,-neck/2],
                            [joint_projection,-head/2],
                            [joint_projection,head/2],
                            [0,neck/2], [-3,neck/2]]);
}

module joint_keys(i, socket=false) {
    for (y=floor_key_centers(i))
        translate([split_x(i), y, socket ? -eps : 0])
            linear_extrude(height=floor_thickness+(socket ? 2*eps : 0))
                offset(delta=socket ? joint_clearance : 0)
                    dovetail_outline(floor_key_neck, floor_key_head);
    for (y=[side_pad_thickness/2, outside_width(i)-side_pad_thickness/2])
        translate([split_x(i), y, socket ? -eps : 0])
            linear_extrude(height=bin_height-side_roof+
                (socket ? vertical_clearance+eps : 0))
                offset(delta=socket ? joint_clearance : 0)
                    dovetail_outline(side_key_neck, side_key_head);
}

// A owns all male keys; B has open-bottom sockets with a short roof below the
// rim. Both halves print upright; floor tabs sit on the build plate.
module bin_half(i, half) {
    if (half == 1) {
        union() {
            intersection() {
                reinforced_bin(i);
                translate([-eps,-eps,-eps])
                    cube([split_x(i)-seam_gap/2+eps,
                          outside_width(i)+2*eps, bin_height+2*eps]);
            }
            joint_keys(i);
        }
    } else {
        difference() {
            intersection() {
                reinforced_bin(i);
                translate([split_x(i)+seam_gap/2,-eps,-eps])
                    cube([outside_length(i), outside_width(i)+2*eps,
                          bin_height+2*eps]);
            }
            joint_keys(i, socket=true);
        }
    }
}

module assembled_bin(i, col) {
    if (needs_split(i)) {
        color(col) bin_half(i,1);
        color(col*1.3)
            translate([0,0,$preview ? assembly_lift : 0]) bin_half(i,2);
    } else {
        color(col) bin(i);
    }
}

module oriented_bin(i, col) {
    if (placements[i][2])
        translate([outside_width(i),0,0]) rotate([0,0,90]) assembled_bin(i, col);
    else
        assembled_bin(i, col);
}

module preview_label(i) {
    translate([edge_clearance+placements[i][0]+placed_width(i)/2,
               edge_clearance+placements[i][1]+placed_depth(i)/2,
               bin_height+0.15])
        rotate([0,0,placements[i][2] ? 90 : 0])
            color([0.97,0.96,0.91])
                linear_extrude(height=0.1)
                    text(str(i+1,": ",bins[i][0],"  ",bins[i][1]," x ",bins[i][2]),
                         size=i==3 ? 4.5 : 6.5,font="Arial:style=Bold",
                         halign="center",valign="center");
}

module drawer_outline() {
    color([0.45,0.45,0.45,0.8])
        translate([-0.5,-0.5,-0.5])
            linear_extrude(height=0.2)
                difference() {
                    square([drawer_width+1,drawer_depth+1]);
                    translate([0.5,0.5]) square([drawer_width,drawer_depth]);
                }
    color([0.15,0.15,0.15])
        translate([drawer_width/2,-11,0])
            linear_extrude(height=0.1)
                text("FRONT -- 165 x 526 mm",size=5,font="Arial",
                     halign="center",valign="center");
}

if (part==0) {
    for (i=[0:len(bins)-1]) {
        translate([edge_clearance+placements[i][0],
                   edge_clearance+placements[i][1],0])
            oriented_bin(i, i==0 ? [0.40,0.25,0.14] : [0.12,0.42,0.43]);
        if ($preview && show_labels) preview_label(i);
    }
    if ($preview && show_drawer_outline) drawer_outline();
} else {
    // Printable pieces are upright at (0,0,0), independent of drawer position.
    i = part-1;
    if (!needs_split(i)) {
        color([0.40,0.25,0.14]) bin(i);
    } else if (section == 0) {
        assembled_bin(i, [0.40,0.25,0.14]);
    } else {
        color([0.40,0.25,0.14])
            translate([section == 2 ? -split_x(i)-seam_gap/2 : 0, 0, 0])
                bin_half(i, section);
    }
}
