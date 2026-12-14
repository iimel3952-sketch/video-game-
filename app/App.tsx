import React,{useState} from 'react';
import {View,Text,ScrollView,Pressable,StyleSheet} from 'react-native';
const trucks=[["F-150",35000,400],["F-250 Super Duty",55000,475],["F-350 Dually",65000,500],["Sierra 1500",36000,420],["Silverado 3500HD",64000,470],["Ram 1500",35000,395],["Ram 3500 Dually",66000,430],["Semi Truck",150000,605]];
const modes=["Drag Racing","Highway Convoy","Gooseneck Hauling","Truck Show","Off-Road","Truck Pull","Night Meet","Farm","Vehicle Transport","Texas Rally"];
export default function App(){
 const [tab,setTab]=useState('Drive'); const [money,setMoney]=useState(50000); const [truck,setTruck]=useState('F-150'); const [color,setColor]=useState('#143c78'); const [lift,setLift]=useState(4); const [speed,setSpeed]=useState(0);
 return <View style={s.c}><Text style={s.h}>TRUCK LIFE USA</Text><Text style={s.m}>${money.toLocaleString()} · {truck} · {speed} MPH</Text>
 <View style={[s.truck,{backgroundColor:color,marginBottom:lift*3}]}><Text style={s.tt}>🛻 {truck}</Text><Text style={s.m}>Lift {lift}"</Text></View>
 <View style={s.row}>{['Drive','Dealership','Garage','Jobs','Modes'].map(t=><Pressable key={t} onPress={()=>setTab(t)} style={[s.b,tab===t&&s.on]}><Text style={s.bt}>{t}</Text></Pressable>)}</View>
 <ScrollView>
 {tab==='Drive'&&<View><Pressable style={s.big} onPress={()=>setSpeed(Math.min(120,speed+10))}><Text style={s.bt}>GAS +</Text></Pressable><Pressable style={s.big} onPress={()=>setSpeed(Math.max(0,speed-10))}><Text style={s.bt}>BRAKE</Text></Pressable><Text style={s.m}>Texas: Stockyards · Downtown · Speedway · Ranch · Mud Park · Drag Strip</Text></View>}
 {tab==='Dealership'&&trucks.map(([n,p,hp]:any)=><Pressable key={n} style={s.card} onPress={()=>{if(money>=p){setMoney(money-p);setTruck(n)}}}><Text style={s.bt}>{n}</Text><Text style={s.m}>${p.toLocaleString()} · {hp} HP — tap to buy</Text></Pressable>)}
 {tab==='Garage'&&<View><Text style={s.bt}>Paint</Text><View style={s.row}>{['#143c78','#aa0000','#111111','#eeeeee','#14532d','#7c3aed'].map(c=><Pressable key={c} onPress={()=>setColor(c)} style={[s.swatch,{backgroundColor:c}]}/>)}</View><Pressable style={s.big} onPress={()=>setLift(lift>=12?0:lift+2)}><Text style={s.bt}>Lift kit: {lift}"</Text></Pressable></View>}
 {tab==='Jobs'&&['Delivery $800','Hauling $1200','Farm $600','Tow $900','Transport $1500'].map(j=><Pressable key={j} style={s.card} onPress={()=>setMoney(money+parseInt(j.split('$')[1]))}><Text style={s.bt}>{j}</Text><Text style={s.m}>Tap to complete job</Text></Pressable>)}
 {tab==='Modes'&&modes.map(m=><View key={m} style={s.card}><Text style={s.bt}>{m}</Text></View>)}
 </ScrollView></View>}
const s=StyleSheet.create({c:{flex:1,backgroundColor:'#0f0f0f',padding:20,paddingTop:60},h:{color:'#fff',fontSize:32,fontWeight:'900'},m:{color:'#aaa',marginVertical:6},truck:{height:140,borderRadius:16,alignItems:'center',justifyContent:'center',marginTop:10},tt:{color:'#fff',fontSize:26,fontWeight:'800'},row:{flexDirection:'row',flexWrap:'wrap',gap:8,marginVertical:12},b:{backgroundColor:'#272727',padding:10,borderRadius:999},on:{backgroundColor:'#ff0033'},bt:{color:'#fff',fontWeight:'700'},big:{backgroundColor:'#272727',padding:18,borderRadius:12,marginVertical:6,alignItems:'center'},card:{backgroundColor:'#1f1f1f',padding:16,borderRadius:12,marginVertical:6},swatch:{width:44,height:44,borderRadius:22}});
