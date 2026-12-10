import json, sys, os
out_dir = sys.argv[1]

# class meta: key, colour (attribute-flavoured), emblem id
META = {
 'warrior':  ('#b8432f', 'hammer',   'STR', 'FUE'),
 'mercenary':('#c26a2a', 'crossbow', 'STR · DEX', 'FUE · DES'),
 'ranger':   ('#4f8f3a', 'bow',      'DEX', 'DES'),
 'huntress': ('#7a8a2c', 'spear',    'DEX · STR', 'DES · FUE'),
 'witch':    ('#7b4bb0', 'skull',    'INT', 'INT'),
 'sorceress':('#3a6fc4', 'orb',      'INT', 'INT'),
 'monk':     ('#2f8f8a', 'staff',    'DEX · INT', 'DES · INT'),
 'druid':    ('#a0662a', 'antler',   'STR · INT', 'FUE · INT'),
 'duelist':  ('#b0303f', 'swords',   'STR · DEX', 'FUE · DES'),
 'shadow':   ('#4b5a8c', 'dagger',   'DEX · INT', 'DES · INT'),
}

EN = {
 'lang':'en','title':'PoE2 1.0 Ascendancy Changes',
 'search':'An infographic summary of the Path of Exile 2 1.0.0 Full Release patch notes by class and ascendancy. Each change is a short colour-coded row, green for buffs, red for nerfs, yellow for mixed, with the before and after value. Styled like an in-game codex with stone, gold frames and a crest per class.',
 'h1':'Path of Exile 2 · 1.0 ascendancy changes',
 'sub':'From the <a href="https://pathofexile2.com/community/post/683">official 1.0.0 patch notes</a> (incl. 8 Dec update). Tap a sign to filter.',
 'global':'Every class','gcol':{'up':'Buffs','mix':'Mixed','down':'Nerfs'},'collapse':'Collapse all','expand':'Expand all','newcls':'New class','newasc':'New',
 'names':{'up':'Buff','down':'Nerf','mix':'Mixed','q':'New'},
 'foot':'Values are old → new. Master at Arms omitted: no details published.',
 'G':[
  ['down','Crit chance','Removed from the passive tree'],
  ['down','Max charges','Tree notables +2 → +1'],
  ['mix','Bleed · Poison · Impale','Sources removed from the tree'],
  ['up','Poison','Base duration 2 → 4s'],
  ['up','Bleed','Magnitude 15 → 30% of the hit'],
  ['up','Flasks','Recovery & charges ×2–2.5'],
  ['up','Charm slots','Up to 6 (was 3)'],
  ['down','Volatility','Removed from the game'],
  ['up','Gem reshaping','Hooded One turns gems back into uncut ones for gold'],
  ['up','Lineage supports','12 new'],
  ['mix','Trigger supports','Now deal attack or spell damage to match the skill'],
  ['mix','Spirit gemcutting','Raging Spirits moves to Witch · Convalescence removed'],
 ],
 'D':[
  ('warrior','Warrior',[
   ('Titan',0,[['up','Earthbreaker extra Aftershock','25→35%'],['up','Mace attack speed penalty','removed']]),
   ('Warbringer',0,[['up','Wooden Wall totem soak','20→30%'],['up','Turtle Charm blocked dmg taken','20→15%'],['mix','Ancestral Boost','2 ancestors · 50% less dmg']]),
   ('Smith of Kitava',0,[['up','Manifest Weapon','50% more dmg'],['up','Fire Spell on Hit','20–400% inc. dmg'],['down','Molten Fissure aftershocks','70% less dmg']]),
  ]),
  ('mercenary','Mercenary',[
   ('Tactician',0,[['up','Whoever Pays Best max Glory','×2'],['mix','Banners: 1 per type, ½ Glory/hit','cost 200→100']]),
   ('Witch Hunter',0,[['down','Sorcery Ward cap','32k→5k']]),
   ('Gemling Legionnaire',0,[['down','Advanced Thaumaturgy quality','mostly cut'],['down','Frost Wall · Spark bonus','400→100% · +4→+3']]),
  ]),
  ('ranger','Ranger',[
   ('Deadeye',0,[['up','Lightning Arrow attack speed','90→100%'],['up','Spiral Volley per Frenzy','30→60% more'],['down','Crit & Frenzy nodes','removed']]),
   ('Pathfinder',0,[['up','Concoction effectiveness','185→281%'],['up','Running Assault move penalty','30→40% less'],['up','Evasion as elemental DR','50→60%']]),
  ]),
  ('huntress','Huntress',[
   ('Amazon',0,[['up','Spear skills move penalty','70→50%'],['down','Twister damage','232→171%']]),
   ('Ritualist',0,[['mix','Blood Boil','reworked']]),
   ('Spirit Walker',0,[['down','Primal Bounty proj. speed','68→25%'],['up','Primal Bounty gain as cold','+5–8%'],['mix','Tame damage fix (weak −, strong +)','−55% @ gem 20']]),
  ]),
  ('witch','Witch',[
   ('Infernalist',0,[['up','Loyal Pack','+2 hounds'],['up','Demon Magus · 3 Covenants','new'],['down','Beidat life reservation','25→33%']]),
   ('Blood Mage',0,[['up','Dominion of Blood','new'],['mix','Blood Barbs · Sanguine Tides','reworked'],['down','Gore Spike','removed']]),
   ('Lich',0,[['mix','Essence Drain','weaker early · stronger late']]),
   ('Abyssal Lich',0,[['down','Storm Mage soul','25% spell dmg → regen'],['down','Warrior soul','15% atk dmg → 10% block'],['up','Frost Mage soul','10% gain as cold']]),
  ]),
  ('sorceress','Sorceress',[
   ('Stormweaver',0,[['up','Arc · Fireball · Firestorm dmg','+19–52%'],['down','Arc infused bonus','200→100% more'],['down','Eye of Winter · Lightning Conduit','dmg cut']]),
   ('Chronomancer',0,[['mix','Cooldown starts','on effect, not cast'],['up','Arcane Surge duration','4→8s']]),
   ('Disciple of Varashta',0,[['up','Kelari\'s beetle spawns','scale with CDR']]),
  ]),
  ('monk','Monk',[
   ('Invoker',0,[['up','Blizzard / Thunder gain as extra','10→15%'],['up','Unbound Avatar ele dmg','40→50% more'],['up','Evasion penalty','35→25%']]),
   ('Acolyte of Chayula',0,[['up','New nodes','Keeper · Herald · swap'],['mix','Unravelling','4 choices'],['down','Inner Turmoil','removed']]),
   ('Martial Artist',0,[['down','Fists of Stone crit · AoE','+3→+2% · 32→22%'],['down','Hollow Form','no Power Charges']]),
  ]),
  ('druid','Druid',[
   ('Oracle',0,[['up','Totem cost efficiency','+50%'],['down','Forced Outcome crit loss/miss','30→50%'],['mix','First Sting poison chance · mag.','30→50% · 80→30%']]),
   ('Shaman',0,[['up','Totem tree nodes','+37'],['up','Recoup small nodes','3→4%']]),
  ]),
  ('duelist','Duelist',[
   ('Knight',1,[['q','Honourbound Blade','Valour → Waves of Justice'],['q','Summon Squire','gearable companion'],['q','Bannerlord','5 Standards']]),
  ]),
  ('shadow','Shadow',[
   ('Assassin',1,[['q','Killstreak','milestones to 1000 kills'],['q','Lethal Venom','Necrotic Poison'],['q','Stealth kit','Bloodstalker · Mark']]),
   ('Infiltrator',1,[['q','Heists','Impale · Traps · Runes'],['q','The Grand Heist','item, totem or buff'],['q','Stolen Sight','+20% acc. & evasion']]),
  ]),
 ]}

ES = {
 'lang':'es','title':'PoE2 1.0 Ascendencias',
 'search':'Infografía de las notas del parche 1.0.0 de Path of Exile 2 por clase y ascendencia. Cada cambio es una fila corta con color, verde para buffs, rojo para nerfs y amarillo para mixtos, con el valor antes y después. Estilo de códice del juego con piedra, marcos dorados y un emblema por clase.',
 'h1':'Path of Exile 2 · 1.0: cambios de ascendencias',
 'sub':'Según las <a href="https://pathofexile2.com/community/post/683">notas oficiales del parche 1.0.0</a> (con la actualización del 8 dic.). Pulsa un signo para filtrar.',
 'global':'Todas las clases','gcol':{'up':'Buffs','mix':'Mixtos','down':'Nerfs'},'collapse':'Contraer todo','expand':'Expandir todo','newcls':'Clase nueva','newasc':'Nueva',
 'names':{'up':'Buff','down':'Nerf','mix':'Mixto','q':'Nuevo'},
 'foot':'Valores: antes → después. Nombres oficiales del cliente en español; lo nuevo de 1.0 sin traducir sigue en inglés. Se omite Master at Arms: sin detalles publicados.',
 'G':[
  ['down','Prob. de crítico','Eliminada del árbol de pasivas'],
  ['down','Cargas máximas','Notables del árbol +2 → +1'],
  ['mix','Sangrado · Veneno · Empalamiento','Fuentes eliminadas del árbol'],
  ['up','Veneno','Duración base 2 → 4 s'],
  ['up','Sangrado','Magnitud 15 → 30% del impacto'],
  ['up','Frascos','Recuperación y cargas ×2–2,5'],
  ['up','Espacios de viales','Hasta 6 (antes 3)'],
  ['down','Volatilidad','Eliminada del juego'],
  ['up','Remodelar gemas','El Encapuchado las devuelve a gemas sin tallar por oro'],
  ['up','Soportes de linaje','12 nuevos'],
  ['mix','Soportes de activación','Ahora hacen daño de ataque o hechizo según la habilidad'],
  ['mix','Tallado de espíritu','Raging Spirits pasa a Bruja · Convalescence eliminada'],
 ],
 'D':[
  ('warrior','Guerrero',[
   ('Titan',0,[['up','Rompesuelos: Réplica adicional','25→35%'],['up','Penalización de vel. de mazas','eliminada']]),
   ('Adalid de guerra',0,[['up','Muro de madera: absorción','20→30%'],['up','Amuleto de tortuga: daño bloqueado','20→15%'],['mix','Fortalecimiento ancestral','2 ancestros · 50% menos daño']]),
   ('Herrero de Kitava',0,[['up','Manifestar arma','50% más daño'],['up','Hechizo de fuego al impactar','20–400% aum. daño'],['down','Réplicas de Fisuras fundidas','70% menos daño']]),
  ]),
  ('mercenary','Mercenario',[
   ('Estratega',0,[['up','Quien pague mejor: Gloria máx.','×2'],['mix','Estandartes: 1 por tipo, ½ Gloria','coste 200→100']]),
   ('Cazador de brujas',0,[['down','Barrera mágica: tope','32k→5k']]),
   ('Legionario gemita',0,[['down','Taumaturgia avanzada: calidad','casi todo recortado'],['down','Muro de hielo · Chispa','400→100% · +4→+3']]),
  ]),
  ('ranger','Exploradora',[
   ('Tiradora',0,[['up','Flecha de rayo: vel. de ataque','90→100%'],['up','Salva espiralada por frenesí','30→60% más'],['down','Nodos de crítico y frenesí','eliminados']]),
   ('Rastreadora',0,[['up','Efectividad de Sustancias','185→281%'],['up','Asalto a la carrera: penalización','30→40% menos'],['up','Prácticas sostenibles: Evasión','50→60%']]),
  ]),
  ('huntress','Cazadora',[
   ('Amazona',0,[['up','Lanzas: penalización de movimiento','70→50%'],['down','Daño de Torbellino','232→171%']]),
   ('Ritualista',0,[['mix','Forúnculo sangriento','rehecho']]),
   ('Caminante espiritual',0,[['down','Profusión primitiva: vel. proyectil','68→25%'],['up','Profusión primitiva: como frío','+5–8%'],['mix','Arreglo de daño de bestias domadas','−55% a nv. 20']]),
  ]),
  ('witch','Bruja',[
   ('Infernalista',0,[['up','Loyal Pack','+2 sabuesos'],['up','Demon Magus · 3 Covenants','nuevos'],['down','Nodos de Beidat: reserva de vida','25→33%']]),
   ('Maga de sangre',0,[['up','Dominion of Blood','nuevo'],['mix','Púas sangrientas · Mareas sanguinas','rehechos'],['down','Estaca sangrienta','eliminada']]),
   ('Liche',0,[['mix','Drenar esencia','peor al inicio · mejor al final']]),
   ('Liche abisal',0,[['down','Alma de Storm Mage','25% daño hechizos → maná'],['down','Alma de Warrior','15% daño ataque → 10% bloqueo'],['up','Alma de Frost Mage','10% ganado como frío']]),
  ]),
  ('sorceress','Hechicera',[
   ('Tejetormentas',0,[['up','Arco eléctrico · Bola de fuego · Tormenta de fuego','+19–52%'],['down','Arco eléctrico con infusión','200→100% más'],['down','Ojo del invierno · Conducto de rayo','daño recortado']]),
   ('Cronomante',0,[['mix','El enfriamiento empieza','con el efecto'],['up','Sobrecarga arcana: duración','4→8 s']]),
   ('Discípula de Varashta',0,[['up','Maldición de Kelari: escarabajos','escala con enfriamiento']]),
  ]),
  ('monk','Monje',[
   ('Invocador',0,[['up','Soy la ventisca... / Soy el trueno...','10→15%'],['up','Avatar desatado: daño elemental','40→50% más'],['up','...y protégeme de todo mal: Evasión','35→25%']]),
   ('Acólito de Chayula',0,[['up','Nodos nuevos','Keeper · Herald · intercambio'],['mix','Desmoronamiento','4 opciones'],['down','Tormento interno','eliminado']]),
   ('Artista marcial',0,[['down','Fists of Stone: crítico · área','+3→+2% · 32→22%'],['down','Forma hueca','sin cargas de poder']]),
  ]),
  ('druid','Druida',[
   ('Oráculo',0,[['up','Armonía interior: coste de tótems','+50%'],['down','Resultado forzado: pérdida por fallo','30→50%'],['mix','First Sting: prob. · magnitud de Veneno','30→50% · 80→30%']]),
   ('Chamán',0,[['up','Nodos de tótems en el árbol','+37'],['up','Nodos pequeños de Recobro','3→4%']]),
  ]),
  ('duelist','Duelista',[
   ('Knight',1,[['q','Honourbound Blade','Valor → Waves of Justice'],['q','Summon Squire','compañero equipable'],['q','Bannerlord','5 estandartes']]),
  ]),
  ('shadow','Sombra',[
   ('Assassin',1,[['q','Killstreak','hitos hasta 1000 bajas'],['q','Lethal Venom','Necrotic Poison'],['q','Kit de sigilo','Bloodstalker · Mark']]),
   ('Infiltrator',1,[['q','Golpes','Empalamiento · trampas · runas'],['q','The Grand Heist','objeto, tótem o buff'],['q','Stolen Sight','+20% Precisión y Evasión']]),
  ]),
 ]}

EMB = {
 'hammer':'<path d="M24 14v28"/><rect x="12" y="6" width="24" height="10" rx="2"/><path d="M20 42h8"/>',
 'crossbow':'<path d="M8 18q16-12 32 0"/><path d="M8 18l16 6 16-6"/><path d="M24 10v32"/><path d="M20 38h8"/>',
 'bow':'<path d="M14 6q18 18 0 36"/><path d="M14 6v36"/><path d="M8 24h32"/><path d="M36 20l4 4-4 4"/>',
 'spear':'<path d="M12 40L34 18"/><path d="M34 18l6-12-12 6z"/><path d="M14 30l4 4"/>',
 'skull':'<path d="M12 22a12 12 0 1 1 24 0v6l-4 3v5H16v-5l-4-3z"/><circle cx="19" cy="23" r="3"/><circle cx="29" cy="23" r="3"/><path d="M22 36v-3M26 36v-3"/>',
 'orb':'<circle cx="24" cy="14" r="7"/><path d="M24 21v21"/><path d="M14 8l3 3M34 8l-3 3M24 2v3"/>',
 'staff':'<path d="M10 40L38 8"/><circle cx="24" cy="24" r="12"/><path d="M24 12a6 6 0 0 1 0 12a6 6 0 0 0 0 12"/>',
 'antler':'<path d="M24 42V24"/><path d="M24 24q-10-2-12-14M18 17l-8 0M24 24q10-2 12-14M30 17l8 0"/><path d="M14 10l-2-4M34 10l2-4"/>',
 'swords':'<path d="M10 38L36 8M38 38L12 8"/><path d="M14 28l6 6M34 28l-6 6"/>',
 'dagger':'<path d="M18 40l4-4 16-28-20 22-4 4z"/><path d="M12 30l6 6"/><path d="M34 34a8 8 0 1 1-6-12a6 6 0 1 0 6 12z"/>',
}

TPL = open(os.path.join(os.path.dirname(__file__),'summary_tpl.html'),encoding='utf-8').read()
def build(L, fn):
    data = {'names':L['names'],'G':L['G'],'gcol':L['gcol'],'collapse':L['collapse'],'expand':L['expand'],'newcls':L['newcls'],'newasc':L['newasc'],
            'D':[{'k':k,'c':c,'col':META[k][0],'attr':META[k][2] if L['lang']=='en' else META[k][3],
                  'emb':META[k][1],'isNew':k in('duelist','shadow'),
                  'a':[{'n':n,'isNew':bool(nw),'l':l} for n,nw,l in asc]} for k,c,asc in L['D']],
            'emb':EMB}
    h = TPL
    for key in ('lang','title','search','h1','sub','global','foot'):
        h = h.replace('{{'+key+'}}', L[key])
    h = h.replace('{{DATA}}', json.dumps(data, ensure_ascii=False).replace('</','<\\/'))
    open(os.path.join(out_dir,fn),'w',encoding='utf-8').write(h)
build(EN,'summary.html'); build(ES,'summary.es.html')
print('ok')
