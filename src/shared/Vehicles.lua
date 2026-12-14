-- Vehicle catalog (original fictionalized names)
local Vehicles={
 {id="f150",brand="Ford-style",model="F-150",price=35000,hp=400,torque=410,type="pickup"},
 {id="f250",brand="Ford-style",model="F-250 Super Duty",price=55000,hp=475,torque=1050,type="pickup",diesel=true},
 {id="f350",brand="Ford-style",model="F-350 Super Duty",price=65000,hp=500,torque=1200,type="pickup",diesel=true,dually=true},
 {id="sierra1500",brand="GMC-style",model="Sierra 1500",price=36000,hp=420,torque=460,type="pickup"},
 {id="sierra2500",brand="GMC-style",model="Sierra 2500HD",price=58000,hp=470,torque=975,type="pickup",diesel=true},
 {id="silverado1500",brand="Chevy-style",model="Silverado 1500",price=35500,hp=420,torque=460,type="pickup"},
 {id="silverado3500",brand="Chevy-style",model="Silverado 3500HD",price=64000,hp=470,torque=975,type="pickup",diesel=true,dually=true},
 {id="ram1500",brand="Ram-style",model="Ram 1500",price=35000,hp=395,torque=410,type="pickup"},
 {id="ram2500",brand="Ram-style",model="Ram 2500",price=57000,hp=420,torque=1075,type="pickup",diesel=true},
 {id="ram3500",brand="Ram-style",model="Ram 3500",price=66000,hp=430,torque=1075,type="pickup",diesel=true,dually=true},
 {id="semi",brand="Semi",model="Semi Truck",price=150000,hp=605,torque=2050,type="semi",diesel=true},
 {id="tow",brand="Work",model="Tow Truck",price=90000,hp=450,torque=900,type="work",diesel=true},
}
return Vehicles
