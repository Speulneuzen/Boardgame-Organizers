// ============================================================
// Board game insert: Bear Necessities
// Harde binnenmaten doos: 170 x 120 x 36 mm
// ============================================================

/* [Weergave] */
// Kies wat je wilt bekijken of exporteren:
// "box" = alles in transparante doos, "print" = plat naast elkaar op printbed
view_mode = "box"; // [box, print, exploded, card, bee, side]

/* [Harde binnenmaten doos (mm)] */
box_len = 170.0; // X
box_wid = 120.0; // Y
box_h   = 36.0;  // Z

/* [Nominale afmetingen bakjes (mm)] */
card_nom_len = 96.0;
card_nom_h   = 26.0;
bee_nom_h    = 10.0;

/* [Speling & wanddiktes (mm)] */
// Totale maataftrek per bakje zodat alles vlot in de doos schuift (0 = exact nominaal)
fit_tol = 0.4;
// Extra dekselspeling (zet op 0.2 - 0.4 als het deksel strak sluit)
z_tol   = 0.0;

wall_t  = 1.8; // buitenwanddikte
div_t   = 1.2; // tussenschot kaartenbakje
floor_t = 1.6; // bodemdikte
outer_r = 2.0; // buitenste hoekafronding

/* [Kaartenbakje] */
// "Y" = twee vakken van ~92.0 x 57.4 mm | "X" = twee vakken van ~45.4 x 116.0 mm
card_split_axis       = "Y"; // [Y, X]
card_notch_w          = 30.0; // breedte van de U-vormige vingeruitsparing
notch_r               = 8.0;  // afronding onderin de U-uitsparing
add_floor_finger_hole = true; // duwgat in bodem om de laatste kaart op te liften
floor_hole_d          = 18.0;

/* [Stapelrand (supportvrij 3D-printbaar)] */
use_stacking_lip = true;
rim_h     = 1.4; // hoogte opstaande rand op kaartenbakje
rim_t     = 0.8; // dikte opstaande rand
lip_clear = 0.2; // horizontale passing tussen rand en voet

/* [Afronding bodem voor makkelijk tokens pakken] */
bee_scoop_r  = 4.0; // zet op 0 voor haakse bodemhoeken
side_scoop_r = 5.0; // zet op 0 als je rechthoekige kartonnen tegels rechtop wilt leggen

$fn = 48;

// ============================================================
// Afgeleide maten
// ============================================================
card_len = card_nom_len - fit_tol;
side_len = (box_len - card_nom_len) - fit_tol;
bee_len  = card_len;

card_wid = box_wid - fit_tol;
bee_wid  = card_wid;
side_wid = box_wid - fit_tol;

card_h   = card_nom_h;
bee_h    = bee_nom_h - z_tol;

step_cut       = rim_t + lip_clear;
foot_h         = rim_h + 0.2; // 0.2 mm verticale speling voor de 45°-schuine overgang
card_support_z = use_stacking_lip ? (card_h - rim_h) : card_h;
bee_total_h    = use_stacking_lip ? (bee_h + rim_h)  : bee_h;
stacked_h      = card_support_z + bee_total_h;
side_h         = stacked_h;

// ============================================================
// Harde constraint-controles (asserts + console-overzicht)
// ============================================================
assert(fit_tol >= 0 && z_tol >= 0, "Speling mag niet negatief zijn.");
assert(card_len > 0 && side_len > 0, "Lengte van bakjes moet positief zijn.");
assert(card_len + side_len <= box_len + 0.001,
       str("FOUT: totale lengte ", card_len + side_len, " mm > ", box_len, " mm!"));
assert(bee_len == card_len && bee_wid == card_wid,
       "FOUT: bijentokenbakje moet dezelfde L x B hebben als het kaartenbakje!");
assert(card_wid <= box_wid + 0.001 && side_wid <= box_wid + 0.001,
       str("FOUT: breedte overschrijdt ", box_wid, " mm!"));
assert(stacked_h <= box_h + 0.001,
       str("FOUT: gestapelde hoogte ", stacked_h, " mm > ", box_h, " mm!"));
assert(abs(side_h - stacked_h) < 0.001,
       "FOUT: zijbakje moet exact even hoog zijn als kaarten + bijentokens samen!");
assert(rim_t < wall_t - 0.4,
       "FOUT: rim_t moet voldoende smaller zijn dan wall_t voor een stevige draagrand.");
if (use_stacking_lip) {
    assert(bee_total_h > foot_h + step_cut + 1.0,
           "FOUT: bijentokenbakje is te laag voor deze stapelrand.");
}

// Console-log van berekende maten
comp_x = (card_split_axis == "Y")
         ? (card_len - 2 * wall_t)
         : (card_len - 2 * wall_t - div_t) / 2;
comp_y = (card_split_axis == "Y")
         ? (card_wid - 2 * wall_t - div_t) / 2
         : (card_wid - 2 * wall_t);
card_inner_h = card_support_z - floor_t;

assert(comp_x > 5 && comp_y > 5, "FOUT: kaartcompartimenten zijn te smal.");

echo(str("=== MAATCONTROLE (doos: ", box_len, " x ", box_wid, " x ", box_h, " mm) ==="));
echo(str("Kaartenbakje buiten: ", card_len, " x ", card_wid, " x ", card_h, " mm"));
echo(str("Kaartcompartiment (2x, as ", card_split_axis, "): ", comp_x, " x ", comp_y, " x ", card_inner_h, " mm"));
echo(str("Bijentokenbakje buiten: ", bee_len, " x ", bee_wid, " x ", bee_total_h, " mm (zichtbaar: ", bee_h, " mm)"));
echo(str("Zijbakje buiten: ", side_len, " x ", side_wid, " x ", side_h, " mm"));
echo(str("Som lengte X: ", card_len + side_len, " / ", box_len, " mm (rest: ", box_len - card_len - side_len, " mm)"));
echo(str("Breedte Y: ", card_wid, " / ", box_wid, " mm (rest: ", box_wid - card_wid, " mm)"));
echo(str("Hoogte Z gestapeld: ", stacked_h, " / ", box_h, " mm | zijbakje: ", side_h, " mm"));

// ============================================================
// Hulpfuncties
// ============================================================
module rrect_2d(w, d, r = 0) {
    rc = min(r, w / 2 - 0.01, d / 2 - 0.01);
    if (rc <= 0.01) {
        square([w, d]);
    } else {
        translate([rc, rc])
            offset(r = rc)
                square([w - 2 * rc, d - 2 * rc]);
    }
}

module rounded_box_3d(w, d, h, r = 0) {
    linear_extrude(height = h)
        rrect_2d(w, d, r);
}

// Afgeronde binnenholte: 100% zelfdragend (geen overhangs/supports)
module scooped_cavity(w, d, h, r_bottom = 0, r_corner = 0.2) {
    rb = min(r_bottom, w / 2 - 0.1, d / 2 - 0.1, h - 0.1);
    if (rb <= 0.1) {
        rounded_box_3d(w, d, h, r_corner);
    } else {
        r = max(rb, r_corner);
        hull() {
            for (x = [r, w - r], y = [r, d - r]) {
                translate([x, y, rb]) sphere(r = rb);
                translate([x, y, rb]) cylinder(h = h - rb, r = r);
            }
        }
    }
}

// U-vormige vingeruitsparing langs Y-as (snijdt door wanden evenwijdig aan X-as)
module u_notch_y(cx, y_start, y_thick, z_bot, z_top, w, r_bot = 8) {
    rb = min(r_bot, w / 2 - 0.1, (z_top - z_bot) - 0.1);
    translate([cx, y_start + y_thick, 0])
        rotate([90, 0, 0])
            linear_extrude(height = y_thick)
                hull() {
                    translate([-w / 2 + rb, z_bot + rb]) circle(r = rb);
                    translate([ w / 2 - rb, z_bot + rb]) circle(r = rb);
                    translate([-w / 2, z_top - 0.1]) square([w, 0.1]);
                }
}

// U-vormige vingeruitsparing langs X-as (snijdt door wanden evenwijdig aan Y-as)
module u_notch_x(x_start, x_thick, cy, z_bot, z_top, w, r_bot = 8) {
    translate([x_start, cy, 0])
        rotate([0, 0, -90])
            u_notch_y(0, 0, x_thick, z_bot, z_top, w, r_bot);
}

// Transparante voorstelling van de binnenmaten van de doos
module box_ghost() {
    %difference() {
        translate([-1, -1, -1]) cube([box_len + 2, box_wid + 2, box_h + 1]);
        translate([0, 0, 0]) cube([box_len, box_wid, box_h + 2]);
    }
}

// ============================================================
// De 3 bakjes
// ============================================================
module card_tray() {
    r_in = max(0, outer_r - wall_t);

    difference() {
        rounded_box_3d(card_len, card_wid, card_h, outer_r);

        // Binnenste verdieping t.b.v. de opstaande stapelrand (0.8 mm rand, 1.0 mm draagvlak)
        if (use_stacking_lip) {
            translate([rim_t, rim_t, card_h - rim_h])
                rounded_box_3d(
                    card_len - 2 * rim_t,
                    card_wid - 2 * rim_t,
                    rim_h + 1,
                    max(0.2, outer_r - rim_t)
                );
        }

        // Twee kaartcompartimenten + optionele bodemgaten + vingeruitsparingen
        if (card_split_axis == "Y") {
            for (i = [0, 1]) {
                y0 = wall_t + i * (comp_y + div_t);
                translate([wall_t, y0, floor_t])
                    rounded_box_3d(comp_x, comp_y, card_h - floor_t + 1, r_in);
                if (add_floor_finger_hole) {
                    translate([card_len / 2, y0 + comp_y / 2, -0.5])
                        cylinder(h = floor_t + 1, d = min(floor_hole_d, comp_y - 12));
                }
            }
            notch_w = min(card_notch_w, comp_x - 24);
            if (notch_w >= 12) {
                u_notch_y(card_len / 2, -0.5, card_wid + 1, floor_t, card_h + 1, notch_w, notch_r);
            }
        } else {
            for (i = [0, 1]) {
                x0 = wall_t + i * (comp_x + div_t);
                translate([x0, wall_t, floor_t])
                    rounded_box_3d(comp_x, comp_y, card_h - floor_t + 1, r_in);
                if (add_floor_finger_hole) {
                    translate([x0 + comp_x / 2, card_wid / 2, -0.5])
                        cylinder(h = floor_t + 1, d = min(floor_hole_d, comp_x - 12));
                }
            }
            notch_w = min(card_notch_w, comp_y - 24);
            if (notch_w >= 12) {
                u_notch_x(-0.5, card_len + 1, card_wid / 2, floor_t, card_h + 1, notch_w, notch_r);
            }
        }
    }
}

module bee_tray() {
    difference() {
        if (use_stacking_lip) {
            union() {
                // Verzonken voet: rust plat op het printbed (geen bridging/supports!)
                translate([step_cut, step_cut, 0])
                    rounded_box_3d(
                        bee_len - 2 * step_cut,
                        bee_wid - 2 * step_cut,
                        foot_h,
                        max(0.2, outer_r - step_cut)
                    );
                // 45° overgang naar de volle breedte
                hull() {
                    translate([step_cut, step_cut, foot_h - 0.01])
                        rounded_box_3d(
                            bee_len - 2 * step_cut,
                            bee_wid - 2 * step_cut,
                            0.02,
                            max(0.2, outer_r - step_cut)
                        );
                    translate([0, 0, foot_h + step_cut])
                        rounded_box_3d(bee_len, bee_wid, 0.02, outer_r);
                }
                // Bovenlichaam tot exact 36 mm totale hoogte
                translate([0, 0, foot_h + step_cut])
                    rounded_box_3d(bee_len, bee_wid, bee_total_h - (foot_h + step_cut), outer_r);
            }
        } else {
            rounded_box_3d(bee_len, bee_wid, bee_total_h, outer_r);
        }

        // Binnenholte met afgeronde bodem
        bee_cav_z = (use_stacking_lip && bee_scoop_r <= 0.1) ? (foot_h + step_cut) : floor_t;
        translate([wall_t, wall_t, bee_cav_z])
            scooped_cavity(
                bee_len - 2 * wall_t,
                bee_wid - 2 * wall_t,
                bee_total_h - bee_cav_z + 1,
                bee_scoop_r,
                max(0.2, outer_r - wall_t)
            );
    }
}

module side_tray() {
    difference() {
        rounded_box_3d(side_len, side_wid, side_h, outer_r);
        translate([wall_t, wall_t, floor_t])
            scooped_cavity(
                side_len - 2 * wall_t,
                side_wid - 2 * wall_t,
                side_h - floor_t + 1,
                side_scoop_r,
                max(0.2, outer_r - wall_t)
            );
    }
}

// ============================================================
// Assemblage & export-views
// ============================================================
gap_x = (box_len - (card_len + side_len)) / 3;
gap_y = (box_wid - card_wid) / 2;

if (view_mode == "box") {
    box_ghost();
    color("SteelBlue") translate([gap_x, gap_y, 0]) card_tray();
    color("Gold")      translate([gap_x, gap_y, card_support_z]) bee_tray();
    color("SeaGreen")  translate([2 * gap_x + card_len, gap_y, 0]) side_tray();
}
else if (view_mode == "exploded") {
    box_ghost();
    color("SteelBlue") translate([gap_x, gap_y, 0]) card_tray();
    color("Gold")      translate([gap_x, gap_y, card_support_z + 18]) bee_tray();
    color("SeaGreen")  translate([2 * gap_x + card_len + 12, gap_y, 0]) side_tray();
}
else if (view_mode == "print") {
    // Printbed-indeling: totaal ca. 177.2 x 247.2 mm, alles vlak op Z = 0
    pad = 8;
    translate([0, 0, 0]) card_tray();
    translate([card_len + pad, 0, 0]) side_tray();
    translate([0, card_wid + pad, 0]) bee_tray();
}
else if (view_mode == "card") {
    card_tray();
}
else if (view_mode == "bee") {
    bee_tray();
}
else if (view_mode == "side") {
    side_tray();
}