// Myri Built-in — full design snapshot from MyriBuiltin.py.
// All coordinates and dimensions are MILLIMETERS.
// X is right, negative Y projects into the room, Z is up.
// 147 parts in 17 assemblies. Dado grooves and tapered legs are solid geometry.
// Source wood photographs are represented by flat material palette colors.
// Photo figure and simulated light washes are absent from the source design.
// F5 previews material colors. This file requires no external files.
// Edits to the Fusion Python script do not automatically update this snapshot.

// Camera animation: View > Animate; FPS 20, Steps 200 (10 seconds per turn).
$vpr = [65, 0, 360 * $t];

/* [Display] */
show_mattress = true;
show_lighting = true;
assembly = "All"; // [All,D1,D2,D3,N1,N2,B1,B2,B3,H1,I1,D5,F1,F2,F3,I2,I3,I4]
// Leave empty for all parts; otherwise use an exact part name from below.
part_name = "";

// Uncheck individual parts below to see inside an assembly.

/* [D1 Desk lower surround] */
// Show this entire assembly.
show_assembly_d1 = true;
// D1 Desk lower surround left side.
show_d1_desk_lower_surround_left_side = true;
// D1 Desk lower surround right side.
show_d1_desk_lower_surround_right_side = true;
// D1 Desk lower surround top.
show_d1_desk_lower_surround_top = true;
// D1 Desk lower surround back.
show_d1_desk_lower_surround_back = true;
// D1 Desk lower surround top mounting brace.
show_d1_desk_lower_surround_top_mounting_brace = true;

/* [D2 Desk drawer pedestal] */
// Show this entire assembly.
show_assembly_d2 = true;
// D2 Desk drawer pedestal left side.
show_d2_desk_drawer_pedestal_left_side = true;
// D2 Desk drawer pedestal right side.
show_d2_desk_drawer_pedestal_right_side = true;
// D2 Desk drawer pedestal top.
show_d2_desk_drawer_pedestal_top = true;
// D2 Desk drawer pedestal bottom.
show_d2_desk_drawer_pedestal_bottom = true;
// D2 Desk drawer pedestal back.
show_d2_desk_drawer_pedestal_back = true;
// D2 Desk drawer pedestal top mounting brace.
show_d2_desk_drawer_pedestal_top_mounting_brace = true;
// Desk file drawer front.
show_d2_desk_file_drawer_front = true;
// Desk file drawer bottom.
show_d2_desk_file_drawer_bottom = true;
// Desk file drawer side 1.
show_d2_desk_file_drawer_side_1 = true;
// Desk file drawer side 2.
show_d2_desk_file_drawer_side_2 = true;
// Desk file drawer end 1.
show_d2_desk_file_drawer_end_1 = true;
// Desk file drawer end 2.
show_d2_desk_file_drawer_end_2 = true;
// Desk drawer 2 front.
show_d2_desk_drawer_2_front = true;
// Desk drawer 2 bottom.
show_d2_desk_drawer_2_bottom = true;
// Desk drawer 2 side 1.
show_d2_desk_drawer_2_side_1 = true;
// Desk drawer 2 side 2.
show_d2_desk_drawer_2_side_2 = true;
// Desk drawer 2 end 1.
show_d2_desk_drawer_2_end_1 = true;
// Desk drawer 2 end 2.
show_d2_desk_drawer_2_end_2 = true;
// Desk drawer 3 front.
show_d2_desk_drawer_3_front = true;
// Desk drawer 3 bottom.
show_d2_desk_drawer_3_bottom = true;
// Desk drawer 3 side 1.
show_d2_desk_drawer_3_side_1 = true;
// Desk drawer 3 side 2.
show_d2_desk_drawer_3_side_2 = true;
// Desk drawer 3 end 1.
show_d2_desk_drawer_3_end_1 = true;
// Desk drawer 3 end 2.
show_d2_desk_drawer_3_end_2 = true;
// D2 Desk drawer pedestal left side purpleheart frame.
show_d2_desk_drawer_pedestal_left_side_purpleheart_frame = true;
// D2 Desk drawer pedestal right side purpleheart frame.
show_d2_desk_drawer_pedestal_right_side_purpleheart_frame = true;
// D2 Desk drawer pedestal bottom purpleheart frame.
show_d2_desk_drawer_pedestal_bottom_purpleheart_frame = true;
// D2 Desk drawer pedestal top purpleheart frame.
show_d2_desk_drawer_pedestal_top_purpleheart_frame = true;

/* [D3 Desk full-width upper] */
// Show this entire assembly.
show_assembly_d3 = true;
// D3 Desk full-width upper left side.
show_d3_desk_full_width_upper_left_side = true;
// D3 Desk full-width upper right side.
show_d3_desk_full_width_upper_right_side = true;
// D3 Desk full-width upper top.
show_d3_desk_full_width_upper_top = true;
// D3 Desk full-width upper shelf 1.
show_d3_desk_full_width_upper_shelf_1 = true;
// D3 Desk full-width upper back.
show_d3_desk_full_width_upper_back = true;
// D3 Desk full-width upper top mounting brace.
show_d3_desk_full_width_upper_top_mounting_brace = true;
// D3 Desk full-width upper shelf 1 purpleheart frame.
show_d3_desk_full_width_upper_shelf_1_purpleheart_frame = true;

/* [N1 Nightstand drawers] */
// Show this entire assembly.
show_assembly_n1 = true;
// N1 Nightstand drawers left side.
show_n1_nightstand_drawers_left_side = true;
// N1 Nightstand drawers right side.
show_n1_nightstand_drawers_right_side = true;
// N1 Nightstand drawers top.
show_n1_nightstand_drawers_top = true;
// N1 Nightstand drawers bottom.
show_n1_nightstand_drawers_bottom = true;
// N1 Nightstand drawers back.
show_n1_nightstand_drawers_back = true;
// N1 Nightstand drawers top mounting brace.
show_n1_nightstand_drawers_top_mounting_brace = true;
// Nightstand drawer front 1.
show_n1_nightstand_drawer_front_1 = true;
// Nightstand drawer 1 bottom.
show_n1_nightstand_drawer_1_bottom = true;
// Nightstand drawer 1 side 1.
show_n1_nightstand_drawer_1_side_1 = true;
// Nightstand drawer 1 side 2.
show_n1_nightstand_drawer_1_side_2 = true;
// Nightstand drawer 1 end 1.
show_n1_nightstand_drawer_1_end_1 = true;
// Nightstand drawer 1 end 2.
show_n1_nightstand_drawer_1_end_2 = true;
// Nightstand drawer front 2.
show_n1_nightstand_drawer_front_2 = true;
// Nightstand drawer 2 bottom.
show_n1_nightstand_drawer_2_bottom = true;
// Nightstand drawer 2 side 1.
show_n1_nightstand_drawer_2_side_1 = true;
// Nightstand drawer 2 side 2.
show_n1_nightstand_drawer_2_side_2 = true;
// Nightstand drawer 2 end 1.
show_n1_nightstand_drawer_2_end_1 = true;
// Nightstand drawer 2 end 2.
show_n1_nightstand_drawer_2_end_2 = true;
// Nightstand drawer front 3.
show_n1_nightstand_drawer_front_3 = true;
// Nightstand drawer 3 bottom.
show_n1_nightstand_drawer_3_bottom = true;
// Nightstand drawer 3 side 1.
show_n1_nightstand_drawer_3_side_1 = true;
// Nightstand drawer 3 side 2.
show_n1_nightstand_drawer_3_side_2 = true;
// Nightstand drawer 3 end 1.
show_n1_nightstand_drawer_3_end_1 = true;
// Nightstand drawer 3 end 2.
show_n1_nightstand_drawer_3_end_2 = true;
// N1 Nightstand drawers bottom purpleheart frame.
show_n1_nightstand_drawers_bottom_purpleheart_frame = true;
// N1 Nightstand drawers top purpleheart frame.
show_n1_nightstand_drawers_top_purpleheart_frame = true;

/* [N2 Nightstand open shelves] */
// Show this entire assembly.
show_assembly_n2 = true;
// N2 Nightstand open shelves left side.
show_n2_nightstand_open_shelves_left_side = true;
// N2 Nightstand open shelves right side.
show_n2_nightstand_open_shelves_right_side = true;
// N2 Nightstand open shelves top.
show_n2_nightstand_open_shelves_top = true;
// N2 Nightstand open shelves shelf 1.
show_n2_nightstand_open_shelves_shelf_1 = true;
// N2 Nightstand open shelves shelf 2.
show_n2_nightstand_open_shelves_shelf_2 = true;
// N2 Nightstand open shelves shelf 3.
show_n2_nightstand_open_shelves_shelf_3 = true;
// N2 Nightstand open shelves back.
show_n2_nightstand_open_shelves_back = true;
// N2 Nightstand open shelves top mounting brace.
show_n2_nightstand_open_shelves_top_mounting_brace = true;
// N2 Nightstand open shelves shelf 1 purpleheart frame.
show_n2_nightstand_open_shelves_shelf_1_purpleheart_frame = true;
// N2 Nightstand open shelves shelf 2 purpleheart frame.
show_n2_nightstand_open_shelves_shelf_2_purpleheart_frame = true;
// N2 Nightstand open shelves shelf 3 purpleheart frame.
show_n2_nightstand_open_shelves_shelf_3_purpleheart_frame = true;
// N2 Nightstand open shelves top purpleheart frame.
show_n2_nightstand_open_shelves_top_purpleheart_frame = true;

/* [B1 Bridge cabinet] */
// Show this entire assembly.
show_assembly_b1 = true;
// B1 Bridge cabinet left side.
show_b1_bridge_cabinet_left_side = true;
// B1 Bridge cabinet right side.
show_b1_bridge_cabinet_right_side = true;
// B1 Bridge cabinet top.
show_b1_bridge_cabinet_top = true;
// B1 Bridge cabinet bottom.
show_b1_bridge_cabinet_bottom = true;
// B1 Bridge cabinet back.
show_b1_bridge_cabinet_back = true;
// B1 Bridge cabinet top mounting brace.
show_b1_bridge_cabinet_top_mounting_brace = true;
// Bridge door 1.
show_b1_bridge_door_1 = true;

/* [B2 Bridge cabinet] */
// Show this entire assembly.
show_assembly_b2 = true;
// B2 Bridge cabinet left side.
show_b2_bridge_cabinet_left_side = true;
// B2 Bridge cabinet right side.
show_b2_bridge_cabinet_right_side = true;
// B2 Bridge cabinet top.
show_b2_bridge_cabinet_top = true;
// B2 Bridge cabinet bottom.
show_b2_bridge_cabinet_bottom = true;
// B2 Bridge cabinet back.
show_b2_bridge_cabinet_back = true;
// B2 Bridge cabinet top mounting brace.
show_b2_bridge_cabinet_top_mounting_brace = true;
// Bridge door 2.
show_b2_bridge_door_2 = true;

/* [B3 Bridge cabinet] */
// Show this entire assembly.
show_assembly_b3 = true;
// B3 Bridge cabinet left side.
show_b3_bridge_cabinet_left_side = true;
// B3 Bridge cabinet right side.
show_b3_bridge_cabinet_right_side = true;
// B3 Bridge cabinet top.
show_b3_bridge_cabinet_top = true;
// B3 Bridge cabinet bottom.
show_b3_bridge_cabinet_bottom = true;
// B3 Bridge cabinet back.
show_b3_bridge_cabinet_back = true;
// B3 Bridge cabinet top mounting brace.
show_b3_bridge_cabinet_top_mounting_brace = true;
// Bridge door 3.
show_b3_bridge_door_3 = true;

/* [H1 Open headboard carcass] */
// Show this entire assembly.
show_assembly_h1 = true;
// H1 Open headboard carcass back.
show_h1_open_headboard_carcass_back = true;
// H1 Open headboard carcass top mounting brace.
show_h1_open_headboard_carcass_top_mounting_brace = true;
// H1 Open headboard carcass top cap.
show_h1_open_headboard_carcass_top_cap = true;
// H1 Open headboard carcass bottom.
show_h1_open_headboard_carcass_bottom = true;
// Headboard purpleheart bed attachment cross brace.
show_h1_headboard_purpleheart_bed_attachment_cross_brace = true;
// H1 Open headboard carcass side 1.
show_h1_open_headboard_carcass_side_1 = true;
// H1 Open headboard carcass side 2.
show_h1_open_headboard_carcass_side_2 = true;
// H1 Open headboard carcass purpleheart bottom frame.
show_h1_open_headboard_carcass_purpleheart_bottom_frame = true;

/* [I1 Site-installed top, trim and lighting] */
// Show this entire assembly.
show_assembly_i1 = true;
// Desk top.
show_i1_desk_top = true;
// Desk LED.
show_i1_desk_led = true;
// Nightstand LED.
show_i1_nightstand_led = true;

/* [D5 Desk right support panel] */
// Show this entire assembly.
show_assembly_d5 = true;
// Desk right walnut plywood support.
show_d5_desk_right_walnut_plywood_support = true;
// Desk right support purpleheart face frame.
show_d5_desk_right_support_purpleheart_face_frame = true;

/* [F1 Bed left rail and ledge] */
// Show this entire assembly.
show_assembly_f1 = true;
// Bed left rail.
show_f1_bed_left_rail = true;
// Bed left slat ledge.
show_f1_bed_left_slat_ledge = true;

/* [F2 Bed right rail and ledge] */
// Show this entire assembly.
show_assembly_f2 = true;
// Bed right rail.
show_f2_bed_right_rail = true;
// Bed right slat ledge.
show_f2_bed_right_slat_ledge = true;

/* [F3 Bed foot assembly] */
// Show this entire assembly.
show_assembly_f3 = true;
// Bed footboard.
show_f3_bed_footboard = true;
// Bed front left leg.
show_f3_bed_front_left_leg = true;
// Bed front right leg.
show_f3_bed_front_right_leg = true;

/* [I2 Bed parts - assemble in room] */
// Show this entire assembly.
show_assembly_i2 = true;
// Bed head rail.
show_i2_bed_head_rail = true;
// Bed center slat ledge.
show_i2_bed_center_slat_ledge = true;
// Full mattress.
show_i2_full_mattress = true;
// Bed bridge LED.
show_i2_bed_bridge_led = true;
// Maple solid bed slat 1.
show_i2_maple_solid_bed_slat_1 = true;
// Maple solid bed slat 2.
show_i2_maple_solid_bed_slat_2 = true;
// Maple solid bed slat 3.
show_i2_maple_solid_bed_slat_3 = true;
// Maple solid bed slat 4.
show_i2_maple_solid_bed_slat_4 = true;
// Maple solid bed slat 5.
show_i2_maple_solid_bed_slat_5 = true;
// Maple solid bed slat 6.
show_i2_maple_solid_bed_slat_6 = true;
// Maple solid bed slat 7.
show_i2_maple_solid_bed_slat_7 = true;
// Maple solid bed slat 8.
show_i2_maple_solid_bed_slat_8 = true;
// Maple solid bed slat 9.
show_i2_maple_solid_bed_slat_9 = true;
// Maple solid bed slat 10.
show_i2_maple_solid_bed_slat_10 = true;
// Maple solid bed slat 11.
show_i2_maple_solid_bed_slat_11 = true;
// Maple solid bed slat 12.
show_i2_maple_solid_bed_slat_12 = true;
// Maple solid bed slat 13.
show_i2_maple_solid_bed_slat_13 = true;
// Maple solid bed slat 14.
show_i2_maple_solid_bed_slat_14 = true;

/* [I3 Shared face frames - fit after installation] */
// Show this entire assembly.
show_assembly_i3 = true;
// Shared purpleheart stile 1.
show_i3_shared_purpleheart_stile_1 = true;
// Shared purpleheart stile 2.
show_i3_shared_purpleheart_stile_2 = true;
// Bed bridge purpleheart stile 1.
show_i3_bed_bridge_purpleheart_stile_1 = true;
// Bed bridge purpleheart stile 2.
show_i3_bed_bridge_purpleheart_stile_2 = true;
// Far left continuous purpleheart stile.
show_i3_far_left_continuous_purpleheart_stile = true;
// Far right continuous purpleheart stile.
show_i3_far_right_continuous_purpleheart_stile = true;

/* [I4 Shared horizontal face frames - fit after installation] */
// Show this entire assembly.
show_assembly_i4 = true;
// Desk continuous horizontal purpleheart face frame.
show_i4_desk_continuous_horizontal_purpleheart_face_frame = true;
// Desk top continuous horizontal purpleheart face frame.
show_i4_desk_top_continuous_horizontal_purpleheart_face_frame = true;
// Bed continuous horizontal purpleheart face frame.
show_i4_bed_continuous_horizontal_purpleheart_face_frame = true;
// Bed top continuous horizontal purpleheart face frame.
show_i4_bed_top_continuous_horizontal_purpleheart_face_frame = true;

/* [Hidden] */
$fn = 32;
eps = 0.0254;

// Dado = [thickness axis, slot axis, high edge, depth, start, slot width].
module dado_panel(s, dado) {
    a = dado[0];
    b = dado[1];
    cut_origin = [for (i=[0:2])
        i==a ? (dado[2] ? s[i]-dado[3] : -eps) :
        i==b ? dado[4] : -eps];
    cut_size = [for (i=[0:2])
        i==a ? dado[3]+eps : i==b ? dado[5] : s[i]+2*eps];
    difference() {
        cube(s);
        translate(cut_origin) cube(cut_size);
    }
}

module tapered_leg(s, inset) {
    bottom = [s[0]-2*inset[0], s[1]-2*inset[1]];
    assert(bottom[0]>0 && bottom[1]>0, "Invalid tapered leg dimensions");
    translate([s[0]/2,s[1]/2,0])
        linear_extrude(height=s[2],scale=[s[0]/bottom[0],s[1]/bottom[1]])
            square(bottom,center=true);
}

module part(name, pos, s, rgb, taper=[], dado=[], mattress=false, lighting=false) {
    if ((part_name=="" || part_name==name) &&
        (!mattress || show_mattress) && (!lighting || show_lighting))
        color(rgb) translate(pos)
            if (len(taper)>0) tapered_leg(s,taper);
            else if (len(dado)>0) dado_panel(s,dado);
            else cube(s);
}

// D1 Desk lower surround; 5 parts; shop-built: true
module assembly_D1() {
    // Material: walnut_plywood; grain: z
    if (show_d1_desk_lower_surround_left_side) part("D1 Desk lower surround left side", [0.0,-330.2,0.0], [19.05,330.2,1238.25], [0.4196078431372549,0.27450980392156865,0.17647058823529413], [], [0,1,true,6.35,304.8,6.35], false, false);
    // Material: walnut_plywood; grain: z
    if (show_d1_desk_lower_surround_right_side) part("D1 Desk lower surround right side", [1139.825,-330.2,0.0], [19.05,330.2,1238.25], [0.4196078431372549,0.27450980392156865,0.17647058823529413], [], [0,1,false,6.35,304.8,6.35], false, false);
    // Material: walnut_plywood; grain: x
    if (show_d1_desk_lower_surround_top) part("D1 Desk lower surround top", [19.05,-330.2,1219.2], [1120.775,330.2,19.05], [0.4196078431372549,0.27450980392156865,0.17647058823529413], [], [2,1,false,6.35,304.8,6.35], false, false);
    // Material: walnut_plywood; grain: z
    if (show_d1_desk_lower_surround_back) part("D1 Desk lower surround back", [12.7,-25.4,0.0], [1133.475,6.35,1225.55], [0.4196078431372549,0.27450980392156865,0.17647058823529413], [], [], false, false);
    // Material: walnut_plywood; grain: x
    if (show_d1_desk_lower_surround_top_mounting_brace) part("D1 Desk lower surround top mounting brace", [19.05,-19.05,1143.0], [1120.775,19.05,76.2], [0.4196078431372549,0.27450980392156865,0.17647058823529413], [], [], false, false);
}

// D2 Desk drawer pedestal; 28 parts; shop-built: true
module assembly_D2() {
    // Material: walnut_plywood; grain: z
    if (show_d2_desk_drawer_pedestal_left_side) part("D2 Desk drawer pedestal left side", [25.4,-584.2,0.0], [19.05,558.8,742.95], [0.4196078431372549,0.27450980392156865,0.17647058823529413], [], [0,1,true,6.35,533.4,6.35], false, false);
    // Material: walnut_plywood; grain: z
    if (show_d2_desk_drawer_pedestal_right_side) part("D2 Desk drawer pedestal right side", [387.35,-584.2,0.0], [19.05,558.8,742.95], [0.4196078431372549,0.27450980392156865,0.17647058823529413], [], [0,1,false,6.35,533.4,6.35], false, false);
    // Material: walnut_plywood; grain: y
    if (show_d2_desk_drawer_pedestal_top) part("D2 Desk drawer pedestal top", [44.45,-584.2,723.9], [342.9,558.8,19.05], [0.4196078431372549,0.27450980392156865,0.17647058823529413], [], [2,1,false,6.35,533.4,6.35], false, false);
    // Material: walnut_plywood; grain: y
    if (show_d2_desk_drawer_pedestal_bottom) part("D2 Desk drawer pedestal bottom", [44.45,-584.2,0.0], [342.9,558.8,19.05], [0.4196078431372549,0.27450980392156865,0.17647058823529413], [], [2,1,true,6.35,533.4,6.35], false, false);
    // Material: walnut_plywood; grain: z
    if (show_d2_desk_drawer_pedestal_back) part("D2 Desk drawer pedestal back", [38.1,-50.8,12.7], [355.6,6.35,717.55], [0.4196078431372549,0.27450980392156865,0.17647058823529413], [], [], false, false);
    // Material: walnut_plywood; grain: x
    if (show_d2_desk_drawer_pedestal_top_mounting_brace) part("D2 Desk drawer pedestal top mounting brace", [44.45,-44.45,647.7], [342.9,19.05,76.2], [0.4196078431372549,0.27450980392156865,0.17647058823529413], [], [], false, false);
    // Material: purpleheart_solid; grain: z
    if (show_d2_desk_file_drawer_front) part("Desk file drawer front", [47.625,-603.25,22.225], [336.55,19.05,347.6625], [0.4117647058823529,0.19607843137254902,0.35294117647058826], [], [], false, false);
    // Material: baltic_birch_plywood; grain: y
    if (show_d2_desk_file_drawer_bottom) part("Desk file drawer bottom", [63.5,-577.85,47.625], [304.8,520.7,12.7], [0.8784313725490196,0.8117647058823529,0.6627450980392157], [], [], false, false);
    // Material: baltic_birch_plywood; grain: y
    if (show_d2_desk_file_drawer_side_1) part("Desk file drawer side 1", [57.15,-584.2,34.925], [12.7,533.4,322.2625], [0.8784313725490196,0.8117647058823529,0.6627450980392157], [], [0,2,true,6.35,12.7,12.7], false, false);
    // Material: baltic_birch_plywood; grain: y
    if (show_d2_desk_file_drawer_side_2) part("Desk file drawer side 2", [361.95,-584.2,34.925], [12.7,533.4,322.2625], [0.8784313725490196,0.8117647058823529,0.6627450980392157], [], [0,2,false,6.35,12.7,12.7], false, false);
    // Material: baltic_birch_plywood; grain: z
    if (show_d2_desk_file_drawer_end_1) part("Desk file drawer end 1", [69.85,-584.2,34.925], [292.1,12.7,322.2625], [0.8784313725490196,0.8117647058823529,0.6627450980392157], [], [1,2,true,6.35,12.7,12.7], false, false);
    // Material: baltic_birch_plywood; grain: z
    if (show_d2_desk_file_drawer_end_2) part("Desk file drawer end 2", [69.85,-63.5,34.925], [292.1,12.7,322.2625], [0.8784313725490196,0.8117647058823529,0.6627450980392157], [], [1,2,false,6.35,12.7,12.7], false, false);
    // Material: purpleheart_solid; grain: x
    if (show_d2_desk_drawer_2_front) part("Desk drawer 2 front", [47.625,-603.25,373.0625], [336.55,19.05,172.24375], [0.4117647058823529,0.19607843137254902,0.35294117647058826], [], [], false, false);
    // Material: baltic_birch_plywood; grain: y
    if (show_d2_desk_drawer_2_bottom) part("Desk drawer 2 bottom", [63.5,-577.85,398.4625], [304.8,520.7,12.7], [0.8784313725490196,0.8117647058823529,0.6627450980392157], [], [], false, false);
    // Material: baltic_birch_plywood; grain: y
    if (show_d2_desk_drawer_2_side_1) part("Desk drawer 2 side 1", [57.15,-584.2,385.7625], [12.7,533.4,146.84375], [0.8784313725490196,0.8117647058823529,0.6627450980392157], [], [0,2,true,6.35,12.7,12.7], false, false);
    // Material: baltic_birch_plywood; grain: y
    if (show_d2_desk_drawer_2_side_2) part("Desk drawer 2 side 2", [361.95,-584.2,385.7625], [12.7,533.4,146.84375], [0.8784313725490196,0.8117647058823529,0.6627450980392157], [], [0,2,false,6.35,12.7,12.7], false, false);
    // Material: baltic_birch_plywood; grain: x
    if (show_d2_desk_drawer_2_end_1) part("Desk drawer 2 end 1", [69.85,-584.2,385.7625], [292.1,12.7,146.84375], [0.8784313725490196,0.8117647058823529,0.6627450980392157], [], [1,2,true,6.35,12.7,12.7], false, false);
    // Material: baltic_birch_plywood; grain: x
    if (show_d2_desk_drawer_2_end_2) part("Desk drawer 2 end 2", [69.85,-63.5,385.7625], [292.1,12.7,146.84375], [0.8784313725490196,0.8117647058823529,0.6627450980392157], [], [1,2,false,6.35,12.7,12.7], false, false);
    // Material: purpleheart_solid; grain: x
    if (show_d2_desk_drawer_3_front) part("Desk drawer 3 front", [47.625,-603.25,548.48125], [336.55,19.05,172.24375], [0.4117647058823529,0.19607843137254902,0.35294117647058826], [], [], false, false);
    // Material: baltic_birch_plywood; grain: y
    if (show_d2_desk_drawer_3_bottom) part("Desk drawer 3 bottom", [63.5,-577.85,573.88125], [304.8,520.7,12.7], [0.8784313725490196,0.8117647058823529,0.6627450980392157], [], [], false, false);
    // Material: baltic_birch_plywood; grain: y
    if (show_d2_desk_drawer_3_side_1) part("Desk drawer 3 side 1", [57.15,-584.2,561.18125], [12.7,533.4,146.84375], [0.8784313725490196,0.8117647058823529,0.6627450980392157], [], [0,2,true,6.35,12.7,12.7], false, false);
    // Material: baltic_birch_plywood; grain: y
    if (show_d2_desk_drawer_3_side_2) part("Desk drawer 3 side 2", [361.95,-584.2,561.18125], [12.7,533.4,146.84375], [0.8784313725490196,0.8117647058823529,0.6627450980392157], [], [0,2,false,6.35,12.7,12.7], false, false);
    // Material: baltic_birch_plywood; grain: x
    if (show_d2_desk_drawer_3_end_1) part("Desk drawer 3 end 1", [69.85,-584.2,561.18125], [292.1,12.7,146.84375], [0.8784313725490196,0.8117647058823529,0.6627450980392157], [], [1,2,true,6.35,12.7,12.7], false, false);
    // Material: baltic_birch_plywood; grain: x
    if (show_d2_desk_drawer_3_end_2) part("Desk drawer 3 end 2", [69.85,-63.5,561.18125], [292.1,12.7,146.84375], [0.8784313725490196,0.8117647058823529,0.6627450980392157], [], [1,2,false,6.35,12.7,12.7], false, false);
    // Material: purpleheart_solid; grain: z
    if (show_d2_desk_drawer_pedestal_left_side_purpleheart_frame) part("D2 Desk drawer pedestal left side purpleheart frame", [25.4,-603.25,0.0], [19.05,19.05,742.95], [0.4117647058823529,0.19607843137254902,0.35294117647058826], [], [], false, false);
    // Material: purpleheart_solid; grain: z
    if (show_d2_desk_drawer_pedestal_right_side_purpleheart_frame) part("D2 Desk drawer pedestal right side purpleheart frame", [387.35,-603.25,0.0], [19.05,19.05,742.95], [0.4117647058823529,0.19607843137254902,0.35294117647058826], [], [], false, false);
    // Material: purpleheart_solid; grain: x
    if (show_d2_desk_drawer_pedestal_bottom_purpleheart_frame) part("D2 Desk drawer pedestal bottom purpleheart frame", [44.45,-603.25,0.0], [342.9,19.05,19.05], [0.4117647058823529,0.19607843137254902,0.35294117647058826], [], [], false, false);
    // Material: purpleheart_solid; grain: x
    if (show_d2_desk_drawer_pedestal_top_purpleheart_frame) part("D2 Desk drawer pedestal top purpleheart frame", [44.45,-603.25,723.9], [342.9,19.05,19.05], [0.4117647058823529,0.19607843137254902,0.35294117647058826], [], [], false, false);
}

// D3 Desk full-width upper; 7 parts; shop-built: true
module assembly_D3() {
    // Material: walnut_plywood; grain: z
    if (show_d3_desk_full_width_upper_left_side) part("D3 Desk full-width upper left side", [0.0,-330.2,1238.25], [19.05,330.2,1187.45], [0.4196078431372549,0.27450980392156865,0.17647058823529413], [], [0,1,true,6.35,304.8,6.35], false, false);
    // Material: walnut_plywood; grain: z
    if (show_d3_desk_full_width_upper_right_side) part("D3 Desk full-width upper right side", [1139.825,-330.2,1238.25], [19.05,330.2,1187.45], [0.4196078431372549,0.27450980392156865,0.17647058823529413], [], [0,1,false,6.35,304.8,6.35], false, false);
    // Material: walnut_plywood; grain: x
    if (show_d3_desk_full_width_upper_top) part("D3 Desk full-width upper top", [19.05,-330.2,2406.65], [1120.775,330.2,19.05], [0.4196078431372549,0.27450980392156865,0.17647058823529413], [], [2,1,false,6.35,304.8,6.35], false, false);
    // Material: walnut_plywood; grain: x
    if (show_d3_desk_full_width_upper_shelf_1) part("D3 Desk full-width upper shelf 1", [19.05,-330.2,1828.8], [1120.775,304.8,19.05], [0.4196078431372549,0.27450980392156865,0.17647058823529413], [], [], false, false);
    // Material: walnut_plywood; grain: z
    if (show_d3_desk_full_width_upper_back) part("D3 Desk full-width upper back", [12.7,-25.4,1238.25], [1133.475,6.35,1174.75], [0.4196078431372549,0.27450980392156865,0.17647058823529413], [], [], false, false);
    // Material: walnut_plywood; grain: x
    if (show_d3_desk_full_width_upper_top_mounting_brace) part("D3 Desk full-width upper top mounting brace", [19.05,-19.05,2330.45], [1120.775,19.05,76.2], [0.4196078431372549,0.27450980392156865,0.17647058823529413], [], [], false, false);
    // Material: purpleheart_solid; grain: x
    if (show_d3_desk_full_width_upper_shelf_1_purpleheart_frame) part("D3 Desk full-width upper shelf 1 purpleheart frame", [19.05,-349.25,1828.8], [1120.775,19.05,19.05], [0.4117647058823529,0.19607843137254902,0.35294117647058826], [], [], false, false);
}

// N1 Nightstand drawers; 26 parts; shop-built: true
module assembly_N1() {
    // Material: walnut_plywood; grain: z
    if (show_n1_nightstand_drawers_left_side) part("N1 Nightstand drawers left side", [2651.125,-330.2,0.0], [19.05,330.2,730.25], [0.4196078431372549,0.27450980392156865,0.17647058823529413], [], [0,1,true,6.35,304.8,6.35], false, false);
    // Material: walnut_plywood; grain: z
    if (show_n1_nightstand_drawers_right_side) part("N1 Nightstand drawers right side", [3232.15,-330.2,0.0], [19.05,330.2,730.25], [0.4196078431372549,0.27450980392156865,0.17647058823529413], [], [0,1,false,6.35,304.8,6.35], false, false);
    // Material: walnut_plywood; grain: x
    if (show_n1_nightstand_drawers_top) part("N1 Nightstand drawers top", [2670.175,-330.2,711.2], [561.975,330.2,19.05], [0.4196078431372549,0.27450980392156865,0.17647058823529413], [], [2,1,false,6.35,304.8,6.35], false, false);
    // Material: walnut_plywood; grain: x
    if (show_n1_nightstand_drawers_bottom) part("N1 Nightstand drawers bottom", [2670.175,-330.2,0.0], [561.975,330.2,19.05], [0.4196078431372549,0.27450980392156865,0.17647058823529413], [], [2,1,true,6.35,304.8,6.35], false, false);
    // Material: walnut_plywood; grain: z
    if (show_n1_nightstand_drawers_back) part("N1 Nightstand drawers back", [2663.825,-25.4,12.7], [574.675,6.35,704.85], [0.4196078431372549,0.27450980392156865,0.17647058823529413], [], [], false, false);
    // Material: walnut_plywood; grain: x
    if (show_n1_nightstand_drawers_top_mounting_brace) part("N1 Nightstand drawers top mounting brace", [2670.175,-19.05,635.0], [561.975,19.05,76.2], [0.4196078431372549,0.27450980392156865,0.17647058823529413], [], [], false, false);
    // Material: purpleheart_solid; grain: x
    if (show_n1_nightstand_drawer_front_1) part("Nightstand drawer front 1", [2673.35,-349.25,22.225], [555.625,19.05,226.4833333333], [0.4117647058823529,0.19607843137254902,0.35294117647058826], [], [], false, false);
    // Material: baltic_birch_plywood; grain: x
    if (show_n1_nightstand_drawer_1_bottom) part("Nightstand drawer 1 bottom", [2689.225,-323.85,47.625], [523.875,292.1,12.7], [0.8784313725490196,0.8117647058823529,0.6627450980392157], [], [], false, false);
    // Material: baltic_birch_plywood; grain: y
    if (show_n1_nightstand_drawer_1_side_1) part("Nightstand drawer 1 side 1", [2682.875,-330.2,34.925], [12.7,304.8,201.0833333333], [0.8784313725490196,0.8117647058823529,0.6627450980392157], [], [0,2,true,6.35,12.7,12.7], false, false);
    // Material: baltic_birch_plywood; grain: y
    if (show_n1_nightstand_drawer_1_side_2) part("Nightstand drawer 1 side 2", [3206.75,-330.2,34.925], [12.7,304.8,201.0833333333], [0.8784313725490196,0.8117647058823529,0.6627450980392157], [], [0,2,false,6.35,12.7,12.7], false, false);
    // Material: baltic_birch_plywood; grain: x
    if (show_n1_nightstand_drawer_1_end_1) part("Nightstand drawer 1 end 1", [2695.575,-330.2,34.925], [511.175,12.7,201.0833333333], [0.8784313725490196,0.8117647058823529,0.6627450980392157], [], [1,2,true,6.35,12.7,12.7], false, false);
    // Material: baltic_birch_plywood; grain: x
    if (show_n1_nightstand_drawer_1_end_2) part("Nightstand drawer 1 end 2", [2695.575,-38.1,34.925], [511.175,12.7,201.0833333333], [0.8784313725490196,0.8117647058823529,0.6627450980392157], [], [1,2,false,6.35,12.7,12.7], false, false);
    // Material: purpleheart_solid; grain: x
    if (show_n1_nightstand_drawer_front_2) part("Nightstand drawer front 2", [2673.35,-349.25,251.8833333333], [555.625,19.05,226.4833333333], [0.4117647058823529,0.19607843137254902,0.35294117647058826], [], [], false, false);
    // Material: baltic_birch_plywood; grain: x
    if (show_n1_nightstand_drawer_2_bottom) part("Nightstand drawer 2 bottom", [2689.225,-323.85,277.2833333333], [523.875,292.1,12.7], [0.8784313725490196,0.8117647058823529,0.6627450980392157], [], [], false, false);
    // Material: baltic_birch_plywood; grain: y
    if (show_n1_nightstand_drawer_2_side_1) part("Nightstand drawer 2 side 1", [2682.875,-330.2,264.5833333333], [12.7,304.8,201.0833333333], [0.8784313725490196,0.8117647058823529,0.6627450980392157], [], [0,2,true,6.35,12.7,12.7], false, false);
    // Material: baltic_birch_plywood; grain: y
    if (show_n1_nightstand_drawer_2_side_2) part("Nightstand drawer 2 side 2", [3206.75,-330.2,264.5833333333], [12.7,304.8,201.0833333333], [0.8784313725490196,0.8117647058823529,0.6627450980392157], [], [0,2,false,6.35,12.7,12.7], false, false);
    // Material: baltic_birch_plywood; grain: x
    if (show_n1_nightstand_drawer_2_end_1) part("Nightstand drawer 2 end 1", [2695.575,-330.2,264.5833333333], [511.175,12.7,201.0833333333], [0.8784313725490196,0.8117647058823529,0.6627450980392157], [], [1,2,true,6.35,12.7,12.7], false, false);
    // Material: baltic_birch_plywood; grain: x
    if (show_n1_nightstand_drawer_2_end_2) part("Nightstand drawer 2 end 2", [2695.575,-38.1,264.5833333333], [511.175,12.7,201.0833333333], [0.8784313725490196,0.8117647058823529,0.6627450980392157], [], [1,2,false,6.35,12.7,12.7], false, false);
    // Material: purpleheart_solid; grain: x
    if (show_n1_nightstand_drawer_front_3) part("Nightstand drawer front 3", [2673.35,-349.25,481.5416666667], [555.625,19.05,226.4833333333], [0.4117647058823529,0.19607843137254902,0.35294117647058826], [], [], false, false);
    // Material: baltic_birch_plywood; grain: x
    if (show_n1_nightstand_drawer_3_bottom) part("Nightstand drawer 3 bottom", [2689.225,-323.85,506.9416666667], [523.875,292.1,12.7], [0.8784313725490196,0.8117647058823529,0.6627450980392157], [], [], false, false);
    // Material: baltic_birch_plywood; grain: y
    if (show_n1_nightstand_drawer_3_side_1) part("Nightstand drawer 3 side 1", [2682.875,-330.2,494.2416666667], [12.7,304.8,201.0833333333], [0.8784313725490196,0.8117647058823529,0.6627450980392157], [], [0,2,true,6.35,12.7,12.7], false, false);
    // Material: baltic_birch_plywood; grain: y
    if (show_n1_nightstand_drawer_3_side_2) part("Nightstand drawer 3 side 2", [3206.75,-330.2,494.2416666667], [12.7,304.8,201.0833333333], [0.8784313725490196,0.8117647058823529,0.6627450980392157], [], [0,2,false,6.35,12.7,12.7], false, false);
    // Material: baltic_birch_plywood; grain: x
    if (show_n1_nightstand_drawer_3_end_1) part("Nightstand drawer 3 end 1", [2695.575,-330.2,494.2416666667], [511.175,12.7,201.0833333333], [0.8784313725490196,0.8117647058823529,0.6627450980392157], [], [1,2,true,6.35,12.7,12.7], false, false);
    // Material: baltic_birch_plywood; grain: x
    if (show_n1_nightstand_drawer_3_end_2) part("Nightstand drawer 3 end 2", [2695.575,-38.1,494.2416666667], [511.175,12.7,201.0833333333], [0.8784313725490196,0.8117647058823529,0.6627450980392157], [], [1,2,false,6.35,12.7,12.7], false, false);
    // Material: purpleheart_solid; grain: x
    if (show_n1_nightstand_drawers_bottom_purpleheart_frame) part("N1 Nightstand drawers bottom purpleheart frame", [2670.175,-349.25,0.0], [561.975,19.05,19.05], [0.4117647058823529,0.19607843137254902,0.35294117647058826], [], [], false, false);
    // Material: purpleheart_solid; grain: x
    if (show_n1_nightstand_drawers_top_purpleheart_frame) part("N1 Nightstand drawers top purpleheart frame", [2670.175,-349.25,711.2], [561.975,19.05,19.05], [0.4117647058823529,0.19607843137254902,0.35294117647058826], [], [], false, false);
}

// N2 Nightstand open shelves; 12 parts; shop-built: true
module assembly_N2() {
    // Material: walnut_plywood; grain: z
    if (show_n2_nightstand_open_shelves_left_side) part("N2 Nightstand open shelves left side", [2651.125,-330.2,730.25], [19.05,330.2,1695.45], [0.4196078431372549,0.27450980392156865,0.17647058823529413], [], [0,1,true,6.35,304.8,6.35], false, false);
    // Material: walnut_plywood; grain: z
    if (show_n2_nightstand_open_shelves_right_side) part("N2 Nightstand open shelves right side", [3232.15,-330.2,730.25], [19.05,330.2,1695.45], [0.4196078431372549,0.27450980392156865,0.17647058823529413], [], [0,1,false,6.35,304.8,6.35], false, false);
    // Material: walnut_plywood; grain: x
    if (show_n2_nightstand_open_shelves_top) part("N2 Nightstand open shelves top", [2670.175,-330.2,2406.65], [561.975,330.2,19.05], [0.4196078431372549,0.27450980392156865,0.17647058823529413], [], [2,1,false,6.35,304.8,6.35], false, false);
    // Material: walnut_plywood; grain: x
    if (show_n2_nightstand_open_shelves_shelf_1) part("N2 Nightstand open shelves shelf 1", [2670.175,-330.2,1143.0], [561.975,304.8,19.05], [0.4196078431372549,0.27450980392156865,0.17647058823529413], [], [], false, false);
    // Material: walnut_plywood; grain: x
    if (show_n2_nightstand_open_shelves_shelf_2) part("N2 Nightstand open shelves shelf 2", [2670.175,-330.2,1562.1], [561.975,304.8,19.05], [0.4196078431372549,0.27450980392156865,0.17647058823529413], [], [], false, false);
    // Material: walnut_plywood; grain: x
    if (show_n2_nightstand_open_shelves_shelf_3) part("N2 Nightstand open shelves shelf 3", [2670.175,-330.2,1981.2], [561.975,304.8,19.05], [0.4196078431372549,0.27450980392156865,0.17647058823529413], [], [], false, false);
    // Material: walnut_plywood; grain: z
    if (show_n2_nightstand_open_shelves_back) part("N2 Nightstand open shelves back", [2663.825,-25.4,730.25], [574.675,6.35,1682.75], [0.4196078431372549,0.27450980392156865,0.17647058823529413], [], [], false, false);
    // Material: walnut_plywood; grain: x
    if (show_n2_nightstand_open_shelves_top_mounting_brace) part("N2 Nightstand open shelves top mounting brace", [2670.175,-19.05,2330.45], [561.975,19.05,76.2], [0.4196078431372549,0.27450980392156865,0.17647058823529413], [], [], false, false);
    // Material: purpleheart_solid; grain: x
    if (show_n2_nightstand_open_shelves_shelf_1_purpleheart_frame) part("N2 Nightstand open shelves shelf 1 purpleheart frame", [2670.175,-349.25,1143.0], [561.975,19.05,19.05], [0.4117647058823529,0.19607843137254902,0.35294117647058826], [], [], false, false);
    // Material: purpleheart_solid; grain: x
    if (show_n2_nightstand_open_shelves_shelf_2_purpleheart_frame) part("N2 Nightstand open shelves shelf 2 purpleheart frame", [2670.175,-349.25,1562.1], [561.975,19.05,19.05], [0.4117647058823529,0.19607843137254902,0.35294117647058826], [], [], false, false);
    // Material: purpleheart_solid; grain: x
    if (show_n2_nightstand_open_shelves_shelf_3_purpleheart_frame) part("N2 Nightstand open shelves shelf 3 purpleheart frame", [2670.175,-349.25,1981.2], [561.975,19.05,19.05], [0.4117647058823529,0.19607843137254902,0.35294117647058826], [], [], false, false);
    // Material: purpleheart_solid; grain: x
    if (show_n2_nightstand_open_shelves_top_purpleheart_frame) part("N2 Nightstand open shelves top purpleheart frame", [2670.175,-349.25,2406.65], [561.975,19.05,19.05], [0.4117647058823529,0.19607843137254902,0.35294117647058826], [], [], false, false);
}

// B1 Bridge cabinet; 7 parts; shop-built: true
module assembly_B1() {
    // Material: walnut_plywood; grain: z
    if (show_b1_bridge_cabinet_left_side) part("B1 Bridge cabinet left side", [1158.875,-330.2,1828.8], [19.05,330.2,596.9], [0.4196078431372549,0.27450980392156865,0.17647058823529413], [], [0,1,true,6.35,304.8,6.35], false, false);
    // Material: walnut_plywood; grain: z
    if (show_b1_bridge_cabinet_right_side) part("B1 Bridge cabinet right side", [1637.2416666667,-330.2,1828.8], [19.05,330.2,596.9], [0.4196078431372549,0.27450980392156865,0.17647058823529413], [], [0,1,false,6.35,304.8,6.35], false, false);
    // Material: walnut_plywood; grain: x
    if (show_b1_bridge_cabinet_top) part("B1 Bridge cabinet top", [1177.925,-330.2,2406.65], [459.3166666667,330.2,19.05], [0.4196078431372549,0.27450980392156865,0.17647058823529413], [], [2,1,false,6.35,304.8,6.35], false, false);
    // Material: walnut_plywood; grain: x
    if (show_b1_bridge_cabinet_bottom) part("B1 Bridge cabinet bottom", [1177.925,-330.2,1828.8], [459.3166666667,330.2,19.05], [0.4196078431372549,0.27450980392156865,0.17647058823529413], [], [2,1,true,6.35,304.8,6.35], false, false);
    // Material: walnut_plywood; grain: z
    if (show_b1_bridge_cabinet_back) part("B1 Bridge cabinet back", [1171.575,-25.4,1841.5], [472.0166666667,6.35,571.5], [0.4196078431372549,0.27450980392156865,0.17647058823529413], [], [], false, false);
    // Material: walnut_plywood; grain: x
    if (show_b1_bridge_cabinet_top_mounting_brace) part("B1 Bridge cabinet top mounting brace", [1177.925,-19.05,2330.45], [459.3166666667,19.05,76.2], [0.4196078431372549,0.27450980392156865,0.17647058823529413], [], [], false, false);
    // Material: purpleheart_solid; grain: z
    if (show_b1_bridge_door_1) part("Bridge door 1", [1181.1,-349.25,1851.025], [452.9666666667,19.05,552.45], [0.4117647058823529,0.19607843137254902,0.35294117647058826], [], [], false, false);
}

// B2 Bridge cabinet; 7 parts; shop-built: true
module assembly_B2() {
    // Material: walnut_plywood; grain: z
    if (show_b2_bridge_cabinet_left_side) part("B2 Bridge cabinet left side", [1656.2916666667,-330.2,1828.8], [19.05,330.2,596.9], [0.4196078431372549,0.27450980392156865,0.17647058823529413], [], [0,1,true,6.35,304.8,6.35], false, false);
    // Material: walnut_plywood; grain: z
    if (show_b2_bridge_cabinet_right_side) part("B2 Bridge cabinet right side", [2134.6583333333,-330.2,1828.8], [19.05,330.2,596.9], [0.4196078431372549,0.27450980392156865,0.17647058823529413], [], [0,1,false,6.35,304.8,6.35], false, false);
    // Material: walnut_plywood; grain: x
    if (show_b2_bridge_cabinet_top) part("B2 Bridge cabinet top", [1675.3416666667,-330.2,2406.65], [459.3166666667,330.2,19.05], [0.4196078431372549,0.27450980392156865,0.17647058823529413], [], [2,1,false,6.35,304.8,6.35], false, false);
    // Material: walnut_plywood; grain: x
    if (show_b2_bridge_cabinet_bottom) part("B2 Bridge cabinet bottom", [1675.3416666667,-330.2,1828.8], [459.3166666667,330.2,19.05], [0.4196078431372549,0.27450980392156865,0.17647058823529413], [], [2,1,true,6.35,304.8,6.35], false, false);
    // Material: walnut_plywood; grain: z
    if (show_b2_bridge_cabinet_back) part("B2 Bridge cabinet back", [1668.9916666667,-25.4,1841.5], [472.0166666667,6.35,571.5], [0.4196078431372549,0.27450980392156865,0.17647058823529413], [], [], false, false);
    // Material: walnut_plywood; grain: x
    if (show_b2_bridge_cabinet_top_mounting_brace) part("B2 Bridge cabinet top mounting brace", [1675.3416666667,-19.05,2330.45], [459.3166666667,19.05,76.2], [0.4196078431372549,0.27450980392156865,0.17647058823529413], [], [], false, false);
    // Material: purpleheart_solid; grain: z
    if (show_b2_bridge_door_2) part("Bridge door 2", [1678.5166666667,-349.25,1851.025], [452.9666666667,19.05,552.45], [0.4117647058823529,0.19607843137254902,0.35294117647058826], [], [], false, false);
}

// B3 Bridge cabinet; 7 parts; shop-built: true
module assembly_B3() {
    // Material: walnut_plywood; grain: z
    if (show_b3_bridge_cabinet_left_side) part("B3 Bridge cabinet left side", [2153.7083333333,-330.2,1828.8], [19.05,330.2,596.9], [0.4196078431372549,0.27450980392156865,0.17647058823529413], [], [0,1,true,6.35,304.8,6.35], false, false);
    // Material: walnut_plywood; grain: z
    if (show_b3_bridge_cabinet_right_side) part("B3 Bridge cabinet right side", [2632.075,-330.2,1828.8], [19.05,330.2,596.9], [0.4196078431372549,0.27450980392156865,0.17647058823529413], [], [0,1,false,6.35,304.8,6.35], false, false);
    // Material: walnut_plywood; grain: x
    if (show_b3_bridge_cabinet_top) part("B3 Bridge cabinet top", [2172.7583333333,-330.2,2406.65], [459.3166666667,330.2,19.05], [0.4196078431372549,0.27450980392156865,0.17647058823529413], [], [2,1,false,6.35,304.8,6.35], false, false);
    // Material: walnut_plywood; grain: x
    if (show_b3_bridge_cabinet_bottom) part("B3 Bridge cabinet bottom", [2172.7583333333,-330.2,1828.8], [459.3166666667,330.2,19.05], [0.4196078431372549,0.27450980392156865,0.17647058823529413], [], [2,1,true,6.35,304.8,6.35], false, false);
    // Material: walnut_plywood; grain: z
    if (show_b3_bridge_cabinet_back) part("B3 Bridge cabinet back", [2166.4083333333,-25.4,1841.5], [472.0166666667,6.35,571.5], [0.4196078431372549,0.27450980392156865,0.17647058823529413], [], [], false, false);
    // Material: walnut_plywood; grain: x
    if (show_b3_bridge_cabinet_top_mounting_brace) part("B3 Bridge cabinet top mounting brace", [2172.7583333333,-19.05,2330.45], [459.3166666667,19.05,76.2], [0.4196078431372549,0.27450980392156865,0.17647058823529413], [], [], false, false);
    // Material: purpleheart_solid; grain: z
    if (show_b3_bridge_door_3) part("Bridge door 3", [2175.9333333333,-349.25,1851.025], [452.9666666667,19.05,552.45], [0.4117647058823529,0.19607843137254902,0.35294117647058826], [], [], false, false);
}

// H1 Open headboard carcass; 8 parts; shop-built: true
module assembly_H1() {
    // Material: walnut_plywood; grain: z
    if (show_h1_open_headboard_carcass_back) part("H1 Open headboard carcass back", [1171.575,-25.4,12.7], [1466.85,6.35,1803.4], [0.4196078431372549,0.27450980392156865,0.17647058823529413], [], [], false, false);
    // Material: walnut_plywood; grain: x
    if (show_h1_open_headboard_carcass_top_mounting_brace) part("H1 Open headboard carcass top mounting brace", [1177.925,-19.05,1733.55], [1454.15,19.05,76.2], [0.4196078431372549,0.27450980392156865,0.17647058823529413], [], [], false, false);
    // Material: walnut_plywood; grain: x
    if (show_h1_open_headboard_carcass_top_cap) part("H1 Open headboard carcass top cap", [1158.875,-330.2,1809.75], [1492.25,330.2,19.05], [0.4196078431372549,0.27450980392156865,0.17647058823529413], [], [2,1,false,6.35,304.8,6.35], false, false);
    // Material: walnut_plywood; grain: x
    if (show_h1_open_headboard_carcass_bottom) part("H1 Open headboard carcass bottom", [1177.925,-330.2,0.0], [1454.15,330.2,19.05], [0.4196078431372549,0.27450980392156865,0.17647058823529413], [], [2,1,true,6.35,304.8,6.35], false, false);
    // Material: purpleheart_solid; grain: x
    if (show_h1_headboard_purpleheart_bed_attachment_cross_brace) part("Headboard purpleheart bed attachment cross brace", [1177.925,-63.5,203.2], [1454.15,19.05,203.2], [0.4117647058823529,0.19607843137254902,0.35294117647058826], [], [], false, false);
    // Material: walnut_plywood; grain: z
    if (show_h1_open_headboard_carcass_side_1) part("H1 Open headboard carcass side 1", [1158.875,-330.2,0.0], [19.05,330.2,1809.75], [0.4196078431372549,0.27450980392156865,0.17647058823529413], [], [0,1,true,6.35,304.8,6.35], false, false);
    // Material: walnut_plywood; grain: z
    if (show_h1_open_headboard_carcass_side_2) part("H1 Open headboard carcass side 2", [2632.075,-330.2,0.0], [19.05,330.2,1809.75], [0.4196078431372549,0.27450980392156865,0.17647058823529413], [], [0,1,false,6.35,304.8,6.35], false, false);
    // Material: purpleheart_solid; grain: x
    if (show_h1_open_headboard_carcass_purpleheart_bottom_frame) part("H1 Open headboard carcass purpleheart bottom frame", [1177.925,-349.25,0.0], [1454.15,19.05,19.05], [0.4117647058823529,0.19607843137254902,0.35294117647058826], [], [], false, false);
}

// I1 Site-installed top, trim and lighting; 3 parts; shop-built: false
module assembly_I1() {
    // Material: walnut_solid; grain: x
    if (show_i1_desk_top) part("Desk top", [19.05,-609.6,742.95], [1120.775,584.2,38.1], [0.4196078431372549,0.27450980392156865,0.17647058823529413], [], [], false, false);
    // Material: led; grain: x
    if (show_i1_desk_led) part("Desk LED", [63.5,-54.61,1212.85], [1066.8,10.16,6.35], [1.0,0.6196078431372549,0.1803921568627451], [], [], false, true);
    // Material: led; grain: x
    if (show_i1_nightstand_led) part("Nightstand LED", [2689.225,-54.61,1136.65], [523.875,10.16,6.35], [1.0,0.6196078431372549,0.1803921568627451], [], [], false, true);
}

// D5 Desk right support panel; 2 parts; shop-built: true
module assembly_D5() {
    // Material: walnut_plywood; grain: z
    if (show_d5_desk_right_walnut_plywood_support) part("Desk right walnut plywood support", [1120.775,-590.55,0.0], [19.05,565.15,742.95], [0.4196078431372549,0.27450980392156865,0.17647058823529413], [], [], false, false);
    // Material: purpleheart_solid; grain: z
    if (show_d5_desk_right_support_purpleheart_face_frame) part("Desk right support purpleheart face frame", [1120.775,-609.6,0.0], [19.05,19.05,742.95], [0.4117647058823529,0.19607843137254902,0.35294117647058826], [], [], false, false);
}

// F1 Bed left rail and ledge; 2 parts; shop-built: true
module assembly_F1() {
    // Material: walnut_solid; grain: y
    if (show_f1_bed_left_rail) part("Bed left rail", [1181.1,-1993.9,203.2], [38.1,1930.4,203.2], [0.4196078431372549,0.27450980392156865,0.17647058823529413], [], [], false, false);
    // Material: purpleheart_solid; grain: y
    if (show_f1_bed_left_slat_ledge) part("Bed left slat ledge", [1219.2,-1993.9,361.95], [25.4,1892.3,19.05], [0.4117647058823529,0.19607843137254902,0.35294117647058826], [], [], false, false);
}

// F2 Bed right rail and ledge; 2 parts; shop-built: true
module assembly_F2() {
    // Material: walnut_solid; grain: y
    if (show_f2_bed_right_rail) part("Bed right rail", [2590.8,-1993.9,203.2], [38.1,1930.4,203.2], [0.4196078431372549,0.27450980392156865,0.17647058823529413], [], [], false, false);
    // Material: purpleheart_solid; grain: y
    if (show_f2_bed_right_slat_ledge) part("Bed right slat ledge", [2565.4,-1993.9,361.95], [25.4,1892.3,19.05], [0.4117647058823529,0.19607843137254902,0.35294117647058826], [], [], false, false);
}

// F3 Bed foot assembly; 3 parts; shop-built: true
module assembly_F3() {
    // Material: walnut_solid; grain: x
    if (show_f3_bed_footboard) part("Bed footboard", [1181.1,-2032.0,203.2], [1447.8,38.1,203.2], [0.4196078431372549,0.27450980392156865,0.17647058823529413], [], [], false, false);
    // Material: walnut_solid; grain: z
    if (show_f3_bed_front_left_leg) part("Bed front left leg", [1181.1,-2032.0,0.0], [76.2,38.1,203.2], [0.4196078431372549,0.27450980392156865,0.17647058823529413], [12.7,6.35], [], false, false);
    // Material: walnut_solid; grain: z
    if (show_f3_bed_front_right_leg) part("Bed front right leg", [2552.7,-2032.0,0.0], [76.2,38.1,203.2], [0.4196078431372549,0.27450980392156865,0.17647058823529413], [12.7,6.35], [], false, false);
}

// I2 Bed parts - assemble in room; 18 parts; shop-built: false
module assembly_I2() {
    // Material: walnut_solid; grain: x
    if (show_i2_bed_head_rail) part("Bed head rail", [1219.2,-101.6,203.2], [1371.6,38.1,203.2], [0.4196078431372549,0.27450980392156865,0.17647058823529413], [], [], false, false);
    // Material: walnut_solid; grain: y
    if (show_i2_bed_center_slat_ledge) part("Bed center slat ledge", [1885.95,-1993.9,355.6], [76.2,1892.3,38.1], [0.4196078431372549,0.27450980392156865,0.17647058823529413], [], [], false, false);
    // Material: linen; grain: y
    if (show_i2_full_mattress) part("Full mattress", [1219.2,-1981.2,393.7], [1371.6,1905.0,254.0], [0.8901960784313725,0.8392156862745098,0.7411764705882353], [], [], true, false);
    // Material: led; grain: x
    if (show_i2_bed_bridge_led) part("Bed bridge LED", [1206.5,-54.61,1803.4], [1397.0,10.16,6.35], [1.0,0.6196078431372549,0.1803921568627451], [], [], false, true);
    // Material: maple_solid; grain: x
    if (show_i2_maple_solid_bed_slat_1) part("Maple solid bed slat", [1219.2,-1993.9,381.0], [1371.6,88.9,12.7], [0.7098039215686275,0.592156862745098,0.4470588235294118], [], [], false, false);
    // Material: maple_solid; grain: x
    if (show_i2_maple_solid_bed_slat_2) part("Maple solid bed slat", [1219.2,-1855.1769230769,381.0], [1371.6,88.9,12.7], [0.7098039215686275,0.592156862745098,0.4470588235294118], [], [], false, false);
    // Material: maple_solid; grain: x
    if (show_i2_maple_solid_bed_slat_3) part("Maple solid bed slat", [1219.2,-1716.4538461538,381.0], [1371.6,88.9,12.7], [0.7098039215686275,0.592156862745098,0.4470588235294118], [], [], false, false);
    // Material: maple_solid; grain: x
    if (show_i2_maple_solid_bed_slat_4) part("Maple solid bed slat", [1219.2,-1577.7307692308,381.0], [1371.6,88.9,12.7], [0.7098039215686275,0.592156862745098,0.4470588235294118], [], [], false, false);
    // Material: maple_solid; grain: x
    if (show_i2_maple_solid_bed_slat_5) part("Maple solid bed slat", [1219.2,-1439.0076923077,381.0], [1371.6,88.9,12.7], [0.7098039215686275,0.592156862745098,0.4470588235294118], [], [], false, false);
    // Material: maple_solid; grain: x
    if (show_i2_maple_solid_bed_slat_6) part("Maple solid bed slat", [1219.2,-1300.2846153846,381.0], [1371.6,88.9,12.7], [0.7098039215686275,0.592156862745098,0.4470588235294118], [], [], false, false);
    // Material: maple_solid; grain: x
    if (show_i2_maple_solid_bed_slat_7) part("Maple solid bed slat", [1219.2,-1161.5615384615,381.0], [1371.6,88.9,12.7], [0.7098039215686275,0.592156862745098,0.4470588235294118], [], [], false, false);
    // Material: maple_solid; grain: x
    if (show_i2_maple_solid_bed_slat_8) part("Maple solid bed slat", [1219.2,-1022.8384615385,381.0], [1371.6,88.9,12.7], [0.7098039215686275,0.592156862745098,0.4470588235294118], [], [], false, false);
    // Material: maple_solid; grain: x
    if (show_i2_maple_solid_bed_slat_9) part("Maple solid bed slat", [1219.2,-884.1153846154,381.0], [1371.6,88.9,12.7], [0.7098039215686275,0.592156862745098,0.4470588235294118], [], [], false, false);
    // Material: maple_solid; grain: x
    if (show_i2_maple_solid_bed_slat_10) part("Maple solid bed slat", [1219.2,-745.3923076923,381.0], [1371.6,88.9,12.7], [0.7098039215686275,0.592156862745098,0.4470588235294118], [], [], false, false);
    // Material: maple_solid; grain: x
    if (show_i2_maple_solid_bed_slat_11) part("Maple solid bed slat", [1219.2,-606.6692307692,381.0], [1371.6,88.9,12.7], [0.7098039215686275,0.592156862745098,0.4470588235294118], [], [], false, false);
    // Material: maple_solid; grain: x
    if (show_i2_maple_solid_bed_slat_12) part("Maple solid bed slat", [1219.2,-467.9461538462,381.0], [1371.6,88.9,12.7], [0.7098039215686275,0.592156862745098,0.4470588235294118], [], [], false, false);
    // Material: maple_solid; grain: x
    if (show_i2_maple_solid_bed_slat_13) part("Maple solid bed slat", [1219.2,-329.2230769231,381.0], [1371.6,88.9,12.7], [0.7098039215686275,0.592156862745098,0.4470588235294118], [], [], false, false);
    // Material: maple_solid; grain: x
    if (show_i2_maple_solid_bed_slat_14) part("Maple solid bed slat", [1219.2,-190.5,381.0], [1371.6,88.9,12.7], [0.7098039215686275,0.592156862745098,0.4470588235294118], [], [], false, false);
}

// I3 Shared face frames - fit after installation; 6 parts; shop-built: false
module assembly_I3() {
    // Material: purpleheart_solid; grain: z
    if (show_i3_shared_purpleheart_stile_1) part("Shared purpleheart stile 1", [1139.825,-349.25,0.0], [38.1,19.05,2425.7], [0.4117647058823529,0.19607843137254902,0.35294117647058826], [], [], false, false);
    // Material: purpleheart_solid; grain: z
    if (show_i3_shared_purpleheart_stile_2) part("Shared purpleheart stile 2", [2632.075,-349.25,0.0], [38.1,19.05,2425.7], [0.4117647058823529,0.19607843137254902,0.35294117647058826], [], [], false, false);
    // Material: purpleheart_solid; grain: z
    if (show_i3_bed_bridge_purpleheart_stile_1) part("Bed bridge purpleheart stile 1", [1637.2416666667,-349.25,1847.85], [38.1,19.05,558.8], [0.4117647058823529,0.19607843137254902,0.35294117647058826], [], [], false, false);
    // Material: purpleheart_solid; grain: z
    if (show_i3_bed_bridge_purpleheart_stile_2) part("Bed bridge purpleheart stile 2", [2134.6583333333,-349.25,1847.85], [38.1,19.05,558.8], [0.4117647058823529,0.19607843137254902,0.35294117647058826], [], [], false, false);
    // Material: purpleheart_solid; grain: z
    if (show_i3_far_left_continuous_purpleheart_stile) part("Far left continuous purpleheart stile", [0.0,-349.25,0.0], [19.05,19.05,2425.7], [0.4117647058823529,0.19607843137254902,0.35294117647058826], [], [], false, false);
    // Material: purpleheart_solid; grain: z
    if (show_i3_far_right_continuous_purpleheart_stile) part("Far right continuous purpleheart stile", [3232.15,-349.25,0.0], [19.05,19.05,2425.7], [0.4117647058823529,0.19607843137254902,0.35294117647058826], [], [], false, false);
}

// I4 Shared horizontal face frames - fit after installation; 4 parts; shop-built: false
module assembly_I4() {
    // Material: purpleheart_solid; grain: x
    if (show_i4_desk_continuous_horizontal_purpleheart_face_frame) part("Desk continuous horizontal purpleheart face frame", [19.05,-349.25,1219.2], [1120.775,19.05,19.05], [0.4117647058823529,0.19607843137254902,0.35294117647058826], [], [], false, false);
    // Material: purpleheart_solid; grain: x
    if (show_i4_desk_top_continuous_horizontal_purpleheart_face_frame) part("Desk top continuous horizontal purpleheart face frame", [19.05,-349.25,2406.65], [1120.775,19.05,19.05], [0.4117647058823529,0.19607843137254902,0.35294117647058826], [], [], false, false);
    // Material: purpleheart_solid; grain: x
    if (show_i4_bed_continuous_horizontal_purpleheart_face_frame) part("Bed continuous horizontal purpleheart face frame", [1177.925,-349.25,1809.75], [1454.15,19.05,38.1], [0.4117647058823529,0.19607843137254902,0.35294117647058826], [], [], false, false);
    // Material: purpleheart_solid; grain: x
    if (show_i4_bed_top_continuous_horizontal_purpleheart_face_frame) part("Bed top continuous horizontal purpleheart face frame", [1177.925,-349.25,2406.65], [1454.15,19.05,19.05], [0.4117647058823529,0.19607843137254902,0.35294117647058826], [], [], false, false);
}

if (show_assembly_d1 && (assembly=="All" || assembly=="D1")) assembly_D1();
if (show_assembly_d2 && (assembly=="All" || assembly=="D2")) assembly_D2();
if (show_assembly_d3 && (assembly=="All" || assembly=="D3")) assembly_D3();
if (show_assembly_n1 && (assembly=="All" || assembly=="N1")) assembly_N1();
if (show_assembly_n2 && (assembly=="All" || assembly=="N2")) assembly_N2();
if (show_assembly_b1 && (assembly=="All" || assembly=="B1")) assembly_B1();
if (show_assembly_b2 && (assembly=="All" || assembly=="B2")) assembly_B2();
if (show_assembly_b3 && (assembly=="All" || assembly=="B3")) assembly_B3();
if (show_assembly_h1 && (assembly=="All" || assembly=="H1")) assembly_H1();
if (show_assembly_i1 && (assembly=="All" || assembly=="I1")) assembly_I1();
if (show_assembly_d5 && (assembly=="All" || assembly=="D5")) assembly_D5();
if (show_assembly_f1 && (assembly=="All" || assembly=="F1")) assembly_F1();
if (show_assembly_f2 && (assembly=="All" || assembly=="F2")) assembly_F2();
if (show_assembly_f3 && (assembly=="All" || assembly=="F3")) assembly_F3();
if (show_assembly_i2 && (assembly=="All" || assembly=="I2")) assembly_I2();
if (show_assembly_i3 && (assembly=="All" || assembly=="I3")) assembly_I3();
if (show_assembly_i4 && (assembly=="All" || assembly=="I4")) assembly_I4();
