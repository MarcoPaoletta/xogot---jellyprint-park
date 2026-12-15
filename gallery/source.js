import * as T from 'three'
import {OrbitControls} from 'three/examples/jsm/controls/OrbitControls.js'
import {GLTFLoader} from 'three/examples/jsm/loaders/GLTFLoader.js'
const $=id=>document.getElementById(id), canvas=document.querySelector('canvas')
const data=[
['Jelly','Jelly','Scaled spheres form the body, feet, flippers and face. Smaller shapes add the highlights, blush and tongue. In play, a shared material fades back to white as ink runs out. Try the color selector.'],
['Corgi','Corgi'],['Duck','Duck'],['Red','Red panda'],['Hippo','Hippo'],
['Fountain','Paint fountain','Overlapping cylindrical basins form a clover. A central stem, shallow bowl and floating droplets carry the paint color.'],
['Slide','Slide','A tilted beveled slab sits between guardrails, with a separate landing and ladder.'],
['Swings','Swings','Angled supports hold the crossbar. Narrow rods suspend two rounded seats.'],
['Carousel','Carousel','Six seats and poles repeat around a cylindrical deck under a flattened sphere canopy.'],
['Seesaw','Seesaw','A tilted beam balances on a cylindrical pivot, with a seat at each end.'],
['Ladder','Climbing frame','Seven bright rungs span a pair of uprights.'],
['Tree','Tree','Three overlapping ellipsoids shade a cylinder trunk.'],
['Bush','Flower bush','Four low rounded leaves surround a separate daisy scene.'],
['Daisy','Daisy','Six flattened spheres radiate around a raised yellow center.'],
['Bench','Bench','Beveled slats form the seat and backrest on two simple supports.'],
['Lamp','Lamp','A slender cylinder supports a glowing globe, flattened cap and round finial.'],
['Fence','Fence','Two long rails connect a row of evenly spaced, rounded posts.'],
['Hedge','Hedge','A single rounded box repeats along the garden perimeter.'],
['Tile','Stamp tile','A small guide disc sits above a beveled tile. The game changes the material when the jelly stamps it.'],
['Poster','Easel','Splayed legs support a framed panel. This display arranges the movable pixel pieces into the six-by-six sun.'],
['Splash','Paint splash','Twelve droplets normally scatter from a landing. They are spread into a ring here for inspection.'],
['Confetti','Confetti','Thin beveled pieces fall during the reveal. This gallery spreads them apart to show the individual pieces.'],
...['Sunny','Minnow','Bloom','Shine','Whiskers'].map((id,i)=>[id,['Sun','Fish','Flower','Heart','Fox'][i]+' details','These raised details sit on the painted tiles. The game reuses the same geometry for the easel and projects its shapes into the HUD. Only the detail layer is shown here.'])]
const loader=new GLTFLoader(), cache=new Map(),scene=new T.Scene(),cam=new T.PerspectiveCamera(34,1,.01,100)
const renderer=new T.WebGLRenderer({canvas,alpha:true,antialias:true,preserveDrawingBuffer:true})
renderer.setPixelRatio(Math.min(devicePixelRatio,2))
const orbit=new OrbitControls(cam,canvas)
orbit.minDistance=1.5;orbit.maxDistance=18;orbit.enableDamping=true;orbit.autoRotateSpeed=1.25
const light=new T.DirectionalLight(0xfff2df,2.25);light.position.set(-4,6,4)
scene.add(light,new T.HemisphereLight(0xfffaff,0xe5d8ff,1.87))
const grid=new T.GridHelper(16,32,0xb3a3ca,0xb3a3ca);grid.material.transparent=true;grid.material.opacity=.4;grid.visible=false;scene.add(grid)
const tex=document.createElement('canvas');tex.width=tex.height=128
const ctx=tex.getContext('2d'),grad=ctx.createRadialGradient(64,64,0,64,64,64)
grad.addColorStop(0,'#39245c66');grad.addColorStop(1,'#39245c00');ctx.fillStyle=grad;ctx.fillRect(0,0,128,128)
const shadow=new T.Mesh(new T.PlaneGeometry(2.6,2.1),new T.MeshBasicMaterial({map:new T.CanvasTexture(tex),transparent:true,depthWrite:false}))
shadow.rotation.x=-Math.PI/2;scene.add(shadow)
let selected=0,active,filtered=[],serial=0
const animal=i=>i>=1&&i<=4
async function build(i){
 const gltf=await loader.loadAsync('models/'+data[i][0]+'.glb'),obj=gltf.scene
 const mixer=gltf.animations.length?new T.AnimationMixer(obj):null
 if(mixer){mixer.clipAction(gltf.animations[0]).play();mixer.setTime(0)}
 obj.updateMatrixWorld(true)
 const box=new T.Box3().setFromObject(obj,true),size=box.getSize(new T.Vector3()),factor=2/Math.max(...size.toArray())
 const group=new T.Group();group.add(obj);obj.position.sub(box.getCenter(new T.Vector3()));group.scale.setScalar(factor)
 const mats=new Set(),parts=[];let faces=0,verts=0
 obj.traverse(m=>{if(!m.isMesh)return
 const geom=m.geometry,n=geom.attributes.position.count
 faces+=(geom.index?.count??n)/3;verts+=n;mats.add(m.material);m.userData.base=m.material;parts.push(m)})
 return {group,parts,mixer,y:-size.y*factor/2,stats:[faces,verts,parts.length,mats.size]}
}
function get(i){if(!cache.has(i))cache.set(i,build(i));return cache.get(i)}
function reset(){orbit.target.set(0,0,0);cam.position.set(...(selected>=22?[0,5,.35]:[1.5,1.14,4.6]));cam.position.multiplyScalar(Math.max(1,.92/cam.aspect));orbit.update()}
const lines=new T.MeshBasicMaterial({color:0x372760,wireframe:true})
function shade(){
 active?.parts.forEach(m=>{m.material=$('wire').classList.contains('on')?lines:m.userData.base
 if(m.material!==lines&&selected===0&&/^(Foot|Body|Flipper)/.test(m.name))m.material.color.set(['white','#1da8ff','#ff3555','#ffcf13','#77cf31','#ff7928','#ab58ef'][$('ink').selectedIndex])})
}
async function show(i){
 const req=++serial;selected=i
 const [id,title,desc]=data[i],pack=animal(i)
 history.replaceState(null,'','#'+id)
 $('msg').textContent='Loading…'
 $('name').textContent=title;$('source').textContent=pack?'GOBKIT  /  CC0':'ORIGINAL  /  GODOT 4.8'
 $('num').textContent=String(i+1).padStart(2,'0')+' / '+data.length
 $('story').textContent=pack?'Gobkit supplied this textured, rigged model in the Free Animal Pack. The park uses the original GLB and plays the opening 1.35 seconds of its animation forward and backward to keep the spectator in place.':'I ran GDScript in the Xogot editor with xo eval. Godot primitives and custom bevels built with SurfaceTool supplied the geometry. No Blender or Xogot Modeler was used. '+desc
 $('link').href=pack?'https://gobkit.itch.io/gobkit-free-animal-pack':'https://github.com/MarcoPaoletta/xogot---jellyprint-park/blob/main/scenes/'+id+'.tscn'
 $('link').textContent=pack?'View the original pack ↗':'View Godot scene ↗'
 $('ink').hidden=i!==0;$('idle').hidden=!pack
 document.querySelectorAll('#list button').forEach(b=>b.classList.toggle('on',+b.dataset.i===i))
 const btn=$('list').querySelector('.on');if(btn){const l=$('list');if(l.scrollWidth>l.clientWidth)l.scrollLeft+=btn.getBoundingClientRect().left-l.getBoundingClientRect().left;else if(btn.offsetTop-l.scrollTop>l.clientHeight-55||btn.offsetTop<l.scrollTop)l.scrollTop=btn.offsetTop-90}
 if(active)scene.remove(active.group)
 try{const a=await get(i);if(req!==serial)return;active=a;scene.add(a.group);grid.position.y=shadow.position.y=a.y-.01;shade();reset()
 document.querySelector('.stats').innerHTML=a.stats.map((v,j)=>'<div><b>'+v.toLocaleString('en-US')+'</b><small>'+['Triangles','Vertices','Meshes','Materials'][j]+'</small></div>').join('')
 $('msg').textContent=''}catch(e){$('msg').textContent='Unable to load model';console.error(e)}
}
function list(){
 filtered=data.map((_,i)=>i).filter(i=>data[i][1].toLowerCase().includes($('q').value.trim().toLowerCase())&&(!$('filter').selectedIndex||animal(i)===($('filter').selectedIndex===2)))
 $('count').textContent='· '+filtered.length
 $('list').innerHTML=filtered.map(i=>'<button data-i="'+i+'" class="'+(selected===i?'on':'')+'"><img alt="" src="thumbs/'+data[i][0]+'.png"><span>'+data[i][1]+'<small>'+(animal(i)?'Gobkit':'Original')+'</small></span></button>').join('')||'No matching models'
 for(const b of $('list').children)b.onclick=()=>show(+b.dataset.i)
 if(filtered.length&&!filtered.includes(selected))show(filtered[0])
}
$('q').oninput=$('filter').onchange=list
for(const [id,dir] of [['prev',-1],['next',1]])$(id).onclick=()=>filtered.length&&show(filtered[(filtered.indexOf(selected)+dir+filtered.length)%filtered.length])
$('reset').onclick=reset;$('full').onclick=()=>document.fullscreenElement?document.exitFullscreen():$('panel').requestFullscreen()
$('ink').onchange=shade
for(const id of ['wire','grid','spin','idle'])$(id).onclick=()=>{const on=$(id).classList.toggle('on');$(id).setAttribute('aria-pressed',on);if(id==='spin')orbit.autoRotate=on;if(id==='grid')grid.visible=on;shade()}
$('idle').click()
function resize(){const w=canvas.clientWidth,h=canvas.clientHeight;renderer.setSize(w,h,false);cam.aspect=w/h;cam.updateProjectionMatrix();reset()}
new ResizeObserver(resize).observe(canvas);resize()
renderer.setAnimationLoop(t=>{if(active?.mixer&&$('idle').classList.contains('on'))active.mixer.setTime(.675*(1-Math.cos(t*.00233)));orbit.update();renderer.render(scene,cam)})
list();show(Math.max(0,data.findIndex(a=>a[0]===location.hash.slice(1))))
