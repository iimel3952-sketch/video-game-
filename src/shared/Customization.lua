local C={}
C.Engines={"Diesel V8","Gasoline V8","Gasoline V6"}
C.EngineParts={"Block","Heads","Turbo","Twin Turbo","Intake","Intercooler","Injectors","Fuel Pump","Downpipe","ECU Tune","Transmission","Differential"}
C.Wheels={"Dually","Deep Dish","Forged","Polished","Chrome","Black","Multi-Spoke","Off-Road","Show"}
C.Tires={"All-Terrain","Mud-Terrain","Highway","Off-Road","Slicks","All-Season","Towing","Show","Low-Profile"}
C.Beds={"Short","Standard","Long","Flatbed","Utility","Service","Dually","Show","Ranch","Custom"}
C.Exhausts={"Single","Dual","Side Exit","Rear Exit","Stacks","Dual Stacks","Angled","Hood Exit","Large Diameter","Custom","Straight Pipe"}
C.Trailers={"Gooseneck Flatbed","Gooseneck Car Hauler","Enclosed","Equipment","Utility","Livestock","Boat","Fifth-Wheel","Heavy Hauling","Show","Multi-Car"}
C.PaintFinishes={"Gloss","Matte","Satin","Metallic","Pearl","Candy","Chrome","Two-Tone","Color-Shift"}
function C.defaultBuild(vehicleId) return {vehicle=vehicleId,engine="Diesel V8",hpBonus=0,wheel="Forged",wheelSize=24,tire="All-Terrain",tireSize=35,lift=4,bed="Standard",paint={r=20,g=40,b=120},finish="Metallic",exhaust="Dual",trailer=nil} end
function C.performance(build,base) local hp=base.hp+(build.hpBonus or 0); return {hp=hp,torque=base.torque+math.floor((build.hpBonus or 0)*1.8),topSpeed=90+hp/12,accel=hp/400} end
return C
