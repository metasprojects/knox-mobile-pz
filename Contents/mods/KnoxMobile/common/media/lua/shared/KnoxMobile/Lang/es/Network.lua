-- Spanish for the story lines added in 0.3.0 ("The Network"). Same rules as Voices.lua: neutral Latin American
-- Spanish, "tú", the same {slots} and [a|b] groups as the English key.
return {
    -- A bandit clan's phones (Core/ClanChatter) --------------------------------------------------------------
    ["Everybody back at camp by dark. {mate}, that means you"] =
        "Todos de vuelta al campamento antes de que oscurezca. {mate}, eso va para ti",
    ["Saw a car on the [highway|county road|bridge]. Somebody's still driving. Find out who"] =
        "Vi un carro en [la carretera|el camino del condado|el puente]. Alguien sigue manejando. Averig\195\188en qui\195\169n",
    ["House with the [blue|green] shutters has people in it. We go in [tomorrow|Sunday|tonight]"] =
        "La casa de las persianas [azules|verdes] tiene gente adentro. Entramos [ma\195\177ana|el domingo|esta noche]",
    ["{mate} wants to trade with them. We don't trade"] = "{mate} quiere hacer trueque con ellos. Nosotros no hacemos trueque",
    ["Ammo count tonight. Nobody wastes a bullet on the dead, use the bat"] =
        "Esta noche contamos las balas. Nadie gasta una bala en los muertos, usen el bate",
    ["If they've got a generator they've got fuel. Take both"] = "Si tienen generador tienen gasolina. Ll\195\169vense las dos cosas",
    ["Stay off the radio. Phones only. Anybody can listen to a radio"] =
        "Nada de radio. Solo tel\195\169fonos. Cualquiera puede escuchar un radio",
    ["Leave the old man alone. He told us where the store was"] = "Dejen en paz al viejo. \195\137l nos dijo d\195\179nde estaba la tienda",
    ["New rule: you take it, you share it"] = "Regla nueva: lo que agarras, lo compartes",
    ["Two of them at the gas station. Let them fill up first"] = "Hay dos en la gasolinera. Dejen que llenen el tanque primero",
    ["{mate2} is asking too many questions. Watch that"] = "{mate2} anda haciendo demasiadas preguntas. Ojo con eso",
    ["Burn the truck. They'll know it was us"] = "Quemen la camioneta. Van a saber que fuimos nosotros",
    ["Somebody keeps leaving food out by the road. Find them"] = "Alguien sigue dejando comida junto al camino. Encu\195\169ntrenlo",
    ["Gate stays chained. Knock twice, then once"] = "El port\195\179n se queda con cadena. Toquen dos veces, luego una",
    ["They've got lights on in the [church|school|farmhouse]. That's ours by Friday"] =
        "Tienen luces prendidas en [la iglesia|la escuela|la granja]. Para el viernes es nuestra",
    ["Nobody touches the medicine. That's for camp"] = "Nadie toca la medicina. Es para el campamento",
    ["{mate}, quit texting your girl. She's not answering"] = "{mate}, deja de escribirle a tu novia. No va a contestar",
    ["We move camp if anybody follows you back"] = "Si alguien te sigue de vuelta, movemos el campamento",
    ["Saw smoke [north|east|past the creek]. Somebody's cooking. Go see what"] =
        "Vi humo [al norte|al este|pasando el arroyo]. Alguien est\195\161 cocinando. Vayan a ver qu\195\169",
    ["Don't wave at anybody. Don't let them see your face"] = "No le saluden a nadie. Que no les vean la cara",
    ["{owner}, answer. Where'd you go"] = "{owner}, contesta. \194\191A d\195\179nde te fuiste?",
    ["{owner} went to the house with the shutters and didn't come back"] =
        "{owner} fue a la casa de las persianas y no regres\195\179",
    ["If somebody's reading this, we know where you are"] = "Si alguien est\195\161 leyendo esto, sabemos d\195\179nde est\195\161s",
    ["Nobody goes after {owner}. We wait"] = "Nadie va a buscar a {owner}. Esperamos",
    ["Whoever has {owner}'s phone: bring it back to camp"] = "Quien tenga el tel\195\169fono de {owner}: tr\195\161elo al campamento",
    ["Stop texting {owner}. Not coming back"] = "Dejen de escribirle a {owner}. No va a volver",
    ["Somebody took {owner}'s things. Find out who"] = "Alguien se llev\195\179 las cosas de {owner}. Averig\195\188en qui\195\169n",
    ["you take watch or me"] = "haces guardia t\195\186 o yo",
    ["dont tell the boss about the cigarettes"] = "no le digas al jefe lo de los cigarros",
    ["need batteries for the flashlight"] = "necesito pilas para la linterna",
    ["my turn to sleep. wake me at 2"] = "me toca dormir. despi\195\169rtame a las 2",
    ["you still got the keys to the van"] = "todav\195\173a tienes las llaves de la camioneta",
    ["that last house had nothing. waste of a day"] = "la \195\186ltima casa no ten\195\173a nada. d\195\173a perdido",
    ["where r you"] = "d\195\179nde est\195\161s",
    ["boss says ur gone"] = "el jefe dice que ya no est\195\161s",
    ["i hid ur stuff"] = "escond\195\173 tus cosas",
    ["come back man"] = "regresa, hermano",
    ["they think somebody got you"] = "creen que alguien te agarr\195\179",
    ["The clan"] = "La banda",

    -- Jobs by text (Core/Jobs) -------------------------------------------------------------------------------
    ["It's {giver}. My boy cut his leg and now it's red and hot. If you find antibiotics, bring them to {place}"] =
        "Soy {giver}. Mi hijo se cort\195\179 la pierna y ahora est\195\161 roja y caliente. Si encuentras antibi\195\179ticos, tr\195\161elos a {place}",
    ["Need antibiotics. Anything. We're at {place}. Knock three times so we know it's you"] =
        "Necesito antibi\195\179ticos. Lo que sea. Estamos en {place}. Toca tres veces para saber que eres t\195\186",
    ["Got your number off the board at the store. Do you have antibiotics? {place}. Please"] =
        "Saqu\195\169 tu n\195\186mero del tablero de la tienda. \194\191Tienes antibi\195\179ticos? {place}. Por favor",
    ["Mama's hip is bad and we're out of pills. Could you bring some to {place}? We'll make it worth it"] =
        "A mam\195\161 le duele mucho la cadera y no nos quedan pastillas. \194\191Podr\195\173as traer unas a {place}? Te lo vamos a pagar bien",
    ["Anybody have painkillers? Bottle of anything. {place}, back door"] =
        "\194\191Alguien tiene analg\195\169sicos? Un frasco de lo que sea. {place}, puerta de atr\195\161s",
    ["My husband can't sleep for the pain. If you find pills, we're at {place}"] =
        "Mi esposo no puede dormir del dolor. Si encuentras pastillas, estamos en {place}",
    ["Cut my hand open on a window getting in here. Got bandages? {place}"] =
        "Me cort\195\169 la mano con una ventana al entrar aqu\195\173. \194\191Tienes vendas? {place}",
    ["We need bandages, as many as you can spare. {place}. Come round the side"] =
        "Necesitamos vendas, todas las que puedas. {place}. Entra por un costado",
    ["Ran out of clean rags two days ago. Bandages to {place} if you can"] =
        "Se nos acabaron los trapos limpios hace dos d\195\173as. Vendas a {place} si puedes",
    ["Our radio's dead and it's all we have for news. Batteries to {place}, if you have any"] =
        "Se muri\195\179 el radio y es lo \195\186nico que tenemos para las noticias. Pilas a {place}, si tienes",
    ["Need batteries for the flashlight. Nights are long here. {place}"] =
        "Necesito pilas para la linterna. Las noches son largas aqu\195\173. {place}",
    ["Two batteries. That's all I'm asking. {place}"] =
        "Dos pilas. Es todo lo que pido. {place}",
    ["The kids haven't eaten since yesterday. Anything in a can. {place}"] =
        "Los ni\195\177os no comen desde ayer. Cualquier cosa en lata. {place}",
    ["We're down to crackers. A can of anything would help. {place}"] =
        "Ya solo nos quedan galletas saladas. Una lata de lo que sea ayudar\195\173a. {place}",
    ["If you have canned food to spare, we're at {place}. I can't go out, my knee's gone"] =
        "Si te sobra comida enlatada, estamos en {place}. No puedo salir, se me fue la rodilla",
    ["My mother wouldn't leave {place}. Can you go see if she's all right? I can't get there"] =
        "Mi mam\195\161 no quiso irse de {place}. \194\191Puedes ir a ver si est\195\161 bien? Yo no puedo llegar",
    ["My brother was holed up at {place}. He stopped answering Tuesday. Please just look"] =
        "Mi hermano estaba encerrado en {place}. Dej\195\179 de contestar el martes. Por favor, solo ve a ver",
    ["We left my dad's dog at {place}. I know. Can you go see?"] =
        "Dejamos al perro de mi pap\195\161 en {place}. Ya s\195\169. \194\191Puedes ir a ver?",
    ["Our friends were waiting for us at {place}. We never made it. Is anybody there?"] =
        "Nuestros amigos nos esperaban en {place}. Nunca llegamos. \194\191Hay alguien ah\195\173?",
    ["You came. Thank you. I mean it"] =
        "Viniste. Gracias. De verdad",
    ["Got it. God bless you, whoever you are"] =
        "Lo tengo. Dios te bendiga, quienquiera que seas",
    ["He's already looking better. Thank you"] =
        "Ya se ve mejor. Gracias",
    ["We won't forget this"] =
        "No vamos a olvidar esto",
    ["Thank you for going. Whatever you saw, don't tell me. Not yet"] =
        "Gracias por ir. Lo que hayas visto, no me lo digas. Todav\195\173a no",
    ["Thank you. I needed somebody to look"] =
        "Gracias. Necesitaba que alguien fuera a ver",
    ["So nobody's there. Maybe they made it out. That's what I'm going to believe"] =
        "Entonces no hay nadie. A lo mejor lograron salir. Eso es lo que voy a creer",
    ["Thank you. At least I know now"] =
        "Gracias. Por lo menos ahora s\195\169",
    ["Like I said, it's worth it. We left a bag for you at {place}"] =
        "Como te dije, vale la pena. Te dejamos una bolsa en {place}",
    ["There's a bag we hid at {place} before all this. It's yours now"] =
        "Hay una bolsa que escondimos en {place} antes de todo esto. Ahora es tuya",
    ["Go to {place}. What's there is yours. We can't carry it anyway"] =
        "Ve a {place}. Lo que hay ah\195\173 es tuyo. Igual no lo podemos cargar",
    ["Never mind. It's too late"] =
        "No importa. Ya es tarde",
    ["Don't come. We're leaving"] =
        "No vengas. Nos vamos",
    ["Forget it. We managed"] =
        "Olv\195\173dalo. Nos las arreglamos",
    ["You didn't come. It's all right. Nobody comes anymore"] =
        "No viniste. Est\195\161 bien. Ya nadie viene",

    -- The dispatcher (Core/Dispatch) ------------------------------------------------------------------------
    ["This is Rosewood dispatch. 911 is jammed, so I'm texting every number on the tower list. Stay inside tonight. Dee"] =
        "Aqu\195\173 despacho de Rosewood. El 911 est\195\161 saturado, as\195\173 que les escribo a todos los n\195\186meros de la lista de la antena. Qu\195\169dense adentro esta noche. Dee",
    ["Be advised: 31W and the bridges are closed. Do not try the checkpoints. They are turning everyone back"] =
        "Atenci\195\179n: la 31W y los puentes est\195\161n cerrados. No intenten pasar los retenes. Est\195\161n haciendo regresar a todos",
    ["I have calls nobody can answer. If you're able, I'll pass some to you. Go if you can. Don't if you can't"] =
        "Tengo llamadas que nadie puede atender. Si puedes, te paso algunas. Ve si puedes. Si no puedes, no vayas",
    ["Welfare check at {place}. Elderly caller, no answer since this morning. Can you go by?"] =
        "Revisi\195\179n de bienestar en {place}. Persona mayor, no contesta desde esta ma\195\177ana. \194\191Puedes pasar?",
    ["The radio room runs on batteries now. If you find some, bring them to {place}. Ask for Dee"] =
        "La sala de radio funciona con pilas ahora. Si encuentras, tr\195\161elas a {place}. Pregunta por Dee",
    ["Fort Knox stopped answering the radio at 2:10 this morning. I'm still here. 10-4"] =
        "Fort Knox dej\195\179 de contestar el radio a las 2:10 de la madrugada. Yo sigo aqu\195\173. 10-4",
    ["Caller at {place} says her husband needs antibiotics. I've got nobody else to send"] =
        "Una se\195\177ora en {place} dice que su esposo necesita antibi\195\179ticos. No tengo a nadie m\195\161s a quien mandar",
    ["Be advised: people on the roads in groups, armed. Don't stop for anyone flagging you down"] =
        "Atenci\195\179n: hay gente armada en grupos en los caminos. No te detengas aunque te hagan se\195\177as",
    ["When the power goes, I'll keep the radio on as long as the generator runs. Charge everything tonight"] =
        "Cuando se vaya la luz, voy a dejar el radio prendido mientras aguante el generador. Carga todo esta noche",
    ["Generator's fine. Food isn't. Canned food to {place} and I can keep this going. Two days, then I'm out"] =
        "El generador est\195\161 bien. La comida no. Comida enlatada a {place} y puedo seguir con esto. Dos d\195\173as, y despu\195\169s ya no",
    ["You came. I'm 10-8 a while longer because of you. There's a bag from the evidence room at {place}. Take it"] =
        "Viniste. Sigo 10-8 un rato m\195\161s gracias a ti. Hay una bolsa del cuarto de evidencias en {place}. Ll\195\169vatela",
    ["Nobody came. That's all right. I'm going to rest my eyes a while. Rosewood dispatch is 10-7"] =
        "No vino nadie. Est\195\161 bien. Voy a descansar los ojos un rato. Despacho de Rosewood queda 10-7",
    ["Kids' voices on the radio from {place}. Then nothing. Please go look"] =
        "Voces de ni\195\177os en el radio desde {place}. Despu\195\169s nada. Por favor, ve a ver",
    ["Generator's on its last can. Whoever's still out there, look after each other. Rosewood dispatch is 10-7. Dee"] =
        "Al generador le queda la \195\186ltima lata. Quien siga all\195\161 afuera, cu\195\173dense entre ustedes. Despacho de Rosewood queda 10-7. Dee",
    ["[Copy that|10-4|Received]. Thank you. Dee"] =
        "[Copiado|10-4|Recibido]. Gracias. Dee",

    -- Raid warnings (Core/Raids) -----------------------------------------------------------------------------
    ["[Saw|Just saw] {n} people with rifles on the road {dir} of you. Coming your way. Get inside"] =
        "[Vi|Acabo de ver] a {n} personas con rifles en el camino al {dir} de ti. Vienen para ac\195\161. M\195\169tete adentro",
    ["Truck full of armed men just went by, headed your way from the {dir}. Lock up"] =
        "Acaba de pasar una camioneta llena de hombres armados, va hacia ti desde el {dir}. Cierra con llave",
    ["People with guns cutting through the yards {dir} of you. Not the army"] =
        "Gente armada cruzando los patios al {dir} de ti. No es el ej\195\169rcito",
    ["Don't open your door tonight. There's a group {dir} of you going house to house"] =
        "No abras la puerta esta noche. Hay un grupo al {dir} de ti yendo de casa en casa",
    ["Whoever you are, there's a group coming from the {dir}. They took the Hendersons' truck"] =
        "Quienquiera que seas, viene un grupo desde el {dir}. Se llevaron la camioneta de los Henderson",
    ["north"] =
        "norte",
    ["northeast"] =
        "noreste",
    ["east"] =
        "este",
    ["southeast"] =
        "sureste",
    ["south"] =
        "sur",
    ["southwest"] =
        "suroeste",
    ["west"] =
        "oeste",
    ["northwest"] =
        "noroeste",
    ["two"] =
        "dos",
    ["three"] =
        "tres",
    ["four"] =
        "cuatro",
    ["five"] =
        "cinco",
    ["six"] =
        "seis",
    ["a couple of"] =
        "un par de",

    -- News headlines (Core/News) -----------------------------------------------------------------------------
    ["Heat advisory for Knox County through the holiday weekend"] =
        "Alerta de calor en el condado de Knox durante el fin de semana festivo",
    ["Louisville man hospitalized after a biting incident, police say"] =
        "Hombre de Louisville hospitalizado tras una mordida, seg\195\186n la polic\195\173a",
    ["Flu cases up sharply in Louisville, health officials say"] =
        "Fuerte aumento de casos de gripe en Louisville, dicen las autoridades de salud",
    ["Fourth of July fireworks at the river will go on as planned"] =
        "Los fuegos artificiales del 4 de julio en el r\195\173o siguen en pie",
    ["Louisville hospitals ask visitors to stay home"] =
        "Los hospitales de Louisville piden a las visitas que se queden en casa",
    ["Police report attacks in three Louisville neighborhoods"] =
        "La polic\195\173a reporta ataques en tres barrios de Louisville",
    ["Churches and schools open as shelters across the county"] =
        "Iglesias y escuelas abren como refugios en todo el condado",
    ["Long lines at pharmacies and gas stations as residents stock up"] =
        "Largas filas en farmacias y gasolineras mientras la gente se abastece",
    ["Roads out of Knox County closed at 6 a.m., checkpoints on 31W"] =
        "Cerradas a las 6 a.m. las salidas del condado de Knox, retenes en la 31W",
    ["Army: the fence is for public safety, residents should stay home"] =
        "El ej\195\169rcito: la cerca es por seguridad p\195\186blica, la gente debe quedarse en casa",
    ["Landlines down across the county, cell service holding"] =
        "Sin tel\195\169fonos fijos en todo el condado, la se\195\177al celular resiste",
    ["Curfew from dusk in Muldraugh, West Point and Riverside"] =
        "Toque de queda desde el anochecer en Muldraugh, West Point y Riverside",
    ["Officials: stay indoors, keep your phone charged, wait for instructions"] =
        "Autoridades: qu\195\169dese adentro, mantenga el tel\195\169fono cargado, espere instrucciones",
    ["Fort Knox spokesman says the situation at the fence is contained"] =
        "Vocero de Fort Knox dice que la situaci\195\179n en la cerca est\195\161 controlada",
    ["Emergency broadcasts to air on the hour on AM and FM"] =
        "Transmisiones de emergencia cada hora en AM y FM",
    ["Rosewood hospital stops taking patients"] =
        "El hospital de Rosewood deja de recibir pacientes",
    ["Water plant staff asked to report for work, escorts promised"] =
        "Piden al personal de la planta de agua presentarse a trabajar, prometen escolta",
    ["Residents report armed groups on rural roads"] =
        "Vecinos reportan grupos armados en caminos rurales",
    ["No word from Fort Knox since Tuesday night"] =
        "Sin noticias de Fort Knox desde el martes en la noche",
    ["Power company: outages likely within days, crews cannot reach substations"] =
        "Compa\195\177\195\173a el\195\169ctrica: apagones probables en d\195\173as, las cuadrillas no llegan a las subestaciones",
    ["This station will stay on the air as long as we can"] =
        "Esta estaci\195\179n seguir\195\161 al aire mientras podamos",
    ["WKNX is moving to generator power. Bulletins every two hours"] =
        "WKNX pasa a funcionar con generador. Boletines cada dos horas",
    ["Last bulletin. If you can hear this, help each other"] =
        "\195\154ltimo bolet\195\173n. Si pueden o\195\173r esto, ay\195\186dense unos a otros",

    -- The scanner (Core/Scanner) -------------------------------------------------------------------------------
    ["Static."] =
        "Est\195\161tica.",
    ["Two voices, too faint to make out."] =
        "Dos voces, demasiado d\195\169biles para entender.",
    ["A dial tone, then nothing."] =
        "Un tono de marcado, y despu\195\169s nada.",
    ["Somebody counting slowly, then static."] =
        "Alguien contando despacio, y despu\195\169s est\195\161tica.",
    ["A woman's voice, far away. The words break up."] =
        "Una voz de mujer, muy lejos. Las palabras se cortan.",

    -- Past the cordon (Core/Cordon) --------------------------------------------------------------------------
    ["This line is restricted. State your name and unit. / ... / You're calling from inside the zone? Stay where you are. Do not approach the fence. This call is being recorded."] =
        "Esta l\195\173nea es restringida. Diga su nombre y su unidad. / ... / \194\191Llama desde dentro de la zona? Qu\195\169dese donde est\195\161. No se acerque a la cerca. Esta llamada se est\195\161 grabando.",
    ["Restricted line. / Inside the zone? Listen. Nobody is coming in yet. Stay off the roads, keep your head down. / I'm sorry. I have to clear this line."] =
        "L\195\173nea restringida. / \194\191Dentro de la zona? Escuche. Todav\195\173a no va a entrar nadie. No salga a los caminos, no se deje ver. / Lo siento. Tengo que liberar esta l\195\173nea.",
    ["... / Whoever this is, they told us to stop answering. / I'm not supposed to say that. Good luck."] =
        "... / Quien sea, nos dijeron que dej\195\161ramos de contestar. / No deber\195\173a decir eso. Buena suerte.",
    ["You have reached the federal health information line. / If you are inside a quarantine zone, remain indoors and wait for instructions. / Do not attempt to leave. Do not approach anyone who is sick."] =
        "Se comunic\195\179 a la l\195\173nea federal de informaci\195\179n de salud. / Si est\195\161 dentro de una zona de cuarentena, permanezca adentro y espere instrucciones. / No intente salir. No se acerque a nadie que est\195\169 enfermo.",
    ["You have reached the federal health information line. / All quarantine zones remain closed until further notice. / This message will not be updated."] =
        "Se comunic\195\179 a la l\195\173nea federal de informaci\195\179n de salud. / Todas las zonas de cuarentena siguen cerradas hasta nuevo aviso. / Este mensaje no se va a actualizar.",
    ["Hello? / Is that you? It's so faint. Are you okay? Is Mom with you? / I'm trying every day, they won't let anybody near the fence. Please call again."] =
        "\194\191Bueno? / \194\191Eres t\195\186? Se oye muy bajito. \194\191Est\195\161s bien? \194\191Mam\195\161 est\195\161 contigo? / Lo intento todos los d\195\173as, no dejan que nadie se acerque a la cerca. Por favor, vuelve a llamar.",
    ["Hi, you've reached Carol. / If this is about my family in Kentucky, please, please leave a message. I check it every hour."] =
        "Hola, hablas con Carol. / Si es sobre mi familia en Kentucky, por favor, por favor deja un mensaje. Lo reviso cada hora.",
    ["Hi, you've reached Carol. Leave a message. / ... / I still check it."] =
        "Hola, hablas con Carol. Deja un mensaje. / ... / Todav\195\173a lo reviso.",
    ["Your satellite call cannot be completed as dialed. / Please check the number and try again."] =
        "Su llamada satelital no se puede completar como fue marcada. / Verifique el n\195\186mero e intente de nuevo.",
    ["Hotline (800) 555-0110. Carol (614) 555-0187. Newsroom (513) 555-0164, ask for Dana. Walt (812) 555-0129. Don't call the 703 number unless it's bad"] =
        "L\195\173nea de ayuda (800) 555-0110. Carol (614) 555-0187. Redacci\195\179n (513) 555-0164, pregunta por Dana. Walt (812) 555-0129. No llames al n\195\186mero 703 a menos que sea grave",
    ["Restricted line"] =
        "L\195\173nea restringida",
    ["Federal health line"] =
        "L\195\173nea federal de salud",
    ["Carol"] =
        "Carol",
    ["Satellite network"] =
        "Red satelital",

    -- Voice memos on found phones (Core/Memos) ----------------------------------------------------------------
    ["Note to self. Pick up the prescription Thursday. Ask about the cheaper one."] =
        "Nota para m\195\173. Recoger la receta el jueves. Preguntar por la m\195\161s barata.",
    ["If whoever finds this can get to my sister, tell her I tried. That's all."] =
        "Si quien encuentre esto puede llegar con mi hermana, d\195\173gale que lo intent\195\169. Eso es todo.",
    ["Day three. Water's low. Going to try the store at first light."] =
        "D\195\173a tres. Queda poca agua. Voy a intentar ir a la tienda con la primera luz.",
    ["Grocery list. Milk, batteries, the good bread. Don't forget the dog food."] =
        "Lista del s\195\186per. Leche, pilas, el pan bueno. No olvidar la comida del perro.",
    ["Testing, testing. Okay, it works. Happy birthday, baby. I'll play it for you tonight."] =
        "Probando, probando. Bueno, s\195\173 funciona. Feliz cumplea\195\177os, mi amor. Te lo pongo esta noche.",
    ["It's quiet tonight. First time in a while. I'm going to try to sleep."] =
        "Est\195\161 tranquilo esta noche. La primera vez en un buen rato. Voy a intentar dormir.",
    ["The shed code is the same as the bank card. Don't tell your brother."] =
        "La clave del cobertizo es la misma que la de la tarjeta del banco. No le digas a tu hermano.",
    ["They said on the radio to stay put. So we're staying put."] =
        "En el radio dijeron que no nos movi\195\169ramos. As\195\173 que no nos movemos.",
    ["Mom, if you hear this, I'm at the school. They have cots and water. Come find me."] =
        "Mam\195\161, si oyes esto, estoy en la escuela. Tienen catres y agua. Ven a buscarme.",
    ["I don't know who I'm recording this for. Just wanted to hear a voice."] =
        "No s\195\169 para qui\195\169n estoy grabando esto. Solo quer\195\173a o\195\173r una voz.",

    -- Knox Sentry motion alarm (Core/Sentry) ---------------------------------------------------------------
    ["KNOX SENTRY {name}: ARMED. THIS NUMBER TEXTS YOU WHEN SOMETHING MOVES. TEXT STATUS, OFF OR ON"] =
        "KNOX SENTRY {name}: ARMADA. ESTE N\195\154MERO TE ESCRIBE CUANDO ALGO SE MUEVE. ESCRIBE ESTADO, APAGAR O ARMAR",
    ["KNOX SENTRY {name}: MOTION {time}. SLOW MOVEMENT, {n}"] =
        "KNOX SENTRY {name}: MOVIMIENTO {time}. MOVIMIENTO LENTO, {n}",
    ["KNOX SENTRY {name}: MOTION {time}. [SLOW|SHUFFLING], COUNT {n}"] =
        "KNOX SENTRY {name}: MOVIMIENTO {time}. [LENTO|ARRASTRANDO LOS PIES], CUENTA {n}",
    ["KNOX SENTRY {name}: MOTION {time}. FAST MOVEMENT. [SOMEONE IS THERE|CHECK YOUR PROPERTY]"] =
        "KNOX SENTRY {name}: MOVIMIENTO {time}. MOVIMIENTO R\195\129PIDO. [HAY ALGUIEN AH\195\141|REVISA TU PROPIEDAD]",
    ["KNOX SENTRY {name}: MOTION {time}. FAST, UPRIGHT. [SOMEONE IS THERE|CHECK YOUR PROPERTY]"] =
        "KNOX SENTRY {name}: MOVIMIENTO {time}. R\195\129PIDO, DE PIE. [HAY ALGUIEN AH\195\141|REVISA TU PROPIEDAD]",
    ["KNOX SENTRY {name}: LOW BATTERY. REPLACE WITHIN 48 HOURS"] =
        "KNOX SENTRY {name}: PILA BAJA. C\195\129MBIALA EN MENOS DE 48 HORAS",
    ["KNOX SENTRY {name}: {state}. BATTERY {days} DAYS"] =
        "KNOX SENTRY {name}: {state}. PILA PARA {days} D\195\141AS",
    ["ARMED"] =
        "ARMADA",
    ["OFF"] =
        "APAGADA",
    ["KNOX SENTRY {name}: TEXT STATUS, OFF OR ON"] =
        "KNOX SENTRY {name}: ESCRIBE ESTADO, APAGAR O ARMAR",

    -- The week before the outbreak (Week One): family texts, calls and answers ---------------------------------
    ["It's supposed to hit 100 again. [Drink water|Keep the fan on], {first}"] =
        "Dicen que va a llegar a 38 grados otra vez. [Toma agua|Deja el ventilador prendido], {first}",
    ["Are you coming for the Fourth? [Your dad's doing burgers|We're going to the fireworks at the river]"] =
        "\194\191Vienes para el 4 de julio? [Tu pap\195\161 va a hacer hamburguesas|Vamos a ir a los fuegos artificiales en el r\195\173o]",
    ["Did you see the news? Some flu going around Louisville. [Wash your hands|Take your vitamins]"] =
        "\194\191Viste las noticias? Anda una gripe en Louisville. [L\195\161vate las manos|T\195\179mate tus vitaminas]",
    ["Your aunt says the hospitals in Louisville are full. [Probably nothing|You know how she worries]. You feeling all right?"] =
        "Tu t\195\173a dice que los hospitales de Louisville est\195\161n llenos. [Seguro no es nada|Ya sabes c\195\179mo se preocupa]. \194\191Te sientes bien?",
    ["Some man bit a cop in Louisville, it was on the news. [People are crazy|What is wrong with people]"] =
        "Un hombre mordi\195\179 a un polic\195\173a en Louisville, sali\195\179 en las noticias. [La gente est\195\161 loca|Qu\195\169 le pasa a la gente]",
    ["Call your grandmother this week. [She asked about you|She'd like that]"] =
        "Llama a tu abuela esta semana. [Pregunt\195\179 por ti|Le dar\195\173a gusto]",
    ["They closed the roads out of the county this morning. [Army trucks on 31W|Nobody's saying why]"] =
        "Cerraron los caminos para salir del condado esta ma\195\177ana. [Camiones del ej\195\169rcito en la 31W|Nadie dice por qu\195\169]",
    ["The line at the pharmacy is out the door. [Get what you need now|I picked up your prescription]"] =
        "La fila en la farmacia llega hasta la calle. [Consigue lo que necesites ya|Recog\195\173 tu receta]",
    ["The house phone is dead. [Text me on this|This thing still works]. Are you home?"] =
        "El tel\195\169fono de la casa no sirve. [Escr\195\173beme a este|Esto todav\195\173a funciona]. \194\191Est\195\161s en casa?",
    ["There's a curfew tonight. [Be home before dark|Don't go out after dark], please"] =
        "Hay toque de queda esta noche. [Llega a casa antes de que oscurezca|No salgas despu\195\169s del anochecer], por favor",
    ["They're putting up a fence on the highway. A fence, {first}. [What is going on|Nobody tells us anything]"] =
        "Est\195\161n poniendo una cerca en la carretera. Una cerca, {first}. [Qu\195\169 est\195\161 pasando|Nadie nos dice nada]",
    ["Fill your tub and some jugs with water. [Just in case|Your dad says just in case]"] =
        "Llena la tina y unos garrafones de agua. [Por si acaso|Tu pap\195\161 dice que por si acaso]",
    ["{label}: Hey, {you}! I'm at the store, can I call you back? / Love you. Bye."] =
        "{label}: \194\161Hola, {you}! Estoy en la tienda, \194\191te llamo luego? / Te quiero. Adi\195\179s.",
    ["{label}: Hi, sweetheart. Hot enough for you? / Are you eating okay? / Okay. Call your grandmother."] =
        "{label}: Hola, cari\195\177o. \194\191Mucho calor? / \194\191Est\195\161s comiendo bien? / Bueno. Llama a tu abuela.",
    ["{label}: Did you see the news about Louisville? / Your aunt is worried sick. / I'm sure it's nothing."] =
        "{label}: \194\191Viste las noticias de Louisville? / Tu t\195\173a est\195\161 muerta de la preocupaci\195\179n. / Seguro no es nada.",
    ["{label}: They closed the roads. Did you hear? / Nobody's telling us anything. / Stay close to home, okay?"] =
        "{label}: Cerraron los caminos. \194\191Supiste? / Nadie nos dice nada. / Qu\195\169date cerca de casa, \194\191s\195\173?",
    ["{label}: I can't talk long, the line at the pharmacy is crazy. / Do you need anything? / I'll call you tonight."] =
        "{label}: No puedo hablar mucho, la fila en la farmacia est\195\161 terrible. / \194\191Necesitas algo? / Te llamo en la noche.",
    ["I'm fine, just hot. Call your grandmother"] =
        "Estoy bien, nom\195\161s con calor. Llama a tu abuela",
    ["We're okay here. [The news has everybody nervous|Your dad's glued to the TV]"] =
        "Aqu\195\173 estamos bien. [Las noticias tienen a todos nerviosos|Tu pap\195\161 no se despega de la tele]",
    ["Stay close to home this week, okay?"] =
        "Qu\195\169date cerca de casa esta semana, \194\191s\195\173?",
    ["Don't worry about us. [We have plenty of food|We stocked up]"] =
        "No te preocupes por nosotros. [Tenemos mucha comida|Ya nos surtimos]",
    ["Love you. Be careful out there"] =
        "Te quiero. Cu\195\173date all\195\161 afuera",
    ["Nine-one-one, what is the address of your emergency? / Hello? Is anyone there? / (the dispatcher hangs up)"] =
        "Nueve-uno-uno, \194\191cu\195\161l es la direcci\195\179n de su emergencia? / \194\191Bueno? \194\191Hay alguien ah\195\173? / (la operadora cuelga)",

    -- More jobs by text (Core/Jobs) ---------------------------------------------------------------------
    ["My wife hasn't slept in four days. Every noise wakes her. Sleeping pills, if you find them. {place}"] =
        "Mi esposa no ha dormido en cuatro d\195\173as. Cualquier ruido la despierta. Pastillas para dormir, si encuentras. {place}",
    ["Sleeping pills to {place}. I'll trade whatever I have"] =
        "Pastillas para dormir a {place}. Te cambio lo que tenga",
    ["The baby sleeps. I don't. Anything to help me sleep, {place}"] =
        "El beb\195\169 duerme. Yo no. Algo que me ayude a dormir, {place}",
    ["We've been sitting in the dark since the power went. Candles or matches to {place}?"] =
        "Estamos a oscuras desde que se fue la luz. \194\191Velas o cerillos a {place}?",
    ["Out of matches. Can't even light the stove. {place}, please"] =
        "Se acabaron los cerillos. Ni la estufa podemos prender. {place}, por favor",
    ["A lighter, a box of matches, anything. {place}. The nights are the worst part"] =
        "Un encendedor, una caja de cerillos, lo que sea. {place}. Las noches son lo peor",
    ["I know it's dumb. A pack of cigarettes would keep me sane. {place}"] =
        "Ya s\195\169 que es una tonter\195\173a. Una cajetilla de cigarros me mantendr\195\173a cuerdo. {place}",
    ["Grandpa's out of smokes and he's mean as a snake without them. {place}. Please"] =
        "Al abuelo se le acabaron los cigarros y sin ellos anda de un humor de perros. {place}. Por favor",
    ["Cigarettes. I'll pay in canned peaches. {place}"] =
        "Cigarros. Te pago con duraznos en lata. {place}",
    ["Need something to clean a wound with. Disinfectant, wipes, anything. {place}"] =
        "Necesito algo para limpiar una herida. Desinfectante, toallitas, lo que sea. {place}",
    ["My daughter got cut on the fence. Not by one of them, the fence. I need to clean it. {place}"] =
        "Mi hija se cort\195\179 con la cerca. No fue uno de ellos, fue la cerca. Necesito limpiarla. {place}",
    ["Disinfectant or alcohol wipes to {place}. I'm more scared of infection than anything now"] =
        "Desinfectante o toallitas con alcohol a {place}. Ahora le tengo m\195\161s miedo a una infecci\195\179n que a nada",
    ["We're boarding up the back windows and ran out of nails. {place}"] =
        "Estamos tapando las ventanas de atr\195\161s y se nos acabaron los clavos. {place}",
    ["Duct tape or nails, whatever you have. The back door won't hold another night. {place}"] =
        "Cinta o clavos, lo que tengas. La puerta de atr\195\161s no aguanta otra noche. {place}",
    ["Need nails. A box. {place}. We have the boards, just not the nails"] =
        "Necesito clavos. Una caja. {place}. Tablas tenemos, clavos no",
    ["My son fell off the shed roof. His arm's wrong. If you have a splint, {place}"] =
        "Mi hijo se cay\195\179 del techo del cobertizo. Tiene el brazo chueco. Si tienes una f\195\169rula, {place}",
    ["Twisted my ankle bad running from them. A splint would help. {place}"] =
        "Me torc\195\173 feo el tobillo huyendo de ellos. Una f\195\169rula me ayudar\195\173a. {place}",
    ["Broke my wrist. Need a splint before it sets crooked. {place}"] =
        "Me romp\195\173 la mu\195\177eca. Necesito una f\195\169rula antes de que suelde chueca. {place}",
    ["My sister's at {place} with her two girls. The phone just rings. Can you look?"] =
        "Mi hermana est\195\161 en {place} con sus dos ni\195\177as. El tel\195\169fono nom\195\161s suena. \194\191Puedes ir a ver?",
    ["My grandmother lives alone at {place}. She doesn't have a phone. Please check on her"] =
        "Mi abuela vive sola en {place}. No tiene tel\195\169fono. Por favor ve a ver c\195\179mo est\195\161",
    ["There was a light on at {place} last night. Could be our neighbors. Could you see who it is?"] =
        "Anoche hab\195\173a una luz prendida en {place}. Pueden ser nuestros vecinos. \194\191Puedes ver qui\195\169n es?",
    ["My husband went to {place} for supplies yesterday. He hasn't come back"] =
        "Mi esposo fue a {place} por provisiones ayer. No ha regresado",
    ["I didn't think anyone would come"] =
        "No cre\195\173 que nadie fuera a venir",
    ["You're a good person. Stay that way"] =
        "Eres buena persona. No cambies",
    ["Thank you. I'll stop waiting by the phone now"] =
        "Gracias. Ya dejar\195\169 de esperar junto al tel\195\169fono",
    ["I owe you. I won't forget it"] =
        "Te debo una. No lo voy a olvidar",
    ["We buried a bag behind {place} before we left. Take it"] =
        "Enterramos una bolsa detr\195\161s de {place} antes de irnos. Ll\195\169vatela",
    ["It's handled. Don't come"] =
        "Ya est\195\161 resuelto. No vengas",
    ["We had to move. Don't go there"] =
        "Tuvimos que irnos. No vayas para all\195\161",

    -- More bandit clan chatter (Core/ClanChatter) ----------------------------------------------------------
    ["Count the cans before anybody eats. We're short again"] =
        "Cuenten las latas antes de que alguien coma. Otra vez nos falta",
    ["{mate} found a pharmacy nobody's hit. Keep it quiet"] =
        "{mate} encontr\195\179 una farmacia que nadie ha saqueado. No digan nada",
    ["The sheriff's car on 31W has a shotgun rack. Empty it"] =
        "La patrulla del sheriff en la 31W tiene un portaescopetas. Vac\195\173enlo",
    ["Rain tonight. Good. Nobody hears us coming"] =
        "Llueve esta noche. Mejor. Nadie nos oye llegar",
    ["Somebody's been in the [barn|garage|cellar] since we left. Check the locks"] =
        "Alguien entr\195\179 al [granero|garaje|s\195\179tano] desde que nos fuimos. Revisen los candados",
    ["We take the farm on [Sunday|Monday|the weekend]. The family's got a dog. Bring meat"] =
        "Tomamos la granja el [domingo|lunes|fin de semana]. La familia tiene perro. Traigan carne",
    ["No fires at camp. Smoke carries"] =
        "Nada de fogatas en el campamento. El humo se ve de lejos",
    ["{mate2} let one get in through the fence. Again"] =
        "{mate2} dej\195\179 que uno se metiera por la cerca. Otra vez",
    ["The boss wants a head count by morning"] =
        "El jefe quiere saber cu\195\161ntos somos para ma\195\177ana temprano",
    ["There's a woman at the [library|post office|motel] trading eggs. Take the chickens"] =
        "Hay una mujer en [la biblioteca|el correo|el motel] cambiando huevos. Ll\195\169vense las gallinas",
    ["Found a pickup with half a tank. {mate}, you drive"] =
        "Encontr\195\169 una camioneta con medio tanque. {mate}, t\195\186 manejas",
    ["Anyone sees the army, you don't run. You hide"] =
        "Si alguien ve al ej\195\169rcito, no corre. Se esconde",
    ["Siphon every car on the street. Every one"] =
        "Saquen la gasolina de todos los carros de la calle. De todos",
    ["Whoever took the good knife, put it back"] =
        "El que se llev\195\179 el cuchillo bueno, que lo regrese",
    ["The cops' radios still work. Bring me one"] =
        "Los radios de la polic\195\173a todav\195\173a sirven. Tr\195\161iganme uno",
    ["Water's low. Two buckets each from the creek before dark"] =
        "Queda poca agua. Dos cubetas cada uno del arroyo antes de que oscurezca",
    ["That house paid once. It'll pay again"] =
        "Esa casa ya pag\195\179 una vez. Va a pagar otra",
    ["Stay in pairs. Anybody alone is anybody's"] =
        "Anden en pareja. El que anda solo es de cualquiera",
    ["We're not monsters. We just eat first"] =
        "No somos monstruos. Nada m\195\161s comemos primero",
    ["Mark the doors we've done with a red X"] =
        "Marquen con una X roja las puertas que ya hicimos",
    ["Pack up {owner}'s stuff"] =
        "Empaquen las cosas de {owner}",
    ["Saw {owner}'s jacket on the road. Nobody go out there"] =
        "Vi la chamarra de {owner} en el camino. Nadie salga para all\195\161",
    ["{owner}, if you're hurt, flash a light from the water tower"] =
        "{owner}, si est\195\161s herido, haz se\195\177as con una luz desde la torre del agua",
    ["We're moving camp. If {owner} talked, they know where we were"] =
        "Movemos el campamento. Si {owner} habl\195\179, ya saben d\195\179nde est\195\161bamos",
    ["Last chance, {owner}. After tonight you're one of them to us"] =
        "\195\154ltima oportunidad, {owner}. Despu\195\169s de esta noche eres uno de ellos para nosotros",
    ["Whoever's got this phone: we'll find you"] =
        "El que tenga este tel\195\169fono: te vamos a encontrar",
    ["did u eat my beans"] =
        "te comiste mis frijoles?",
    ["boss is in a mood. stay out of the trailer"] =
        "el jefe anda de malas. no te acerques al tr\195\161iler",
    ["found smokes. half for you"] =
        "encontr\195\169 cigarros. la mitad pa ti",
    ["my feet are killing me"] =
        "me est\195\161n matando los pies",
    ["whose turn on the generator"] =
        "a qui\195\169n le toca el generador",
    ["cant sleep. too quiet"] =
        "no puedo dormir. hay demasiado silencio",
    ["i covered for u"] =
        "te cubr\195\173",
    ["they took ur bunk"] =
        "ya agarraron tu catre",
    ["pick up please"] =
        "contesta porfa",
    ["i kept ur knife"] =
        "me qued\195\169 con tu cuchillo",
    ["its not the same here"] =
        "aqu\195\173 ya no es lo mismo",

    -- More past the cordon (Core/Cordon) and more of Week One's week before --------------------------------
    ["Newsroom"] =
        "Redacci\195\179n",
    ["Walt"] =
        "Walt",
    ["Newsroom. / You're inside? Inside Knox County? Hold on. Can I record this? / What can you see from where you are? ... Hello? We lost you. Call back. Ask for Dana."] =
        "Redacci\195\179n. / \194\191Est\195\161s adentro? \194\191Dentro del condado de Knox? Espera. \194\191Puedo grabar esto? / \194\191Qu\195\169 alcanzas a ver desde donde est\195\161s? ... \194\191Bueno? Te perdimos. Vuelve a llamar. Pregunta por Dana.",
    ["Newsroom, this is Dana. / If you're the one calling from inside: they pulled our story. Nobody here is allowed to run it. / I kept your number. I'm not giving up."] =
        "Redacci\195\179n, habla Dana. / Si eres quien llama desde adentro: nos tumbaron la nota. Aqu\195\173 nadie tiene permiso de publicarla. / Guard\195\169 tu n\195\186mero. No me voy a rendir.",
    ["You've reached the newsroom. / Leave your name and a number where we can reach you."] =
        "Llamaste a la redacci\195\179n. / Deja tu nombre y un n\195\186mero donde podamos localizarte.",
    ["This is Walt. / I've been listening to you folks on the shortwave every night. You're not alone, whatever they say out here. / Save your battery for the bad nights."] =
        "Habla Walt. / Los he estado escuchando por onda corta todas las noches. No est\195\161n solos, digan lo que digan aqu\195\173 afuera. / Guarda la bater\195\173a para las noches malas.",
    ["Walt here. / The shortwave's gone quiet from your side. Two nights now. / If you hear this, key the radio once. Just once. I'll know."] =
        "Aqu\195\173 Walt. / La onda corta se qued\195\179 callada de su lado. Ya van dos noches. / Si oyes esto, aprieta el radio una vez. Nada m\195\161s una. Yo sabr\195\169.",
    ["The pool's closed. Something about the water. In this heat, {first}"] =
        "Cerraron la alberca. Algo del agua. Con este calor, {first}",
    ["Your cousin's flight got cancelled. Louisville isn't letting planes in. [Isn't that strange|Did you hear about that]?"] =
        "Le cancelaron el vuelo a tu primo. En Louisville no est\195\161n dejando aterrizar aviones. [\194\191No es raro?|\194\191Supiste?]",
    ["Church is collecting canned goods for the hospital in Louisville. Bring some Sunday"] =
        "En la iglesia est\195\161n juntando latas para el hospital de Louisville. Lleva unas el domingo",
    ["There was a fight at the Fourth of July thing. Man bit somebody. [Drunk probably|Can you believe it]"] =
        "Hubo un pleito en lo del 4 de julio. Un hombre mordi\195\179 a alguien. [Borracho, seguro|\194\191Puedes creerlo?]",
    ["Your dad's been listening to the scanner all night. Says the ambulances don't stop"] =
        "Tu pap\195\161 se pas\195\179 la noche oyendo el radio de la polic\195\173a. Dice que las ambulancias no paran",
    ["Stopped at the store. They're out of bottled water. In July. [Weird|Strange week]"] =
        "Pas\195\169 a la tienda. No hay agua embotellada. En julio. [Qu\195\169 raro|Qu\195\169 semana tan rara]",
    ["The army's at the bridge. They turned your aunt around. She's staying with us"] =
        "El ej\195\169rcito est\195\161 en el puente. A tu t\195\173a la regresaron. Se va a quedar con nosotros",
    ["School says don't bring the kids tomorrow. No reason given"] =
        "La escuela dice que no llevemos a los ni\195\177os ma\195\177ana. No dieron raz\195\179n",
    ["Mrs. Hale next door is sick. Real sick. Her husband won't let anybody in"] =
        "La se\195\177ora Hale de al lado est\195\161 enferma. Muy enferma. Su esposo no deja entrar a nadie",
    ["Helicopters all night. I counted six. Are you seeing this where you are?"] =
        "Helic\195\179pteros toda la noche. Cont\195\169 seis. \194\191All\195\161 tambi\195\169n los ves?",
    ["They're saying on the radio it's a quarantine. Just a precaution. [Stay home|Don't go anywhere]"] =
        "Dicen en el radio que es cuarentena. Nada m\195\161s por precauci\195\179n. [Qu\195\169date en casa|No vayas a ning\195\186n lado]",
    ["Your dad got the generator running. Just in case, he says. He keeps saying that"] =
        "Tu pap\195\161 ya ech\195\179 a andar el generador. Por si acaso, dice. Se la pasa diciendo eso",
    ["{label}: Hi, it's me. Nothing's wrong. / I just wanted to hear your voice. / Okay. Call me tomorrow."] =
        "{label}: Hola, soy yo. No pasa nada. / Nada m\195\161s quer\195\173a o\195\173r tu voz. / Bueno. Ll\195\161mame ma\195\177ana.",
    ["{label}: {you}! Did you see the helicopters? / Your father says it's the National Guard. / I don't like it. Stay home tonight."] =
        "{label}: \194\161{you}! \194\191Viste los helic\195\179pteros? / Tu pap\195\161 dice que es la Guardia Nacional. / No me gusta. Qu\195\169date en casa esta noche.",
    ["{label}: I'm in line at the bank. They're only giving out two hundred dollars. / Two hundred! / I'll call you back."] =
        "{label}: Estoy en la fila del banco. Nada m\195\161s est\195\161n dando doscientos d\195\179lares. / \194\161Doscientos! / Te llamo luego.",
    ["Your aunt says hi. She's worried about you"] =
        "Tu t\195\173a te manda saludos. Est\195\161 preocupada por ti",
    ["It's probably nothing. Probably"] =
        "Seguro no es nada. Seguro",
    ["Call your father, he won't say it but he worries"] =
        "Llama a tu pap\195\161, no lo dice pero se preocupa",
    -- Trap texts (after 0.3.0, Core/Traps) ---------------------------------------------------------------------
    ["This is the [Knox|Kentucky] relief convoy. Food, medicine, beds. Pickup at {place} [tonight|at first light]. Come alone and bring what you can carry, we can't feed people who show up with nothing."] =
        "Aqu\195\173 el convoy de ayuda de [Knox|Kentucky]. Comida, medicinas, camas. Recogemos gente en {place} [esta noche|al amanecer]. Ven solo y trae lo que puedas cargar, no podemos alimentar a quien llega sin nada.",
    ["Survivor camp taking people in. Our truck stops at {place} [tonight|tomorrow morning]. Tell no one, we don't have room for everyone."] =
        "Campamento de sobrevivientes recibiendo gente. Nuestro cami\195\179n para en {place} [esta noche|ma\195\177ana temprano]. No le digas a nadie, no hay lugar para todos.",
    ["National Guard volunteers. Evac point at {place}, [one trip only|last run]. Bring your guns and supplies, everything gets pooled at the camp."] =
        "Voluntarios de la Guardia Nacional. Punto de evacuaci\195\179n en {place}, [un solo viaje|\195\186ltimo viaje]. Trae tus armas y provisiones, en el campamento todo se reparte.",
    ["[We saw your light last night.|Got your number off a board in town.] We have a doctor and a generator. Meet at {place}. Come alone the first time, you understand why."] =
        "[Anoche vimos tu luz.|Sacamos tu n\195\186mero de un tablero en el pueblo.] Tenemos un doctor y un generador. Nos vemos en {place}. Ven solo la primera vez, ya sabes por qu\195\169.",
    ["Don't go to {place}. That convoy text is a setup. They took everything Mike had and left him there."] =
        "No vayas a {place}. Ese mensaje del convoy es una trampa. A Mike le quitaron todo y lo dejaron ah\195\173.",
    ["If you got a text about a rescue at {place}, it's a trap. Nobody is coming. Stay away."] =
        "Si te lleg\195\179 un mensaje de un rescate en {place}, es una trampa. Nadie va a venir. No te acerques.",
    ["Whoever is texting about {place}: my brother went. He never came back. Don't."] =
        "Quien sea que est\195\169 mandando mensajes sobre {place}: mi hermano fue. Nunca volvi\195\179. No vayas.",
    ["Thanks for coming."] = "Gracias por venir.",
    ["[Should've|Shouldn't have] come alone."] = "[Debiste|No debiste] venir solo.",
    ["You came. Good."] = "Viniste. Bien.",
    -- Clans track phones (after 0.3.0, server/ClanTrace) -------------------------------------------------------
    ["Found you."] = "Te encontramos.",
    ["Your phone talks too much."] = "Tu tel\195\169fono habla demasiado.",
    ["[Nice|Cute] little phone. We can hear it from here."] = "[Lindo|Bonito] tel\195\169fono. Lo o\195\173mos desde aqu\195\173.",
    ["Stay where you are. We're coming to you."] = "Qu\195\169date donde est\195\161s. Vamos por ti.",
    -- WKNX 1350's request line (after 0.3.0, server/Wknx) ------------------------------------------------------
    ["WKNX 1350, you're on the air. [Go ahead.|Who's this?|Talk to me.]"] =
        "WKNX 1350, est\195\161s al aire. [Adelante.|\194\191Qui\195\169n habla?|Te escucho.]",
    ["Today's news: {news}."] = "Las noticias de hoy: {news}.",
    ["We had a call from {name}: {text}"] = "Nos llam\195\179 {name}: {text}",
    ["Got a song request or a message for the county? Leave it after the beep and we'll put it on the air."] =
        "\194\191Tienes una canci\195\179n que pedir o un mensaje para el condado? D\195\169jalo despu\195\169s del tono y lo pasamos al aire.",
    -- The welcome guide (after 0.3.0, Core/Guide) --------------------------------------------------------------
    ["Welcome to Knox Mobile. Your phone works while the towers have power. Indoors costs a bar: go up a floor or step outside."] =
        "Bienvenido a Knox Mobile. Tu tel\195\169fono funciona mientras las torres tengan corriente. Adentro pierdes una rayita: sube un piso o sal afuera.",
    ["TIP: Keep it charged. A wall outlet with power, a car, a hand crank or a power bank all work. Right-click the phone for everything it can do."] =
        "CONSEJO: Mantenlo cargado. Sirve un enchufe con corriente, un carro, una manivela o una bater\195\173a port\195\161til. Clic derecho en el tel\195\169fono para ver todo lo que puede hacer.",
    ["TIP: Texts wait for a phone that's off or out of range. Group chats, Find my crew and SOS are in your apps."] =
        "CONSEJO: Los mensajes esperan si el tel\195\169fono est\195\161 apagado o sin se\195\177al. Los chats de grupo, Busca a mi gente y SOS est\195\161n en tus apps.",
    ["TIP: When a tower dies, a running generator at its cell site brings it back. Your phone's manual lists the sites."] =
        "CONSEJO: Cuando una torre muere, un generador encendido en su sitio celular la revive. El manual de tu tel\195\169fono tiene la lista de sitios.",
    ["TIP: A dropped phone can crack and a wet one can die. A case helps. Wet? Bag of rice, or open it up with a screwdriver."] =
        "CONSEJO: Un tel\195\169fono que se cae se puede estrellar y uno mojado se puede morir. Una funda ayuda. \194\191Mojado? Una bolsa de arroz, o \195\161brelo con un desarmador.",
    -- House phones that ring (after 0.3.0, client/Landlines) ---------------------------------------------------
    ["Hello?"] = "\194\191Bueno?",
    ["Static. Something like breathing."] = "Est\195\161tica. Algo como una respiraci\195\179n.",
    ["Is anyone there?"] = "\194\191Hay alguien ah\195\173?",
    ["A click. The line is dead."] = "Un clic. La l\195\173nea est\195\161 muerta.",
}
