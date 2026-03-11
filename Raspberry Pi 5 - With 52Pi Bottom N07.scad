include <BOSL2/beziers.scad>

$fn=50;

total_panel_height = 110;
panel_thickness=2.4;
body_depth = 88;
body_length = 56;
body_width = 55;

cutout_width = 18;
cutout_length = 54;
cutout_offset_x = 20.5;

#difference(){
    union(){
        // Main box
        translate([0, 20, 0])
            cube([
                body_width + panel_thickness * 2,
                body_length + panel_thickness*2,
                body_depth + panel_thickness]);
        
        // Mounting plate
        cube([body_width + panel_thickness * 2, total_panel_height, panel_thickness]);    
    }
    
   
    union(){
        // Main cavity
        translate([panel_thickness, 20 + panel_thickness, panel_thickness])
            cube([body_width, body_length, body_depth]);
        
        // Front panel cutout
        // 44mm long, 22mm high with allowance for standoffs
        translate([
            body_width + panel_thickness - cutout_width - cutout_offset_x,
            cutout_length/2 - panel_thickness,
            0]) cube([cutout_width, cutout_length, 5]);
        
        // Side cutout
        //translate([0, 20, panel_thickness + 30])
            //cube([35, body_length + panel_thickness * 2, body_depth]);
            
        
        rotate([90, 0, 0])
            translate([0, panel_thickness+10, -100])
                linear_extrude(100)
                    polygon(points=[
                        [0,0],
                        [body_width+panel_thickness-5,5],
                        [body_width+panel_thickness,body_depth],
                        [0,body_depth]]);
                    
        // PCB-mounting holes
        translate([body_width, panel_thickness+20, panel_thickness ])
            rotate([0, 90, 0]){
                translate([-body_depth+3.5, 3.5, 0]) cylinder(10, d=3);
                translate([-body_depth+3.5, body_length-3.5, 0]) cylinder(10, d=3);
                translate([-body_depth+3.5+58, 3.5, 0]) cylinder(10, d=3);
                translate([-body_depth+3.5+58, body_length-3.5, 0]) cylinder(10, d=3);
            } 
           
        // Panel-mounting holes
        translate([body_width+panel_thickness-10, 10, 0 ])
            cylinder(panel_thickness, d=5);
        translate([10, 10, 0 ])
            cylinder(panel_thickness, d=5);
        translate([10, total_panel_height-10, 0 ])
            cylinder(panel_thickness, d=5);
        translate([body_width+panel_thickness-10, total_panel_height-10, 0 ])
            cylinder(panel_thickness, d=5);
            
    }
    
    
}
