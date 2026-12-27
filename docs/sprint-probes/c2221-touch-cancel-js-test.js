const fs=require('fs');
const src=fs.readFileSync('/tmp/nr2/godot/scripts/web_touch_cancel.gd','utf8');
const m=src.match(/JavaScriptBridge\.eval\("""([\s\S]*?)"""/);
const listeners={};
const canvas={rect:{left:0,top:0,width:844,height:390},
 addEventListener(t,f){(listeners[t]=listeners[t]||[]).push(f);},
 removeEventListener(t,f){listeners[t]=(listeners[t]||[]).filter(x=>x!==f);},
 getBoundingClientRect(){return this.rect;}};
const win={};
new Function('window','document',m[1])(win,{querySelector:s=>s==='canvas'?canvas:null});
const fire=(t,ts)=>(listeners[t]||[]).forEach(f=>f({type:t,changedTouches:ts}));
const consume=id=>win.__neonTouchRelease?win.__neonTouchRelease.consume(id):false;
const T=(id,x,y)=>({identifier:id,clientX:x,clientY:y});
const rows=[];const rec=(l,g,w)=>rows.push([l,g,w,g===w?'ok':'MISMATCH']);
fire('touchend',[T(0,400,200)]);rec('tap ends inside canvas -> release',consume(0),false);
fire('touchend',[T(1,400,-40)]);rec('release above canvas -> canceled',consume(1),true);
fire('touchend',[T(6,-30,200)]);rec('release left of canvas -> canceled',consume(6),true);
fire('touchend',[T(7,900,200)]);rec('release right of canvas -> canceled',consume(7),true);
fire('touchend',[T(8,400,430)]);rec('release below canvas -> canceled',consume(8),true);
fire('touchend',[T(9,0,0)]);rec('release exactly on the top-left corner -> release',consume(9),false);
fire('touchcancel',[T(2,400,200)]);rec('touchcancel -> canceled',consume(2),true);
fire('touchcancel',[T(4,400,200)]);fire('touchend',[T(3,400,200)]);
rec('two fingers: first ends -> release',consume(3),false);
rec('two fingers: second cancels -> canceled',consume(4),true);
fire('touchend',[T(5,400,200)]);fire('touchend',[T(5,400,200)]);
rec('stale entry first use',consume(5),false);
rec('stale entry second use',consume(5),false);
rec('unknown id -> release',consume(99),false);
fire('touchend',[{identifier:10}]);rec('release with no coordinates -> release',consume(10),false);
win.__neonTouchRelease.dispose();
rec('after dispose -> release',consume(0),false);
for(const r of rows)console.log(r[0].padEnd(44)+'| got '+String(r[1]).padEnd(6)+'| want '+String(r[2]).padEnd(6)+'| '+r[3]);
console.log('mismatches='+rows.filter(r=>r[3]!=='ok').length);
