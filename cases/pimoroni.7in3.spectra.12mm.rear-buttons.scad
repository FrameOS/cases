// Pimoroni 7.3" 2025 SPECTRA with buttons on the back, a kickstand that is
// printed separately and snaps on, and a USB pocket shaped for a USB-C
// breakout board. The version with side buttons and a print-in-place kickstand
// is pimoroni.7in3.spectra.12mm.scad.
include <case1.scad>;

/* [View settings] */
view_mode="print_horizontal"; // [print_vertical, print_horizontal, stacked, stacked_case, exploded, only_case, only_thick_border, only_panel_cover, only_kickstand, only_rear_buttons]

/* [Case depth] */
panel_cover_depth = 1.6;
panel_depth  = 3.0;
case_depth = 12.0; // with pi zero 12mm; board minimum 5mm;
back_depth = 1.2;
fillet_radius = 2.5; // How round to make the case. Not used with thick borders.

hole_cutout = false;

/* [Panel dimensions] */
panel_width  = 174.0;
panel_height = 123.0;

panel_bezel_left   = 7;
panel_bezel_right  = 7;
panel_bezel_top    = 10;
panel_bezel_bottom = 17;

/* [Border and inner padding] */
panel_border_right  = 7.5;
panel_border_left   = 7.5;
panel_border_top    = 4.5;
panel_border_bottom = 3.5;

case_inner_padding_left = 0; // no padding where the buttons are
case_inner_padding_right = 0.5; // very little padding on that edge
case_inner_padding_top = 4;
case_inner_padding_bottom = 4;

/* [Thick border] */
thick_border = false;
thick_border_width = 12.0;
thick_border_extra_depth = 15.0;

/* [Cable gap] */
// panel_cable_gap_right = 142;

/* [Screws] */
screw_offset_left   = 4.6;
screw_offset_right  = 4.6;
screw_offset_top    = 4.6;
screw_offset_bottom = 4.6;
// For M2 x 6 mm pan or socket head screws. The head sits 4 mm from the front
// (insert depth + 1 mm floor), which leaves 2 mm of thread for the insert.
case_screw_hole_insert_depth = 3;
case_screw_hole_thread_diameter = 2.4; // Clearance, so the screw does not cut into the 4 mm of plastic
case_screw_hole_flat_seat = true;
case_screw_hole_front_recess = false; // No room for a proud insert: press them flush with the panel cover

extra_screws_top    = [0, 0, 0, 0, 0];
extra_screws_bottom = [0, 0, 0, 0, 0];
extra_screws_left   = [0, 0, 0, 0, 0];
extra_screws_right  = [0, 0, 0, 0, 0];

/* [Center support] */
case_center_support_vertical   = false;
case_center_support_horizontal = false;

/* [Kickstand] */
kickstand = true;
kickstand_width = 153;
kickstand_height_percentage = 74;
kickstand_leg_bridge_offset_percentage = 14;
kickstand_hinge_top_extra_leverage = 5;
kickstand_leg_bridge_height = 6.5;
kickstand_depth = 6.7;
kickstand_leg_bottom_angle = 45;
kickstand_separate = true; // Printed beside the case, or alone with view_mode="only_kickstand"
kickstand_hinge_opening_width = 1.9;
kickstand_hinge_reinforcement = true;

/* [USB cutout] */
usb_cutout = true;
usb_cutout_box_depth           = 7;
usb_cutout_offset_x_percentage = 37.5;
usb_cutout_offset_y_percentage = 50;
usb_cutout_box_width = 20;
usb_cutout_box_height = 55;
usb_cutout_hole_position = "top"; // [top, bottom, left, right, back]
// Slot for a USB-C breakout board, up to 22.8 mm wide and 2.4 mm thick.
// Measure yours and adjust.
usb_cutout_hole_height = 4.15;
usb_cutout_hole_offset = -0.475;
usb_cutout_board_slot = true;
usb_cutout_board_slot_depth = 3;
usb_cutout_board_slot_height = 3.63;
usb_cutout_board_slot_port_step = 0.725;

/* [Hanging hole] */
// [ [top, bottom, left, right], offset_percentage ]
hanging_holes = [
    // ["top", 20],
];

/* [SD card adapter cutout] */
sd_card_in_leg = false;
sd_card_in_leg_side = "left"; // [left, right]
sd_card_in_leg_side_side = "left"; // [left, right]
sd_card_in_leg_y_percentage = 82.0;

sd_card_in_usb_cutout = false;
sd_card_in_usb_cutout_side = "left"; // [left, right]
sd_card_in_usb_cutout_y_percentage = 80;

/* [Rear cooling] */
rear_cooling = true;
rear_cooling_x_start_percentage = 50;
rear_cooling_x_end_percentage = 80;
rear_cooling_y_start_percentage = 30;
rear_cooling_y_end_percentage = 60;

/* [Raspberry Pi Zero Pinholes] */
pi_pinholes = false;
pi_pinholes_orientation = "horizontal"; // [horizontal, vertical]
pi_pinholes_x_percentage = 50;
pi_pinholes_y_percentage = 85;

/* [Rear buttons] */
// Board is 174.2 x 123.2 mm; switch centers are 2 mm in from its left edge.
rear_button_positions = [
    for (offset = [100.5, 76.5, 52.5, 28.5])
        [panel_border_left + (panel_width + 2 * clearance - 174.2) / 2 + 2,
         panel_border_top + (panel_height + 2 * clearance - 123.2) / 2 + 123.2 - offset]
];
// The board sits at the front edge of the case and its switches stand 2 mm off
// it. The other 0.2 mm is an allowance; adjust it after a test print.
rear_button_switch_gap = case_depth - 2.2;
rear_button_tip_size = [2.6, 3]; // Width across the board edge, length along it
rear_button_guide_depth = 4;
rear_button_hole_gap = 0.15; // Radial clearance; adjust for your printer
rear_button_rest_clearance = 0.25; // Nominal travel before the switch is touched

/* [Debug] */
cross_section_percentage = 0; // [0:100]
vertical_print_scale = 1.004; // 0.4mm shrinkage for every 100mm
kickstand_rotation = 0;
