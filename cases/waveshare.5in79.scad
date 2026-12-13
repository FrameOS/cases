// Minimal overrides for Waveshare 5.79" ePaper case
// Allows room for ESP32-S3
include <case1.scad>;

/* [View settings] */
view_mode="print_horizontal"; // [print_vertical, print_horizontal, stacked, stacked_case, exploded, only_case, only_thick_border, only_panel_cover]

/* [Case depth] */
panel_cover_depth = 1.6;
panel_depth  = 3.05;
case_depth = 10.0; // change this for your usecase
back_depth = 1.2;
fillet_radius = 2.5; // How round to make the case. Not used with thick borders.

/* [Panel dimensions] */
panel_width  = 161.00;
panel_height = 58.5;

panel_bezel_left   = 10.1;
panel_bezel_right  = 10.1;
panel_bezel_top    = 5.1;
panel_bezel_bottom = 5.1;

/* [Border and inner padding] */
panel_border_left   = 6;
panel_border_right  = 6;
panel_border_top    = 6;
panel_border_bottom = 6;

// Supporting space below the panel
case_inner_padding_left = 1.5;
case_inner_padding_right = 8.5;
case_inner_padding_top = 1;
case_inner_padding_bottom = 1;

/* [Cable gap] */
panel_cable_gap_bottom = 0;

/* [Screws] */
screw_offset_left   = 3.2;
screw_offset_right  = 3.2;
screw_offset_top    = 3.2;
screw_offset_bottom = 3.2;

extra_screws_top    = [0.5, 0, 0, 0, 0];
extra_screws_bottom = [0, 0, 0, 0, 0];
extra_screws_left   = [0.5, 0, 0, 0, 0];
extra_screws_right  = [0.5, 0, 0, 0, 0];

// Set to 3.0 for 10mm M2 screws instead of heat inserts
panel_screw_insert_depth = 2.0;
// Set to 1.9 for 10mm M2 screws instead of heat insert
panel_screw_insert_diameter = 3.45;
// Set to 3.0 for 10mm M2 screws instead of heat inserts
case_screw_hole_insert_depth    = 4.0;

/* [Center support] */
case_center_support_vertical   = false;
case_center_support_horizontal = false;

/* [Kickstand] */
kickstand = true;
kickstand_width = 125;
kickstand_hinge_top_extra_leverage = 5;
kickstand_leg_bridge_offset_percentage = 5;

/* [USB cutout] */
usb_cutout = true;
usb_cutout_offset_x_percentage = 26;
usb_cutout_offset_y_percentage = 60;
usb_cutout_box_width = 30;
usb_cutout_box_height = 24;
usb_cutout_box_depth = 7;
usb_cutout_left_wall_thickness = 0.8;
usb_cutout_right_wall_thickness = 0.8;
usb_cutout_top_wall_thickness = 0.8;
usb_cutout_bottom_wall_thickness = 0.8;
usb_cutout_hole_position = "right"; // [top, bottom, left, right]
usb_cutout_hole_width = 18;
usb_cutout_hole_height = 6.0;

/* [Hanging hole] */
// [ [top, bottom, left, right], offset_percentage ]
hanging_holes = [
    ["top", 20],
    // ["left", 18],
];

/* [Side buttons] */
 // array of values 0.0 to 1.0
side_buttons_left = [];
side_buttons_right = [];
side_buttons_top = [];
side_buttons_bottom = [];

/* [Debug] */
cross_section_percentage = 0; // [0:100]
vertical_print_scale = 1.004; // 0.4mm shrinkage for every 100mm
kickstand_rotation = 0;

/* [Additional holes] */
// Rear hole
hole_cutout = false;
// Hole for power cable, set to 0 to remove.
case_hole_bottom_left = 4.5;
