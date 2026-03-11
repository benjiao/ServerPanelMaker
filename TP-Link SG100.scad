$fn=50;

total_panel_height = 90;
panel_thickness=2.4;
hole_depth = 38;
hole_length = 26.7;
hole_width = 165.2;

difference(){
    union(){
        // Main box
        translate([0, 20, 0])
            cube([hole_width + panel_thickness * 2, hole_length+panel_thickness*2 + 1, hole_depth]);
        
        // Mounting plate
        cube([hole_width + panel_thickness * 2, total_panel_height, panel_thickness]);    
    }
    
    union(){
        translate([panel_thickness, 20 + panel_thickness + 1, 0])
            cube([hole_width, hole_length, hole_depth]);
        
        translate([panel_thickness + 10, 55, 0])
            cube([hole_width-20, 15, 10]);
            
        translate([10, 10, 0 ])
            cylinder(panel_thickness, d=5);
        
        translate([hole_width+panel_thickness-10, 10, 0 ])
            cylinder(panel_thickness, d=5);
                    
        translate([10, 10, 0 ])
            cylinder(panel_thickness, d=5);
        
        translate([10, total_panel_height-10, 0 ])
            cylinder(panel_thickness, d=5);
        translate([hole_width+panel_thickness-10, total_panel_height-10, 0 ])
            cylinder(panel_thickness, d=5);
            
        // Cutouts for feet
        translate([panel_thickness + 5, 20 + panel_thickness - 1, 0])
            #cube([15, 2, hole_depth]);
            
        translate([hole_width + panel_thickness - 5 - 15, 20 + panel_thickness - 1, 0])
            #cube([15, 2, hole_depth]);
    }
}
