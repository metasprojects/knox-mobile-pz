-- Spanish for the story (Core/Lang, 0.2.5): the templates (Story/Templates), the places and buildings texts name,
-- jobs, the family's names on your phone, and the lines the code writes itself (the journal, notes). Neutral Latin
-- American Spanish, "tú". The English line is the key, exactly as the code has it; [a|b] groups and {slots} stay
-- (tests/unit/test_lang.lua checks both). Place names keep their article: "a {place}" with "el motel" is tidied to
-- "al motel" (Lang.tidy).
local D = {
    -- Story/Templates: dead people's phones, before the news ---------------------------------------------------
    ["[Don't forget|Remember] Sunday dinner [hun|sweetie]. Bring {partner}"] =
        "[No olvides|Acu\195\169rdate de] la cena del domingo, [cari\195\177o|coraz\195\179n]. Trae a {partner}",
    ["Cookout Sunday for the 4th. Bring {partner}"] = "Parrillada el domingo por el 4 de julio. Trae a {partner}",
    ["[u coming out friday|you still on for friday]? [Twiggy's|Spiffo's] at 9"] =
        "[vas a salir el viernes|sigue en pie lo del viernes]? [Twiggy's|Spiffo's] a las 9",
    ["fireworks at the river on the 4th?"] = "fuegos artificiales en el r\195\173o el 4?",
    ["[running late|stuck in traffic] be there in 20"] = "[voy tarde|estoy en el tr\195\161fico] llego en 20",
    ["Can you cover [Thursday|Saturday] at {jobPlace}?"] = "\194\191Puedes cubrir el [jueves|s\195\161bado] en {jobPlace}?",
    ["[pick up milk|grab some bread] on the way home?"] = "[compras leche|traes pan] de camino a casa?",
    ["[did u call mom back|mom says call her]"] = "[ya le llamaste a mam\195\161|mam\195\161 dice q la llames]",
    ["[Truck's fixed.|Got the truck running.] [Come get your tools|Your tools are in the shed]"] =
        "[Ya arregl\195\169 la camioneta.|Ya arranca la camioneta.] [Ven por tus herramientas|Tus herramientas est\195\161n en el cobertizo]",
    ["[Your aunt called.|Grandma called.] [Call her back|She wants to hear from you]"] =
        "[Llam\195\179 tu t\195\173a.|Llam\195\179 la abuela.] [Ll\195\161mala|Quiere saber de ti]",
    ["[we still on for saturday?|you coming saturday?] [i got tickets|bring cash]"] =
        "[sigue en pie lo del s\195\161bado?|vienes el s\195\161bado?] [ya tengo boletos|trae efectivo]",
    ["[cant make it tonight|gonna skip tonight], [sorry|rain check]"] = "[no puedo ir hoy|hoy no voy], [perd\195\179n|otro d\195\173a]",
    ["[dinner at 7? i'll cook|want to get takeout? my treat]"] = "[cena a las 7? yo cocino|pedimos comida? yo invito]",
    ["Heads up: [staff|safety] meeting [Monday|Wednesday] at {jobPlace}"] =
        "Aviso: reuni\195\179n [de personal|de seguridad] el [lunes|mi\195\169rcoles] en {jobPlace}",
    ["Reminder: inventory [Monday|Wednesday]. Don't be late"] = "Recordatorio: inventario el [lunes|mi\195\169rcoles]. No llegues tarde",
    ["[happy birthday!!|happy bday!!] [call me later|love ya]"] = "[feliz cumplea\195\177os!!|feliz cumple!!] [ll\195\161mame al rato|te quiero]",
    ["[Mowed your yard.|Fixed the porch light.] You owe me [a beer|lunch]"] =
        "[Te cort\195\169 el pasto.|Arregl\195\169 la luz del porche.] Me debes [una cerveza|un almuerzo]",

    -- The news (July 4-5)
    ["did you see the news?? [people biting people|they keep saying its the flu]"] =
        "viste las noticias?? [gente mordiendo gente|siguen diciendo q es la gripe]",
    ["Are you watching WBLN? Call me"] = "\194\191Est\195\161s viendo WBLN? Ll\195\161mame",
    ["[probably nothing|its just the flu thing] dont worry"] = "[seguro no es nada|es lo de la gripe] no te preocupes",
    ["All staff report to {jobPlace} [early|at 6]. No exceptions."] =
        "Todo el personal pres\195\169ntese en {jobPlace} [temprano|a las 6]. Sin excepciones.",
    ["theres army trucks on [the highway|31W]"] = "hay camiones del ej\195\169rcito en [la carretera|la 31W]",
    ["[the pool's closed|they cancelled the game]. whats going on"] = "[cerraron la piscina|cancelaron el partido]. q est\195\161 pasando",
    ["[Fill up the car.|Get gas while you can.] [Lines are long already.|Prices are going up.]"] =
        "[Llena el tanque.|Carga gasolina mientras puedas.] [Ya hay filas largas.|Los precios est\195\161n subiendo.]",
    ["[my cousin says|heard from my cousin] the hospital in Louisville is [packed|turning people away]"] =
        "[mi primo dice|me dijo mi primo] q el hospital de Louisville est\195\161 [lleno|rechazando gente]",
    ["[Due to current events|Because of the situation], we're [closing early today|on reduced hours]."] =
        "[Debido a los acontecimientos|Por la situaci\195\179n], [cerramos temprano hoy|tenemos horario reducido].",
    ["[grocery store is a zoo|no bread left anywhere]. [got what i could|got canned stuff]"] =
        "[el s\195\186per es un manicomio|no queda pan en ning\195\186n lado]. [agarr\195\169 lo q pude|compr\195\169 latas]",
    ["[Wash your hands|Don't let anyone in] and stay away from sick people"] =
        "[L\195\161vate las manos|No dejes entrar a nadie] y al\195\169jate de los enfermos",
    ["[did you hear sirens last night|helicopters all night]?"] = "[o\195\173ste las sirenas anoche|helic\195\179pteros toda la noche]?",

    -- The closure (July 6-9)
    ["they closed the bridge. [we cant get out|nobody in or out]"] = "cerraron el puente. [no podemos salir|nadie entra ni sale]",
    ["house phone's dead. knox telecom wont say why"] = "el tel\195\169fono de la casa no sirve. knox telecom no dice por qu\195\169",
    ["They say stay inside. Where are you???"] = "Dicen que nos quedemos adentro. \194\191\194\191\194\191D\195\179nde est\195\161s???",
    ["[cant get through to anyone|phones are jammed] im ok"] = "[no puedo comunicarme con nadie|las l\195\173neas est\195\161n saturadas] estoy bien",
    ["We're closed until further notice. [Stay home.|Stay safe.]"] = "Cerramos hasta nuevo aviso. [Qu\195\169dense en casa.|Cu\195\173dense.]",
    ["All leave is cancelled. [Report to {jobPlace} now.|Every shift is mandatory.]"] =
        "Se cancelan todos los permisos. [Pres\195\169ntate en {jobPlace} ya.|Todos los turnos son obligatorios.]",
    ["[i love you|be careful]. come home now"] = "[te amo|ten cuidado]. ven a casa ya",
    ["[Roads are blocked.|Army has the roads.] Don't try to drive out"] =
        "[Las carreteras est\195\161n bloqueadas.|El Ej\195\169rcito controla las carreteras.] No intentes salir en auto",
    ["[going to my uncles|heading to the farm]. [u should come|room for u]"] =
        "[me voy con mi t\195\173o|vamos a la granja]. [deber\195\173as venir|hay lugar para ti]",
    ["[power keeps flickering|lights keep going out]. [battery at 20|need to charge]"] =
        "[la luz sigue parpadeando|se sigue yendo la luz]. [bater\195\173a al 20|necesito cargar]",
    ["[mom wont answer|cant reach dad]. have u heard from them"] = "[mam\195\161 no contesta|no puedo hablar con pap\195\161]. sabes algo de ellos",

    -- Their last day
    ["[got bit|it bit me] its not bad"] = "[me mordieron|me mordi\195\179] no es grave",
    ["going to [the gas station|the store] for [supplies|water]. back soon"] =
        "voy a [la gasolinera|la tienda] por [provisiones|agua]. ya vuelvo",
    ["where are you"] = "d\195\179nde est\195\161s",
    ["[answer ur phone|pick up]"] = "[contesta el tel\195\169fono|contesta]",
    ["[theres one in the yard|something in the yard]. [staying quiet|lights off]"] =
        "[hay uno en el patio|hay algo en el patio]. [no hago ruido|luces apagadas]",
    ["[Are you eating?|Do you have water?] Call me"] = "[\194\191Est\195\161s comiendo?|\194\191Tienes agua?] Ll\195\161mame",
    ["[fever|so cold]. [going to lie down|just need sleep]"] = "[fiebre|mucho fr\195\173o]. [me voy a acostar|solo necesito dormir]",
    ["[where r u|whats happening there]"] = "[dnd est\195\161s|q pasa all\195\161]",

    -- After they died
    ["Please call me back"] = "Por favor ll\195\161mame",
    ["[{first} please|Baby please answer]"] = "[{first}, por favor|Beb\195\169, por favor contesta]",
    ["Your father drove by your place. Your car's still there. Call us"] =
        "Tu pap\195\161 pas\195\179 por tu casa. Tu auto sigue ah\195\173. Ll\195\161manos",
    ["[are you ok|please be ok]"] = "[est\195\161s bien|por favor q est\195\169s bien]",
    ["[forget the fight|i'm not mad anymore]. just come home"] = "[olvida la pelea|ya se me pas\195\179 el enojo]. solo vuelve a casa",
    ["[{first}??|hello?]"] = "[{first}??|hola?]",
    ["[went by ur place|knocked on ur door]. nobody home?"] = "[pas\195\169 por tu casa|toqu\195\169 tu puerta]. no hay nadie?",
    ["[Call your mother.|Your mother is worried sick.]"] = "[Llama a tu mam\195\161.|Tu mam\195\161 est\195\161 con el alma en un hilo.]",
    ["Radio says stay off the roads. Stay where you are."] =
        "La radio dice que no salgas a la carretera. Qu\195\169date donde est\195\161s.",
    ["[please answer|pick up pick up pick up]"] = "[por favor contesta|contesta contesta contesta]",
    ["mom wont stop crying. just call"] = "mam\195\161 no para de llorar. solo llama",
    ["[i'm at home waiting|i left the door unlocked for you]"] = "[estoy en casa esperando|te dej\195\169 la puerta abierta]",
    ["[we're leaving tomorrow|leaving at dawn]. [hope ur ok|find us]"] =
        "[nos vamos ma\195\177ana|salimos al amanecer]. [ojal\195\161 est\195\169s bien|b\195\186scanos]",
    ["[I keep calling.|Your phone just rings.] Please."] = "[Te sigo llamando.|Tu tel\195\169fono solo suena.] Por favor.",
    ["{first}, you missed your shift. We need everyone. Call in."] =
        "{first}, faltaste a tu turno. Necesitamos a todos. Rep\195\179rtate.",

    -- Unsent drafts (used as written)
    ["im at the gas sta"] = "estoy en la gasoli",
    ["tell mom i"] = "dile a mam\195\161 q",
    ["dont come h"] = "no vengas a c",
    ["if u find this"] = "si encuentras est",
    ["im sorry for"] = "perd\195\179n por",
    ["the kids are w"] = "los ni\195\177os est\195\161n c",
    ["dont open the"] = "no abras la",
    ["love yo"] = "te qui",

    -- Notes (the hint words: llave, cabaña, casa del lago, agua en)
    ["milk, eggs, [AMMO??|bullets], insulin for dad"] = "leche, huevos, [MUNICI\195\147N??|balas], insulina para pap\195\161",
    ["[spare key under the mat|key is under the flowerpot]"] =
        "[la llave de repuesto bajo el tapete|la llave est\195\161 bajo la maceta]",
    ["[supplies at the cabin|we keep water at the lake house] near {hometown}"] =
        "[provisiones en la caba\195\177a|tenemos agua en la casa del lago] cerca de {hometown}",
    ["[Garage code|Safe combo]: [1987|4412|0629]"] = "[C\195\179digo del garaje|Combinaci\195\179n de la caja fuerte]: [1987|4412|0629]",
    ["Day [2|3]. [Power still on.|No TV now.] Waiting for {partner}."] =
        "D\195\173a [2|3]. [Todav\195\173a hay luz.|Ya no hay tele.] Esperando a {partner}.",
    ["Call {mom} back. [Tell her we're ok.|Don't scare her.]"] =
        "Llamar a {mom}. [Decirle que estamos bien.|No asustarla.]",
    ["[Boil it first.|Bleach: 8 drops a gallon.]"] = "[Hervirla primero.|Cloro: 8 gotas por gal\195\179n.]",
    ["[Shells in the truck.|Flashlight in the glovebox.]"] = "[Cartuchos en la camioneta.|Linterna en la guantera.]",
    ["Shifts: [Mon Wed Fri|Tue Thu Sat] at {jobPlace}"] = "Turnos: [lun mi\195\169 vie|mar jue s\195\161b] en {jobPlace}",

    -- Voicemails on dead phones
    ["Hey, it's me. Call me back when you get this, okay?"] = "Hola, soy yo. Ll\195\161mame cuando oigas esto, \194\191s\195\173?",
    ["This is {work}. We need you at {jobPlace} as soon as you can."] =
        "Habla {work}. Te necesitamos en {jobPlace} lo antes posible.",
    ["[Dude|Hey], where are you? Call me."] = "[Amigo|Oye], \194\191d\195\179nde est\195\161s? Ll\195\161mame.",
    ["{first}, please call me. I don't know what's happening."] = "{first}, por favor ll\195\161mame. No s\195\169 qu\195\169 est\195\161 pasando.",
    ["It's Dad. [Call your mother.|We're okay.] Stay where you are."] =
        "Habla pap\195\161. [Llama a tu mam\195\161.|Estamos bien.] Qu\195\169date donde est\195\161s.",
    ["Hey, it's me. [I'm on my way.|I'm stuck at work.] I love you."] =
        "Hola, soy yo. [Voy para all\195\161.|No puedo salir del trabajo.] Te amo.",
    ["[Where are you?|Are you okay?] Mom's freaking out. Call us."] =
        "[\194\191D\195\179nde est\195\161s?|\194\191Est\195\161s bien?] Mam\195\161 est\195\161 hist\195\169rica. Ll\195\161manos.",

    -- Work group chats
    ["[anyone else seeing this|is anyone ok]?"] = "[alguien m\195\161s est\195\161 viendo esto|alguien est\195\161 bien]?",
    ["[stay home|lock your doors] everyone"] = "[qu\195\169dense en casa|cierren con llave] todos",
    ["[{jobPlace} is a mess|we're overwhelmed here]"] = "[{jobPlace} es un caos|aqu\195\173 no damos abasto]",
    ["[roll call|everyone check in] please"] = "[pasen lista|rep\195\179rtense todos] por favor",
    ["[my power's out|no water pressure here]. anyone else?"] = "[se me fue la luz|aqu\195\173 no hay presi\195\179n de agua]. alguien m\195\161s?",
    ["[heading out at dawn|we're leaving]. [who's coming|meet at the church]"] =
        "[salimos al amanecer|nos vamos]. [qui\195\169n viene|nos vemos en la iglesia]",

    -- Your family's texts ---------------------------------------------------------------------------------------
    ["We're all at {place}. [Doors locked, curtains shut|Plenty of canned food]. Come if you can"] =
        "Estamos todos en {place}. [Puertas con llave, cortinas cerradas|Tenemos muchas latas]. Ven si puedes",
    ["[Staying put|Sitting tight] at {place} till this blows over. [Come find us|Come when it's safe]"] =
        "[Nos quedamos|Seguimos aguantando] en {place} hasta que esto pase. [Ven a buscarnos|Ven cuando sea seguro]",
    ["They opened {place} as a shelter. We're there. [Come if you can|Bring blankets]"] =
        "Abrieron {place} como refugio. Estamos ah\195\173. [Ven si puedes|Trae cobijas]",
    ["We're at {place} with half the town. [They have cots and water|They're letting everyone in]"] =
        "Estamos en {place} con medio pueblo. [Hay catres y agua|Est\195\161n dejando entrar a todos]",
    ["Are you safe? [They're saying stay inside|Call me when you can]"] =
        "\194\191Est\195\161s a salvo? [Dicen que nos quedemos adentro|Ll\195\161mame cuando puedas]",
    ["[Hey|Hey you], the news is scary. Where are you?"] = "[Oye|Hola t\195\186], las noticias dan miedo. \194\191D\195\179nde est\195\161s?",
    ["We're [okay|fine] here. [Lock the doors|Stay put]"] = "Aqu\195\173 estamos [bien|tranquilos]. [Cierra con llave|No te muevas]",
    ["[Do you have food?|Did you get groceries?] [We have extra|Come get some]"] =
        "[\194\191Tienes comida?|\194\191Compraste v\195\173veres?] [Tenemos de sobra|Ven por algo]",
    ["{other} is [boarding up the windows|filling the bathtub]. Call us"] =
        "{other} est\195\161 [tapando las ventanas|llenando la tina]. Ll\195\161manos",
    ["We're [boarding up the windows|filling the bathtub]. Call us"] = "Estamos [tapando las ventanas|llenando la tina]. Ll\195\161manos",
    ["{other} is [helping with the cots|handing out water]. Call us"] =
        "{other} est\195\161 [ayudando con los catres|repartiendo agua]. Ll\195\161manos",
    ["We're [helping with the cots|handing out water]. Call us"] = "Estamos [ayudando con los catres|repartiendo agua]. Ll\195\161manos",
    ["[The phone lines are so bad.|Can't get through on the house phone.] Text back"] =
        "[Las l\195\173neas est\195\161n fatal.|No entra nada por el tel\195\169fono de la casa.] Cont\195\169stame por mensaje",
    ["{other} has a fever. Probably nothing"] = "{other} tiene fiebre. Seguro no es nada",
    ["Grandpa has a fever. Probably nothing"] = "El abuelo tiene fiebre. Seguro no es nada",
    ["I don't feel so good. [Lying down|Gonna rest]"] = "No me siento muy bien. [Me voy a acostar|Voy a descansar]",
    ["[Got scratched|Something grabbed me] at the store. It's fine"] = "[Me rasgu\195\177aron|Algo me agarr\195\179] en la tienda. No es nada",
    ["[Running a fever.|Up sick all night.] Don't come over"] = "[Tengo fiebre.|Pas\195\169 toda la noche mal.] No vengas",
    ["{other} got bit by the neighbor. [It looks bad|They say it's fine]"] =
        "El vecino mordi\195\179 a {other}. [Se ve mal|Dicen que no es nada]",
    ["The neighbor's boy got bit. [It looks bad|They say it's fine]"] =
        "Mordieron al hijo del vecino. [Se ve mal|Dicen que no es nada]",
    ["[It's getting worse.|I can't get up.] I love you"] = "[Est\195\161 empeorando.|No me puedo levantar.] Te quiero",
    ["{other} didn't make it. Please come home"] = "{other} no lo logr\195\179. Por favor ven a casa",
    ["Grandma didn't make it. Please come home"] = "La abuela no lo logr\195\179. Por favor ven a casa",
    ["[If you get this|When you get this], we're at {place}"] = "[Si te llega esto|Cuando te llegue esto], estamos en {place}",
    ["[Can't stop shaking.|Everything hurts.] [Don't come|Stay away from here]"] =
        "[No paro de temblar.|Me duele todo.] [No vengas|Al\195\169jate de aqu\195\173]",
    ["{other} isn't right anymore. [I locked the door|I'm scared]"] =
        "{other} ya no est\195\161 bien. [Cerr\195\169 la puerta con llave|Tengo miedo]",
    ["The neighbor isn't right anymore. [I locked the door|I'm scared]"] =
        "El vecino ya no est\195\161 bien. [Cerr\195\169 la puerta con llave|Tengo miedo]",
    ["[We're leaving town.|Heading north.] Don't come here. I love you"] =
        "[Nos vamos del pueblo.|Vamos al norte.] No vengas aqu\195\173. Te quiero",
    ["[Phone's dying.|Battery's almost gone.] Stay safe. Love you"] =
        "[Se me muere el tel\195\169fono.|Casi no tengo bater\195\173a.] Cu\195\173date. Te quiero",
    ["[The radio says go north.|We're following the convoy.] [Love you always|I'll find you]"] =
        "[La radio dice que vayamos al norte.|Vamos siguiendo al convoy.] [Te quiero siempre|Te voy a encontrar]",
    ["Left you a note at {place}. Don't wait for us"] = "Te dej\195\169 una nota en {place}. No nos esperes",
    ["We made it to the camp by the fence. Safe for now"] = "Llegamos al campamento junto a la cerca. A salvo por ahora",
    ["[The army took us to the camp by the fence.|We're at the camp by the fence.] Come find us there"] =
        "[El ej\195\169rcito nos llev\195\179 al campamento junto a la cerca.|Estamos en el campamento junto a la cerca.] B\195\186scanos ah\195\173",
    ["[A truck came for us at {place}.|Soldiers came by {place}.] They're taking us to the camp by the fence"] =
        "[Un cami\195\179n vino por nosotros a {place}.|Unos soldados pasaron por {place}.] Nos llevan al campamento junto a la cerca",
    ["[They say buses are coming for us.|Soldiers say we'll be out soon.] [Will call when I can|Stay put]"] =
        "[Dicen que vienen autobuses por nosotros.|Los soldados dicen que pronto salimos.] [Te llamo cuando pueda|No te muevas]",
    ["please dont come here"] = "por favor no vengas aqui",
    ["im so sorry baby"] = "perd\195\179name beb\195\169",
    ["i love you so mu"] = "te quiero much\195\173si",
    ["the door is lock"] = "la puerta tiene ll",
    ["if you find this"] = "si encuentras esto",

    -- Strangers texting about real places ----------------------------------------------------------------------
    ["Holed up at {place}. [We have food.|Plenty of water.] [Knock three times.|Come at noon.]"] =
        "Atrincherados en {place}. [Tenemos comida.|Hay mucha agua.] [Toquen tres veces.|Vengan al mediod\195\173a.]",
    ["[If anyone gets this|To anyone out there]: {place} is safe. [Bring meds.|We trade.]"] =
        "[Si alguien recibe esto|Para quien est\195\169 ah\195\173 afuera]: {place} es un lugar seguro. [Traigan medicinas.|Hacemos trueque.]",
    ["[Anyone on this network?|Is anybody out there?|This is {sender}.] [We're at {place}.|Holed up at {place}.] [Bring batteries.|Trade for fuel.]"] =
        "[\194\191Alguien en esta red?|\194\191Hay alguien ah\195\173?|Habla {sender}.] [Estamos en {place}.|Atrincherados en {place}.] [Traigan pilas.|Cambiamos por combustible.]",
    ["[Signal fire tonight at {place}.|Lights on at {place} after dark.] [Come if you can.|We'll wait.]"] =
        "[Fogata de se\195\177al esta noche en {place}.|Luces encendidas en {place} al anochecer.] [Vengan si pueden.|Los esperamos.]",
    ["[On the roof of|Upstairs at] {place}. [We're friendly. Don't shoot.|Stairs are blocked. Bring a ladder.]"] =
        "[En el techo de|Arriba en] {place}. [Somos amigables. No disparen.|La escalera est\195\161 bloqueada. Traigan una escalera de mano.]",
    ["[Six of us at {place}.|Three of us at {place}.] [Looking for a doctor.|Need antibiotics.]"] =
        "[Somos seis en {place}.|Somos tres en {place}.] [Buscamos un m\195\169dico.|Necesitamos antibi\195\179ticos.]",
    ["It's {sender}. [Mom and me|Me and my brother] are at {place}. No food for two days."] =
        "Habla {sender}. [Mi mam\195\161 y yo|Mi hermano y yo] estamos en {place}. Dos d\195\173as sin comida.",
    ["[Need insulin.|Need baby formula.] Will trade. Back door of {place}."] =
        "[Necesito insulina.|Necesito f\195\179rmula para beb\195\169.] Hago trueque. Puerta de atr\195\161s de {place}.",
    ["[Radio says|Heard on the radio] {place} still has power. [Anyone know?|Is it true?]"] =
        "[La radio dice|O\195\173 en la radio] que {place} todav\195\173a tiene luz. [\194\191Alguien sabe?|\194\191Es cierto?]",
    ["[Don't go to|AVOID] {place}. [Too many of them.|It's overrun.]"] = "[No vayan a|EVITEN] {place}. [Hay demasiados.|Est\195\161 infestado.]",
    ["[Do NOT trust the people at|Stay away from the guys at] {place}. [They shoot first.|They took our stuff.]"] =
        "[NO conf\195\173en en la gente de|Al\195\169jense de los tipos de] {place}. [Disparan primero.|Nos quitaron nuestras cosas.]",
    ["Heard shooting at {place} last night. [Stay away.|Don't go there.] - {sender}"] =
        "Se oyeron disparos en {place} anoche. [Al\195\169jense.|No vayan ah\195\173.] - {sender}",

    -- Survivor stashes (Story/Sites quests)
    ["It's {sender}. We got into the back of {place} before they did. Left a bag of meds behind the counter. Can't go back for it."] =
        "Habla {sender}. Entramos a la parte de atr\195\161s de {place} antes que ellos. Dejamos una bolsa de medicinas detr\195\161s del mostrador. No podemos volver por ella.",
    ["[My husband|My brother] died at {place} getting [insulin|antibiotics] for me. The bag's still by the counter. Please use it."] =
        "[Mi esposo|Mi hermano] muri\195\179 en {place} consigui\195\169ndome [insulina|antibi\195\179ticos]. La bolsa sigue junto al mostrador. Por favor \195\186senla.",
    ["We hid what we found in the back room at {place}. [Two of them got in after us.|The front door won't lock.] Be careful."] =
        "Escondimos lo que encontramos en el cuarto de atr\195\161s de {place}. [Dos de ellos entraron despu\195\169s de nosotros.|La puerta de enfrente no cierra.] Tengan cuidado.",
    ["Left canned food and batteries in a bag at {place}. Truck's dead, we're on foot now. Take it. - {sender}"] =
        "Dejamos latas y pilas en una bolsa en {place}. La camioneta muri\195\179, ahora vamos a pie. Ll\195\169vensela. - {sender}",
    ["Holed up at {place} three days. [Gone now.|Moving on.] There's a bag of food in the back if you need it."] =
        "Estuvimos tres d\195\173as atrincherados en {place}. [Ya nos fuimos.|Seguimos adelante.] Hay una bolsa de comida atr\195\161s si la necesitan.",
    ["[Don't let it go to waste.|Somebody should have it.] Food in a duffel in the back office at {place}. We couldn't carry it all."] =
        "[Que no se desperdicie.|Alguien deber\195\173a aprovecharla.] Hay comida en una maleta en la oficina de atr\195\161s de {place}. No pudimos cargar todo.",
    ["It's {sender}. [We lost the station.|The station's gone.] Ammo in a bag in the locker room at {place}. Don't let it rot there."] =
        "Habla {sender}. [Perdimos la estaci\195\179n.|La estaci\195\179n ya no existe.] Hay munici\195\179n en una bolsa en los vestidores de {place}. Que no se pudra ah\195\173.",
    ["There's a police bag with shells in it at {place}. [Last locker on the left.|By the cells.] We're not going back."] =
        "Hay una bolsa de la polic\195\173a con cartuchos en {place}. [El \195\186ltimo casillero a la izquierda.|Junto a las celdas.] No vamos a volver.",
    ["Grabbed what we could from {place}. Left a bag inside, too heavy. [Go in quiet.|They come when you make noise.]"] =
        "Sacamos lo que pudimos de {place}. Dejamos una bolsa adentro, pesaba mucho. [Entren en silencio.|Vienen cuando haces ruido.]",

    -- Places strangers name (Story/Places) ---------------------------------------------------------------------
    ["the Muldraugh motel"] = "el motel de Muldraugh",
    ["Spiffo's in Muldraugh"] = "Spiffo's de Muldraugh",
    ["the lumberyard in Muldraugh"] = "el aserradero de Muldraugh",
    ["the school in Muldraugh"] = "la escuela de Muldraugh",
    ["Twiggy's Bar in West Point"] = "el bar Twiggy's de West Point",
    ["the West Point town hall"] = "la alcald\195\173a de West Point",
    ["the Rosewood courthouse"] = "el juzgado de Rosewood",
    ["the Rosewood fire station"] = "la estaci\195\179n de bomberos de Rosewood",
    ["the Rosewood police station"] = "la estaci\195\179n de polic\195\173a de Rosewood",
    ["the prison in Rosewood"] = "la prisi\195\179n de Rosewood",
    ["the West Maple Country Club"] = "el West Maple Country Club",
    ["the Star-E-Plex in March Ridge"] = "el Star-E-Plex de March Ridge",
    ["the old bunker at March Ridge"] = "el viejo b\195\186nker de March Ridge",
    ["the Irvington Speedway"] = "el aut\195\179dromo de Irvington",
    ["the gun store in Irvington"] = "la armer\195\173a de Irvington",
    ["the Brott cattle farm"] = "el rancho ganadero Brott",
    ["the Pondview Shopping Center in Brandenburg"] = "el centro comercial Pondview de Brandenburg",
    ["the steelworks in Ekron"] = "la acer\195\173a de Ekron",
    ["Crossroads Mall in Valley Station"] = "el centro comercial Crossroads de Valley Station",

    -- Jobs (Story/Jobs): what they do (the journal), where they work ({jobPlace}), who texts from work, the work chat
    ["police officer"] = "Polic\195\173a", ["nurse"] = "Enfermer\195\173a", ["doctor"] = "Medicina", ["paramedic"] = "Ambulancias",
    ["firefighter"] = "Bomberos", ["construction worker"] = "Construcci\195\179n", ["mechanic"] = "Mec\195\161nica", ["cook"] = "Cocina",
    ["waiter"] = "Meseros", ["cashier"] = "Cajas", ["teacher"] = "Docencia", ["office worker"] = "Oficina",
    ["farmer"] = "Campo", ["mail carrier"] = "Correo", ["security guard"] = "Seguridad", ["soldier"] = "Ej\195\169rcito",
    ["between jobs"] = "Sin trabajo",
    ["the station"] = "la estaci\195\179n", ["the hospital"] = "el hospital", ["the ambulance bay"] = "la base de ambulancias",
    ["the firehouse"] = "la estaci\195\179n de bomberos", ["the site"] = "la obra", ["the shop"] = "el taller",
    ["the diner"] = "la cafeter\195\173a", ["the store"] = "la tienda", ["summer school"] = "la escuela de verano",
    ["the office"] = "la oficina", ["the farm"] = "la granja", ["the post office"] = "la oficina de correos",
    ["the plant"] = "la planta", ["the base"] = "la base", ["home"] = "casa",
    ["Sgt. {surnameA}"] = "Sgto. {surnameA}", ["Charge Nurse {firstA}"] = "Jefe de enfermer\195\173a {firstA}",
    ["Dr. {surnameA}"] = "Dr. {surnameA}", ["{firstA} (EMS partner)"] = "{firstA} (ambulancia)",
    ["Capt. {surnameA}"] = "Cap. {surnameA}", ["{firstA} (foreman)"] = "{firstA} (capataz)", ["{firstA} (shop)"] = "{firstA} (taller)",
    ["{firstA} (manager)"] = "{firstA} (gerente)", ["{firstA} (shift lead)"] = "{firstA} (trabajo)",
    ["Principal {surnameA}"] = "Dir. {surnameA}", ["{firstA} (boss)"] = "{firstA} (jefe)", ["{firstA} (route lead)"] = "{firstA} (ruta)",
    ["{firstA} (night shift)"] = "{firstA} (turno noche)",
    ["Dispatch"] = "Despacho", ["3rd Floor Nurses"] = "Enfermeras 3er piso", ["ER Attendings"] = "Urgencias",
    ["EMS Crew"] = "Equipo de ambulancia", ["Station 2"] = "Estaci\195\179n 2", ["Site Crew"] = "Cuadrilla de obra", ["Staff"] = "Personal",
    ["Team"] = "Equipo", ["Squad"] = "Escuadra",

    -- The family on your phone (Story/Names); texts always call parents Mamá and Papá
    ["Mom"] = "Mam\195\161", ["Mama"] = "Ma", ["Mother"] = "Madre", ["Mommy"] = "Mami",
    ["Dad"] = "Pap\195\161", ["Daddy"] = "Papi", ["Pop"] = "Pa", ["Pops"] = "Viejo",
    ["Work"] = "Trabajo",

    -- Lines the code writes itself: the journal, found phones' notes, calls ------------------------------------
    ["Journal"] = "Diario",
    ["{month} {day}"] = "{day} {month}",
    ["Day {n}"] = "D\195\173a {n}",
    ["Jul"] = "jul", ["Aug"] = "ago", ["Sep"] = "sep", ["Oct"] = "oct", ["Nov"] = "nov", ["Dec"] = "dic",
    ["Turned on {who}'s phone."] = "Encend\195\173 el tel\195\169fono de {who}.",
    ["Never sent: \"{text}\""] = "Nunca enviado: \"{text}\"",
    ["Last thing they wrote: \"{text}\""] = "Lo \195\186ltimo que escribi\195\179: \"{text}\"",
    ["{who} told me about a bag at {place}."] = "{who} me cont\195\179 de una bolsa en {place}.",
    ["{who} knows about {owner} now. I told them."] = "{who} ya sabe lo de {owner}. Se lo dije.",
    ["Home was {home}."] = "Su casa era {home}.",
    ["{owner}'s crew know somebody has the phone."] = "El grupo de {owner} sabe que alguien tiene el tel\195\169fono.",
    ["Took {who}'s phone home to {home}."] = "Llev\195\169 el tel\195\169fono de {who} de vuelta a {home}.",
    ["That's {count} I've brought home."] = "Ya van {count} que llevo a casa.",
    ["Heard on {owner}'s phone: {faction} are going for a place near {town} tonight."] =
        "O\195\173 en el tel\195\169fono de {owner}: {faction} va por un lugar cerca de {town} esta noche.",
    ["Got tower {code} back on the air."] = "Puse la antena {code} en servicio otra vez.",
    ["Got my phone back from {who}."] = "Recuper\195\169 mi tel\195\169fono de {who}.",
    ["{who} took one of my phones."] = "{who} se llev\195\179 uno de mis tel\195\169fonos.",
    ["411 gave me: {list}."] = "El 411 me dio: {list}.",
    ["them"] = "ellos", ["Somebody"] = "Alguien", ["town"] = "el pueblo",
    ["the house in {town}"] = "la casa en {town}",
    ["call %s %s"] = "llamar %s %s",
    ["%s - %s (ask for Dee)"] = "%s - %s (preguntar por Dee)",
    ["%s %s after 5"] = "%s %s despu\195\169s de las 5",
    ["refill: %s %s"] = "resurtir: %s %s",
    ["honey"] = "cari\195\177o",
    ["The crew"] = "El grupo",
}

-- The buildings the family holes up in and the stashes (Story/Sites): "the house on Lime St in Muldraugh" is "la casa
-- de Lime St en Muldraugh". Made from the list, so a building added there reads in Spanish too.
local Sites = require "KnoxMobile/Story/Sites"
local KIND = { house = "la casa", church = "la iglesia", school = "la escuela", pharmacy = "la farmacia",
    gas = "la gasolinera", police = "la estaci\195\179n de polic\195\173a" }
for _, list in ipairs({ Sites.family, Sites.quests }) do
    for _, s in ipairs(list) do
        local street, town = tostring(s.name):match("^the .- on (.+) in (.+)$")
        if street and KIND[s.kind] and D[s.name] == nil then D[s.name] = KIND[s.kind] .. " de " .. street .. " en " .. town end
    end
end

return D
