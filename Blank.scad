$fn=50;

total_panel_height = 90;
panel_thickness=2.4;
panel_width = 102;

difference(){
    union(){
        // Mounting plate
        cube([panel_width, total_panel_height, panel_thickness]);    
    }
    
    union(){
        // Panel-mounting holes
        translate([10, 10, 0 ])
            cylinder(panel_thickness, d=5);
        translate([10, total_panel_height-10, 0 ])
            cylinder(panel_thickness, d=5);
            
        // Panel-mounting holes
        translate([panel_width-10, 10, 0 ])
            cylinder(panel_thickness, d=5);
        translate([panel_width-10, total_panel_height-10, 0 ])
            cylinder(panel_thickness, d=5);
    }
}
