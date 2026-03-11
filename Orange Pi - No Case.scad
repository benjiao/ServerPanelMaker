include <BOSL2/beziers.scad>

$fn=50;

total_panel_height = 110;
panel_thickness=2.4;
hole_depth = 85;
hole_length = 56;
hole_width = 35;

#difference(){
    union(){
        // Main box
        translate([0, 20, 0])
            cube([
                hole_width + panel_thickness * 2,
                hole_length+panel_thickness*2,
                hole_depth + panel_thickness]);
        
        // Mounting plate
        cube([hole_width + panel_thickness * 2, total_panel_height, panel_thickness]);    
    }
    
   
    union(){
        // Main cavity
        translate([panel_thickness, 20 + panel_thickness, panel_thickness])
            cube([hole_width, hole_length, hole_depth]);
        
        // Front panel cutout
        // 44mm long, 22mm high with allowance for standoffs
        translate([panel_thickness + hole_width - 30, panel_thickness + 20 + 6, 0])
            cube([25, 44, 5]);
        
        // Side cutout
        //translate([0, 20, panel_thickness + 30])
            //cube([35, hole_length + panel_thickness * 2, hole_depth]);
            
        
        rotate([90, 0, 0])
            translate([0, panel_thickness+10, -100])
                linear_extrude(100)
                    polygon(points=[
                        [0,0],
                        [hole_width+panel_thickness-5,5],
                        [hole_width+panel_thickness,hole_depth],
                        [0,hole_depth]]);
                    
        // PCB-mounting holes
        translate([hole_width, panel_thickness+20, panel_thickness ])
            rotate([0, 90, 0]){
                translate([-2.5, 2.5, 0]) cylinder(10, d=3);
                translate([-2.5, hole_length-2.5, 0]) cylinder(10, d=3);
                translate([-hole_depth+2.5, 2.5, 0]) cylinder(10, d=3);
                translate([-hole_depth+2.5, hole_length-2.5, 0]) cylinder(10, d=3);
            } 
           
        // Panel-mounting holes
        translate([hole_width+panel_thickness-10, 10, 0 ])
            cylinder(panel_thickness, d=5);
        translate([10, 10, 0 ])
            cylinder(panel_thickness, d=5);
        translate([10, total_panel_height-10, 0 ])
            cylinder(panel_thickness, d=5);
        translate([hole_width+panel_thickness-10, total_panel_height-10, 0 ])
            cylinder(panel_thickness, d=5);
            
    }
    
    
}
