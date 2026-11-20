-- Spanish for what people say on the phones (Core/Lang, 0.2.5): voicemails and texts put together from parts
-- (Core/Voicemail, Core/Texts), your family's calls and answers (Core/FamilyCall, Core/FamilyText), texting back
-- (Core/Replies), strangers (Core/Strangers), an A-Life crew (Core/FactionChatter, Data/WireLines), recordings
-- (Core/Recordings) and PIN notes (Core/Clues). Neutral Latin American Spanish, "tú"; the English line is the key.
-- Lines that may come from a mother or a father, about a player who may be a man or a woman, are written so that
-- they fit anyone ("me preocupas", not "estoy preocupada").
return {
    -- Voicemail greetings (Core/Voicemail.GREET) ---------------------------------------------------------------
    ["Hi {name}, it's Mom."] = "Hola {name}, habla mam\195\161.",
    ["Honey, it's me."] = "Cari\195\177o, soy yo.",
    ["{name}, it's your mother."] = "{name}, habla tu madre.",
    ["It's Mom. Pick up if you're there."] = "Habla mam\195\161. Contesta si est\195\161s ah\195\173.",
    ["Hi sweetheart, it's me."] = "Hola coraz\195\179n, soy yo.",
    ["{name}? It's Mom. Are you there?"] = "\194\191{name}? Habla mam\195\161. \194\191Est\195\161s ah\195\173?",
    ["{name}, it's Dad."] = "{name}, habla pap\195\161.",
    ["It's your father."] = "Habla tu padre.",
    ["Hey, it's Dad. Pick up."] = "Oye, habla pap\195\161. Contesta.",
    ["This is Dad."] = "Soy pap\195\161.",
    ["{name}. Dad."] = "{name}. Pap\195\161.",
    ["{name}, this is Grandma. I hope I'm doing this right."] = "{name}, habla la abuela. Espero estar haciendo esto bien.",
    ["It's Grandma, honey."] = "Habla la abuela, cari\195\177o.",
    ["Hello? {name}? It's your grandmother."] = "\194\191Hola? \194\191{name}? Habla tu abuela.",
    ["Hi baby, it's Grandma."] = "Hola mi cielo, habla la abuela.",
    ["hey, it's me."] = "oye, soy yo.",
    ["{name}. it's me. pick up."] = "{name}. soy yo. contesta.",
    ["it's me again."] = "soy yo otra vez.",
    ["hey. it's your favorite sibling."] = "oye. adivina qui\195\169n.",
    ["It's me."] = "Soy yo.",
    ["Hey. It's me."] = "Hola. Soy yo.",
    ["Baby, it's me."] = "Amor, soy yo.",
    ["{name}, it's me. Please pick up."] = "{name}, soy yo. Por favor contesta.",
    ["Hi. It's me again."] = "Hola. Soy yo otra vez.",
    ["Hey {name}, it's {caller}."] = "Hola {name}, habla {caller}.",
    ["{name}! It's {caller}."] = "\194\161{name}! Habla {caller}.",
    ["It's {caller}. You there?"] = "Habla {caller}. \194\191Est\195\161s ah\195\173?",
    ["Yo, it's {caller}."] = "Qu\195\169 tal, habla {caller}.",
    ["Hey, it's {caller}. Pick up, pick up."] = "Hola, habla {caller}. Contesta, contesta.",
    ["{name}, this is {caller} at work."] = "{name}, habla {caller} del trabajo.",
    ["Message for {name}. This is {caller}."] = "Mensaje para {name}. Habla {caller}.",
    ["Hi, it's {caller} from work."] = "Hola, habla {caller}, del trabajo.",
    ["{name}, {caller} here."] = "{name}, aqu\195\173 {caller}.",
    ["Hi {name}, it's {caller} from next door."] = "Hola {name}, habla {caller}, de al lado.",
    ["{name}, it's {caller}, your neighbor."] = "{name}, habla {caller}, de la casa de al lado.",
    ["Hey there, it's {caller} across the street."] = "Hola, habla {caller}, de enfrente.",

    -- What happened (Core/Voicemail.BODY)
    ["The [heat|humidity] is something today. I hope you're keeping cool."] =
        "[El calor|La humedad] est\195\161 terrible hoy. Espero que te est\195\169s refrescando.",
    ["Your [cousin|aunt] called asking about the Fourth. I said we'd do the usual."] =
        "Llam\195\179 tu [primo|t\195\173a] preguntando por el 4 de julio. Le dije que har\195\173amos lo de siempre.",
    ["I found that [casserole dish|cooler] you were looking for. It was in the garage the whole time."] =
        "Encontr\195\169 [la fuente de horno|la hielera] que buscabas. Estuvo en el garaje todo el tiempo.",
    ["The [car|truck] is making that noise again. I'm not touching it till Sunday."] =
        "[El auto|La camioneta] est\195\161 haciendo ese ruido otra vez. No le meto mano hasta el domingo.",
    ["We're doing burgers Sunday after church. Nothing fancy."] =
        "Vamos a hacer hamburguesas el domingo despu\195\169s de la iglesia. Nada elegante.",
    ["I saw your old teacher at the IGA. She asked about you. I said you're doing real good."] =
        "Vi a tu antigua maestra en el IGA. Pregunt\195\179 por ti. Le dije que te va muy bien.",
    ["The tomatoes are coming in. I've got more than I know what to do with."] =
        "Ya est\195\161n saliendo los tomates. Tengo m\195\161s de los que s\195\169 qu\195\169 hacer con ellos.",
    ["I paid the phone bill so don't worry about it this month."] = "Pagu\195\169 la cuenta del tel\195\169fono, as\195\173 que no te preocupes este mes.",
    ["The [dog|cat] got into the trash again. Just so you know."] = "[El perro|El gato] se meti\195\179 a la basura otra vez. Solo para que sepas.",
    ["We're thinking about the lake next weekend if the weather holds."] =
        "Estamos pensando en ir al lago el pr\195\179ximo fin de semana si el clima aguanta.",
    ["Somebody said the plant's hiring for second shift. Thought of you."] =
        "Alguien dijo que en la planta est\195\161n contratando para el segundo turno. Pens\195\169 en ti.",
    ["I'm making a run to {town} tomorrow if you need anything."] = "Ma\195\177ana voy a {town} por si necesitas algo.",
    ["The church needs help setting up for the supper Wednesday."] = "La iglesia necesita ayuda para preparar la cena del mi\195\169rcoles.",
    ["Your [brother|sister] says hi. Well, sort of. They grunted."] =
        "Tu [hermano|hermana] te manda saludos. Bueno, m\195\161s o menos. Gru\195\177\195\179.",
    ["There's a sale on fans at the hardware. Might be worth it, this heat."] =
        "Hay oferta de ventiladores en la ferreter\195\173a. Puede que valga la pena, con este calor.",
    ["I heard there's a flu going around Louisville. Wash your hands."] = "O\195\173 que anda una gripe en Louisville. L\195\161vate las manos.",
    ["The fireworks are at the river this year. We'll save you a spot."] =
        "Los fuegos artificiales son en el r\195\173o este a\195\177o. Te apartamos un lugar.",
    ["I left your mail on the kitchen table."] = "Te dej\195\169 tu correo en la mesa de la cocina.",
    ["Are you watching the news? I don't know what to make of it."] = "\194\191Est\195\161s viendo las noticias? No s\195\169 qu\195\169 pensar.",
    ["They're saying the hospitals in Louisville are full. Full! Can you believe it?"] =
        "Dicen que los hospitales de Louisville est\195\161n llenos. \194\161Llenos! \194\191Puedes creerlo?",
    ["The IGA was out of [bottled water|bread] when I got there. People are buying everything."] =
        "En el IGA ya no hab\195\173a [agua embotellada|pan] cuando llegu\195\169. La gente est\195\161 comprando todo.",
    ["They cancelled the fireworks. Some people already left the river."] =
        "Cancelaron los fuegos artificiales. Algunos ya se fueron del r\195\173o.",
    ["The church opened its doors tonight for anybody who needs a place."] =
        "La iglesia abri\195\179 sus puertas esta noche para quien necesite un lugar.",
    ["There were sirens going all night. I didn't sleep a wink."] = "Hubo sirenas toda la noche. No pegu\195\169 el ojo.",
    ["Your father filled the tub and every pot we have, just in case."] =
        "Tu pap\195\161 llen\195\179 la tina y todas las ollas que tenemos, por si acaso.",
    ["Somebody on the radio said stay inside tonight. So we're staying inside."] =
        "Alguien en la radio dijo que nos quedemos adentro esta noche. As\195\173 que nos quedamos adentro.",
    ["I keep getting a busy signal. I don't know if this'll even go through."] =
        "Me sigue saliendo ocupado. No s\195\169 si esto va a llegar siquiera.",
    ["The man down the road said there was trouble at the gas station. Somebody got hurt."] =
        "El se\195\177or de m\195\161s abajo dijo que hubo problemas en la gasolinera. Alguien sali\195\179 herido.",
    ["We saw Army trucks on the highway. A lot of them."] = "Vimos camiones del Ej\195\169rcito en la carretera. Muchos.",
    ["The TV keeps saying don't panic. That's what's making me panic."] =
        "La tele sigue diciendo que no entremos en p\195\161nico. Eso es lo que me da p\195\161nico.",
    ["Everybody's talking about the flu but nobody's saying what it really is."] =
        "Todos hablan de la gripe pero nadie dice qu\195\169 es en realidad.",
    ["We're all right here. I just want to hear your voice."] = "Aqu\195\173 estamos bien. Solo quiero o\195\173r tu voz.",
    ["They closed the roads this morning. Soldiers at the bridge, turning everybody around."] =
        "Cerraron las carreteras esta ma\195\177ana. Hay soldados en el puente, regresando a todos.",
    ["The phone's been acting funny all day. If this cuts off, I love you."] =
        "El tel\195\169fono ha estado raro todo el d\195\173a. Si esto se corta, te quiero.",
    ["Nobody's going anywhere. They put a fence up out by the highway."] =
        "Nadie va a ning\195\186n lado. Pusieron una cerca junto a la carretera.",
    ["We're staying at the church. There's room if you need it."] = "Nos estamos quedando en la iglesia. Hay lugar si lo necesitas.",
    ["The power keeps flickering. We've got the lamps out."] = "La luz sigue parpadeando. Sacamos las l\195\161mparas.",
    ["There's a curfew now. After dark nobody's supposed to be out."] =
        "Ahora hay toque de queda. Despu\195\169s del anochecer nadie debe estar afuera.",
    ["The neighbors left last night. Just packed the car and went."] = "Los vecinos se fueron anoche. Cargaron el auto y se fueron.",
    ["I heard shooting by the school last night. It's probably nothing."] = "O\195\173 disparos por la escuela anoche. Seguro no es nada.",
    ["We're running low on [milk|bread] but we'll make do."] = "Se nos est\195\161 acabando [la leche|el pan] pero nos las arreglamos.",
    ["Some people are saying the Army will bring supplies. I'll believe it when I see it."] =
        "Algunos dicen que el Ej\195\169rcito va a traer provisiones. Lo creer\195\169 cuando lo vea.",
    ["I put your name on the list at the church so they know you're with us."] =
        "Puse tu nombre en la lista de la iglesia para que sepan que est\195\161s con nosotros.",
    ["If you can't get here, stay where you are. Lock the doors."] =
        "Si no puedes llegar, qu\195\169date donde est\195\161s. Cierra las puertas con llave.",
    ["I've been calling all day."] = "Te he llamado todo el d\195\173a.",
    ["I don't know if you're getting these."] = "No s\195\169 si te est\195\161n llegando.",
    ["Your [car|truck] is still in the drive. I don't understand."] = "[Tu auto|Tu camioneta] sigue en la entrada. No entiendo.",
    ["Somebody said they saw you at the [gas station|IGA]. Was it you?"] =
        "Alguien dijo que te vio en [la gasolinera|el IGA]. \194\191Eras t\195\186?",
    ["I went by your place. The door was open. I didn't go in."] = "Pas\195\169 por tu casa. La puerta estaba abierta. No entr\195\169.",
    ["I kept your dinner in the oven. I'll keep it there."] = "Te guard\195\169 la cena en el horno. Ah\195\173 la voy a dejar.",
    ["The phone just rings and rings."] = "El tel\195\169fono solo suena y suena.",
    ["Your [mother|father] is worried sick. So am I."] = "[Tu mam\195\161|Tu pap\195\161] no deja de preocuparse. Yo tampoco.",
    ["We're at the church now. They have a list. Your name's not on it yet."] =
        "Ahora estamos en la iglesia. Tienen una lista. Tu nombre todav\195\173a no est\195\161.",
    ["I fed your [dog|cat]. Don't worry about that."] = "Le di de comer a tu [perro|gato]. No te preocupes por eso.",
    ["It's getting dark again."] = "Ya est\195\161 oscureciendo otra vez.",
    ["I'm not mad. Whatever it is, I'm not mad."] = "No me enojo. Sea lo que sea, no me enojo.",
    ["(a long pause) I'm still here."] = "(una pausa larga) Sigo aqu\195\173.",
    ["The power went out an hour ago. I'm calling while I can."] = "Se fue la luz hace una hora. Te llamo mientras puedo.",
    ["I keep thinking you'll just walk in."] = "Sigo pensando que vas a entrar por la puerta.",
    ["They say not to go out after dark, so I'm going to wait for you here."] =
        "Dicen que no salgamos de noche, as\195\173 que te voy a esperar aqu\195\173.",

    -- A boss or coworker (Core/Voicemail.WORK)
    ["We need someone to cover [Saturday|Sunday]. Time and a half."] =
        "Necesitamos a alguien que cubra el [s\195\161bado|domingo]. Pagamos tiempo y medio.",
    ["The schedule for next week is posted. You're on [mornings|nights]."] =
        "Ya est\195\161 el horario de la pr\195\179xima semana. Te toca [en las ma\195\177anas|en las noches].",
    ["Your check is in the office if you want it before the weekend."] =
        "Tu cheque est\195\161 en la oficina si lo quieres antes del fin de semana.",
    ["The truck's coming early tomorrow. We need you at six."] = "El cami\195\179n llega temprano ma\195\177ana. Te necesitamos a las seis.",
    ["Somebody called in sick again. Can you come in tonight?"] = "Alguien se report\195\179 enfermo otra vez. \194\191Puedes venir esta noche?",
    ["Don't forget the safety meeting [Monday|Wednesday]."] = "No olvides la reuni\195\179n de seguridad del [lunes|mi\195\169rcoles].",
    ["We're closing early today. Don't come in after three."] = "Hoy cerramos temprano. No vengas despu\195\169s de las tres.",
    ["Corporate says keep the doors open, but I'm not making anybody come in."] =
        "La empresa dice que sigamos abiertos, pero no voy a obligar a nadie a venir.",
    ["Half the crew didn't show up today. If you can come in, come in."] = "Hoy falt\195\179 la mitad del personal. Si puedes venir, ven.",
    ["They're saying stay home, so stay home. We'll sort out the hours later."] =
        "Dicen que nos quedemos en casa, as\195\173 que qu\195\169date en casa. Las horas las arreglamos despu\195\169s.",
    ["We're closed until further notice. Don't come in."] = "Cerramos hasta nuevo aviso. No vengas.",
    ["Your last check is in the drop box. I'm sorry it's not more."] = "Tu \195\186ltimo cheque est\195\161 en el buz\195\179n. Perd\195\179n que no sea m\195\161s.",
    ["I'm locking up for good. Take care of your family."] = "Cierro para siempre. Cuida a tu familia.",
    ["If anybody asks, the keys are with me."] = "Si alguien pregunta, yo tengo las llaves.",
    ["You missed your shift. That's not like you."] = "Faltaste a tu turno. No es normal en ti.",
    ["Nobody's heard from you. Just let us know you're okay."] = "Nadie sabe nada de ti. Solo av\195\173sanos que est\195\161s bien.",
    ["We kept your spot. Whenever you can."] = "Te guardamos el puesto. Cuando puedas.",
    ["Your locker's still got your stuff in it."] = "Tus cosas siguen en tu casillero.",

    -- What they ask, how they hang up (Core/Voicemail.ASK, BYE)
    ["Call me back."] = "Ll\195\161mame.",
    ["Call me when you get this."] = "Ll\195\161mame cuando oigas esto.",
    ["No need to call back."] = "No hace falta que me llames.",
    ["Let me know."] = "Av\195\173same.",
    ["Call when you can."] = "Llama cuando puedas.",
    ["Call me as soon as you get this."] = "Ll\195\161mame en cuanto oigas esto.",
    ["Stay inside tonight."] = "Qu\195\169date adentro esta noche.",
    ["Call me back, okay?"] = "Ll\195\161mame, \194\191s\195\173?",
    ["Please call."] = "Por favor llama.",
    ["If you get this, call. Please."] = "Si oyes esto, llama. Por favor.",
    ["Don't try the highway."] = "No intentes ir por la carretera.",
    ["Stay where you are."] = "Qu\195\169date donde est\195\161s.",
    ["Call when you can, if you can."] = "Llama cuando puedas, si puedes.",
    ["Please. Just call."] = "Por favor. Solo llama.",
    ["Just let me know you're okay."] = "Solo dime que est\195\161s bien.",
    ["I'll keep trying."] = "Voy a seguir intentando.",
    ["Please call me back."] = "Por favor ll\195\161mame.",
    ["Just say anything."] = "Solo di algo.",
    ["Love you."] = "Te quiero.",
    ["Okay. Love you, honey. Bye."] = "Bueno. Te quiero, cari\195\177o. Adi\195\179s.",
    ["Bye-bye."] = "Adi\195\179s, adi\195\179s.",
    ["I love you. Bye."] = "Te quiero. Adi\195\179s.",
    ["Bye."] = "Adi\195\179s.",
    ["Okay."] = "Bueno.",
    ["Talk later."] = "Hablamos luego.",
    ["All right. Bye."] = "Muy bien. Adi\195\179s.",
    ["Love, Grandma. Oh, you don't say that on these. Bye now."] =
        "Con cari\195\177o, la abuela. Ay, eso no se dice en estas cosas. Adi\195\179s.",
    ["Bye, honey."] = "Adi\195\179s, cari\195\177o.",
    ["God bless. Bye."] = "Que Dios te bendiga. Adi\195\179s.",
    ["bye."] = "chao.",
    ["later."] = "nos vemos.",
    ["love you, idiot."] = "te quiero, idiota.",
    ["ok bye."] = "ok chao.",
    ["I love you."] = "Te amo.",
    ["Love you. Bye."] = "Te amo. Adi\195\179s.",
    ["Okay. I love you."] = "Bueno. Te amo.",
    ["Later."] = "Luego.",
    ["See ya."] = "Nos vemos.",
    ["Talk soon."] = "Hablamos pronto.",
    ["Thanks."] = "Gracias.",
    ["Thanks. Bye."] = "Gracias. Adi\195\179s.",
    ["Appreciate it."] = "Te lo agradezco.",
    ["Take care now."] = "Cu\195\173date.",
    ["Bye now."] = "Hasta luego.",
    ["Okay, bye."] = "Bueno, adi\195\179s.",

    -- Texts put together from parts (Core/Texts) ---------------------------------------------------------------
    ["It's [97|98|99] on the bank sign"] = "El letrero del banco marca [97|98|99]",
    ["The AC's out again"] = "Se descompuso el aire otra vez",
    ["Mowed the yard. Finally"] = "Cort\195\169 el pasto. Por fin",
    ["Your [cousin|aunt] is coming for the Fourth"] = "Tu [primo|t\195\173a] viene para el 4 de julio",
    ["Got off early today"] = "Hoy sal\195\173 temprano",
    ["The [truck|car] won't start again"] = "[La camioneta|El auto] no arranca otra vez",
    ["Cookout Sunday after church"] = "Parrillada el domingo despu\195\169s de la iglesia",
    ["Found your [sunglasses|keys] in my car"] = "Encontr\195\169 tus [lentes de sol|llaves] en mi auto",
    ["Paid the phone bill"] = "Pagu\195\169 la cuenta del tel\195\169fono",
    ["The tomatoes are coming in"] = "Ya est\195\161n saliendo los tomates",
    ["Heard there's a flu going around Louisville"] = "O\195\173 que anda una gripe en Louisville",
    ["Ran into your old [teacher|coach] at the IGA"] = "Me encontr\195\169 a tu antiguo [maestro|entrenador] en el IGA",
    ["Gas went up again"] = "Subi\195\179 la gasolina otra vez",
    ["There's a sale on fans at the hardware"] = "Hay oferta de ventiladores en la ferreter\195\173a",
    ["The [dog|cat] got out again. Found it"] = "[El perro|El gato] se sali\195\179 otra vez. Ya lo encontr\195\169",
    ["Watching the ballgame"] = "Viendo el partido",
    ["Got the overtime"] = "Me dieron las horas extra",
    ["Fireworks at the river this year"] = "Fuegos artificiales en el r\195\173o este a\195\177o",
    ["The power blinked during the storm"] = "Se fue la luz un momento con la tormenta",
    ["Church supper is Wednesday"] = "La cena de la iglesia es el mi\195\169rcoles",
    ["Washed your car. You're welcome"] = "Te lav\195\169 el auto. De nada",
    ["Grandma wants us all there Sunday"] = "La abuela nos quiere a todos all\195\161 el domingo",
    ["The sitter cancelled"] = "La ni\195\177era cancel\195\179",
    ["Bought a new [mattress|lawnmower]. Don't ask what it cost"] = "Compr\195\169 [un colch\195\179n nuevo|una podadora nueva]. No preguntes cu\195\161nto cost\195\179",
    ["Turn on channel 3"] = "Pon el canal 3",
    ["The hospital in Louisville is full"] = "El hospital de Louisville est\195\161 lleno",
    ["They cancelled the fireworks"] = "Cancelaron los fuegos artificiales",
    ["The IGA is out of [water|bread|batteries]"] = "En el IGA ya no hay [agua|pan|pilas]",
    ["Sirens all night"] = "Sirenas toda la noche",
    ["Church is open for anybody"] = "La iglesia est\195\161 abierta para todos",
    ["Filled the tub just in case"] = "Llen\195\169 la tina por si acaso",
    ["Somebody got bit at the gas station"] = "Mordieron a alguien en la gasolinera",
    ["Army trucks on the highway"] = "Camiones del Ej\195\169rcito en la carretera",
    ["Can't get through to anybody. All circuits busy"] = "No puedo comunicarme con nadie. Todos los circuitos ocupados",
    ["The radio says stay inside"] = "La radio dice que no salgamos",
    ["School's a shelter now"] = "La escuela ahora es refugio",
    ["They're saying it's a flu. It's not a flu"] = "Dicen que es una gripe. No es una gripe",
    ["Your [uncle|cousin] in Louisville won't answer"] = "Tu [t\195\173o|primo] de Louisville no contesta",
    ["Got the last case of water"] = "Consegu\195\173 la \195\186ltima caja de agua",
    ["Lines at every gas station"] = "Filas en todas las gasolineras",
    ["The news lady looked scared"] = "La de las noticias se ve\195\173a asustada",
    ["Nobody at work knows anything"] = "En el trabajo nadie sabe nada",
    ["Saw a man walking down the middle of the road. Something wrong with him"] =
        "Vi a un hombre caminando a media calle. Algo raro le pasaba",
    ["Stay off 31W"] = "No tomes la 31W",
    ["They closed the roads at 6 this morning"] = "Cerraron las carreteras a las 6 de la ma\195\177ana",
    ["Soldiers at the bridge"] = "Soldados en el puente",
    ["The house phone is dead"] = "El tel\195\169fono de la casa no sirve",
    ["This is the only thing that works now"] = "Esto es lo \195\186nico que funciona ya",
    ["Curfew at dark"] = "Toque de queda al anochecer",
    ["Fence going up by the highway"] = "Est\195\161n poniendo una cerca junto a la carretera",
    ["Neighbors left last night"] = "Los vecinos se fueron anoche",
    ["Heard shooting by the school"] = "Se oyeron disparos por la escuela",
    ["Power keeps flickering"] = "La luz sigue parpadeando",
    ["We're at the church"] = "Estamos en la iglesia",
    ["Running low on [milk|bread|everything]"] = "Se nos est\195\161 acabando [la leche|el pan|todo]",
    ["On the roof for one bar"] = "Sub\195\173 al techo por una rayita de se\195\177al",
    ["Charging the phone in the truck"] = "Cargando el tel\195\169fono en la camioneta",
    ["The water tastes funny"] = "El agua sabe rara",
    ["Boarded the back windows"] = "Tapamos las ventanas de atr\195\161s",
    ["Somebody's knocking on doors down the street"] = "Alguien est\195\161 tocando puertas m\195\161s abajo en la calle",
    ["They won't let anybody out of {town}"] = "No dejan salir a nadie de {town}",
    ["Lock your doors"] = "Cierra con llave",
    ["Nobody's seen the mailman in two days"] = "Nadie ha visto al cartero en dos d\195\173as",
    ["The Army says supplies are coming. Sure"] = "El Ej\195\169rcito dice que vienen provisiones. S\195\173, claro",
    ["Where are you"] = "D\195\179nde est\195\161s",
    ["Please answer"] = "Por favor contesta",
    ["Call me"] = "Ll\195\161mame",
    ["Are you ok"] = "Est\195\161s bien",
    ["I'm worried"] = "Me preocupas",
    ["Your [car|truck] is still out front"] = "[Tu auto|Tu camioneta] sigue afuera",
    ["I went by your place"] = "Pas\195\169 por tu casa",
    ["Nobody's heard from you"] = "Nadie sabe nada de ti",
    ["Just one word"] = "Solo una palabra",
    ["Mom keeps asking"] = "Mam\195\161 sigue preguntando",
    ["The church has a list. You're not on it"] = "La iglesia tiene una lista. No est\195\161s",
    ["I'm not mad"] = "No me enojo",
    ["It's getting dark"] = "Est\195\161 oscureciendo",
    ["I'll keep trying"] = "Voy a seguir intentando",
    ["Text me back"] = "Cont\195\169stame",
    ["I fed your [dog|cat]"] = "Le di de comer a tu [perro|gato]",
    ["Come home"] = "Ven a casa",
    ["We're still here"] = "Seguimos aqu\195\173",
    ["Can you cover [Saturday|Sunday]"] = "Puedes cubrir el [s\195\161bado|domingo]",
    ["Schedule's posted"] = "Ya est\195\161 el horario",
    ["Your check is in the office"] = "Tu cheque est\195\161 en la oficina",
    ["Truck comes at six tomorrow"] = "El cami\195\179n llega ma\195\177ana a las seis",
    ["Somebody called in sick again"] = "Alguien se report\195\179 enfermo otra vez",
    ["Safety meeting [Monday|Wednesday]"] = "Reuni\195\179n de seguridad el [lunes|mi\195\169rcoles]",
    ["Closing early today"] = "Hoy cerramos temprano",
    ["Half the crew didn't show"] = "Falt\195\179 la mitad del personal",
    ["Corporate says stay open"] = "La empresa dice que sigamos abiertos",
    ["Don't come in after three"] = "No vengas despu\195\169s de las tres",
    ["Stay home if you can"] = "Qu\195\169date en casa si puedes",
    ["Closed until further notice"] = "Cerrado hasta nuevo aviso",
    ["Don't come in"] = "No vengas",
    ["Your last check is in the drop box"] = "Tu \195\186ltimo cheque est\195\161 en el buz\195\179n",
    ["Locking up for good"] = "Cerramos para siempre",
    ["Take care of your family"] = "Cuida a tu familia",
    ["You didn't come in today"] = "Hoy no viniste",
    ["We kept your spot"] = "Te guardamos el puesto",
    ["Just let us know you're ok"] = "Solo av\195\173sanos que est\195\161s bien",
    ["Love you"] = "Te quiero",
    ["Just saying"] = "Solo digo",
    ["Ha"] = "Ja",
    ["Talk later"] = "Hablamos luego",
    ["Be careful"] = "Ten cuidado",
    ["Stay inside"] = "Qu\195\169date adentro",
    ["Please call"] = "Por favor llama",
    ["Stay put"] = "No te muevas",
    ["Text don't call"] = "Escribe, no llames",
    ["Please"] = "Por favor",
    ["Anything"] = "Lo que sea",

    -- Your family picks up (Core/FamilyCall) -------------------------------------------------------------------
    ["{label}: {you}? Oh thank God. Where are you? / Hello? You're breaking up. / Text me. Texts get through."] =
        "{label}: \194\191{you}? Gracias a Dios. \194\191D\195\179nde est\195\161s? / \194\191Hola? Se corta. / M\195\161ndame un mensaje. Los mensajes s\195\173 llegan.",
    ["{label}: Are you okay? The TV says stay inside and lock the doors. / I can barely hear you. / I love you. Text me."] =
        "{label}: \194\191Est\195\161s bien? En la tele dicen que nos quedemos adentro con las puertas cerradas. / Casi no te oigo. / Te quiero. Escr\195\173beme.",
    ["{label}: I've been calling and calling. Don't go outside. / (the line crackles and goes dead)"] =
        "{label}: Te he llamado y llamado. No salgas. / (la l\195\173nea chisporrotea y se corta)",
    ["{label}: Hey, kiddo. We're okay. The power keeps going out. / Do you have food? Water? / Hello? ..."] =
        "{label}: Hola, mi cielo. Estamos bien. Se sigue yendo la luz. / \194\191Tienes comida? \194\191Agua? / \194\191Hola? ...",
    ["{label}: Don't hang up! I don't know how long this line lasts. / Stay off the roads. They're blocked. / (static)"] =
        "{label}: \194\161No cuelgues! No s\195\169 cu\195\161nto dure la l\195\173nea. / No salgas a la carretera. Est\195\161 bloqueada. / (est\195\161tica)",
    ["{label}: Is that you? I can't hear a thing. / If you can hear me, we're all right. Text, don't call."] =
        "{label}: \194\191Eres t\195\186? No oigo nada. / Si me oyes, estamos bien. Escribe, no llames.",
    ["{label}: {you}. Okay. Okay. You're alive. / Fill the bathtub while the water's on. / I have to go, the battery."] =
        "{label}: {you}. Bueno. Bueno. Sigues con vida. / Llena la tina mientras haya agua. / Tengo que colgar, la bater\195\173a.",
    ["{label}: Did you eat today? Don't lie to me. / There's soup in the pantry if you get home. / Love you. Bye."] =
        "{label}: \194\191Comiste hoy? No me mientas. / Hay sopa en la alacena si llegas a casa. / Te quiero. Adi\195\179s.",
    ["{label}: We heard shooting last night. Over by the school. / Keep your curtains shut at night. / (the call drops)"] =
        "{label}: O\195\173mos disparos anoche. Por la escuela. / Mant\195\169n las cortinas cerradas de noche. / (se corta la llamada)",
    ["{label}: I keep trying the house phone. Nothing. / This is the only thing that works now. Keep it charged."] =
        "{label}: Sigo intentando con el tel\195\169fono de la casa. Nada. / Esto es lo \195\186nico que funciona ya. Mantenlo cargado.",
    ["{label}: The neighbors left this morning. Just packed up and went. / Don't open the door for anybody. Promise me."] =
        "{label}: Los vecinos se fueron esta ma\195\177ana. Empacaron y se fueron. / No le abras la puerta a nadie. Prom\195\169temelo.",
    ["{label}: Hold on, the dog's barking at something. / ... it's nothing. I think it's nothing. / Text me tonight."] =
        "{label}: Espera, el perro le est\195\161 ladrando a algo. / ... no es nada. Creo que no es nada. / Escr\195\173beme esta noche.",
    ["{label}: I went to the IGA. The shelves are empty, {you}. / We've got enough for a week. Then I don't know."] =
        "{label}: Fui al IGA. Los estantes est\195\161n vac\195\173os, {you}. / Tenemos para una semana. Despu\195\169s no s\195\169.",
    ["{label}: Your cousin called from Louisville. They're not letting anybody out. / Stay where you are."] =
        "{label}: Tu primo llam\195\179 desde Louisville. No est\195\161n dejando salir a nadie. / Qu\195\169date donde est\195\161s.",
    ["{label}: I'm on the roof, it's the only place I get a bar. / Can you hear me? / Good. Good."] =
        "{label}: Estoy en el techo, es el \195\186nico lugar donde tengo se\195\177al. / \194\191Me oyes? / Bien. Bien.",
    ["{label}: The church opened its doors to anybody who needs it. / We might go there. I'll text you. / (static)"] =
        "{label}: La iglesia abri\195\179 sus puertas para quien lo necesite. / Tal vez vayamos. Te escribo. / (est\195\161tica)",
    ["{label}: We're at {place}. Come when it's safe. / Don't call, the lines are jammed. Text."] =
        "{label}: Estamos en {place}. Ven cuando sea seguro. / No llames, las l\195\173neas est\195\161n saturadas. Escribe.",
    ["{label}: {you}! We made it to {place}. / Bring water if you can. Be careful out there."] =
        "{label}: \194\161{you}! Llegamos a {place}. / Trae agua si puedes. Cu\195\173date all\195\161 afuera.",
    ["{label}: We're holed up at {place}. Doors locked. / Come at daylight, not after dark. / Knock and say your name."] =
        "{label}: Estamos encerrados en {place}. Puertas con llave. / Ven de d\195\173a, no de noche. / Toca y di tu nombre.",
    ["{label}: It's crowded at {place} but it's safe. Mostly. / There's room for you. Please come."] =
        "{label}: Hay mucha gente en {place} pero es seguro. Casi. / Hay lugar para ti. Por favor ven.",
    ["{label}: {place}. Remember it. {place}. / Take the back roads. The highway's blocked."] =
        "{label}: {place}. Acu\195\169rdate. {place}. / Toma los caminos de atr\195\161s. La carretera est\195\161 bloqueada.",
    ["{label}: We moved to {place} last night. / Somebody's got a generator. We're okay. / Hurry if you can."] =
        "{label}: Nos fuimos a {place} anoche. / Alguien tiene un generador. Estamos bien. / Ap\195\186rate si puedes.",
    ["{label}: I wrote it on the fridge for you too. {place}. / In case your phone dies. / Come find us."] =
        "{label}: Tambi\195\169n te lo escrib\195\173 en el refri. {place}. / Por si se te muere el tel\195\169fono. / Ven a buscarnos.",
    ["{label}: We're at {place}. Your father boarded the windows. / Bring your blankets. It gets cold at night."] =
        "{label}: Estamos en {place}. Tu pap\195\161 tap\195\179 las ventanas. / Trae tus cobijas. Hace fr\195\173o de noche.",
    ["{label}: (coughing) I'm okay, honey. Just a fever. / Don't come here yet. / I need to lie down."] =
        "{label}: (tosiendo) Estoy bien, cari\195\177o. Solo es fiebre. / No vengas todav\195\173a. / Necesito acostarme.",
    ["{label}: One of them scratched me. It's nothing. / I'm so tired. Call you tomorrow, okay?"] =
        "{label}: Uno de ellos me rasgu\195\177\195\179. No es nada. / Tengo tanto sue\195\177o. Te llamo ma\195\177ana, \194\191s\195\173?",
    ["{label}: I'm burning up, {you}. It's just the flu. / Everybody's got it. / Don't worry about me."] =
        "{label}: Estoy ardiendo en fiebre, {you}. Es solo la gripe. / Todos la tienen. / No te preocupes por m\195\173.",
    ["{label}: Sorry, I fell asleep. What day is it? / ... okay. Okay. I'll call you later."] =
        "{label}: Perd\195\179n, me gan\195\179 el sue\195\177o. \194\191Qu\195\169 d\195\173a es? / ... bueno. Bueno. Te llamo luego.",
    ["{label}: Don't come here. I mean it. / Stay where you are and keep the door locked. / I love you."] =
        "{label}: No vengas aqu\195\173. Lo digo en serio. / Qu\195\169date donde est\195\161s y con la puerta cerrada con llave. / Te quiero.",
    ["{label}: My arm hurts but it's fine. I wrapped it. / Did you eat? / I'm going to rest a little."] =
        "{label}: Me duele el brazo pero est\195\161 bien. Lo vend\195\169. / \194\191Comiste? / Voy a descansar un poco.",
    ["{label}: I can't keep anything down. / The others are staying in the other room. It's better. / Talk tomorrow."] =
        "{label}: No retengo nada. / Los dem\195\161s se quedan en el otro cuarto. Es mejor. / Hablamos ma\195\177ana.",
    ["{label}: (a long breath) Hi, sweetheart. / I'm just tired. I'm so tired. / Tell me something nice."] =
        "{label}: (un respiro largo) Hola, coraz\195\179n. / Solo es cansancio. Mucho cansancio. / Cu\195\169ntame algo bonito.",
    ["{label}: (breathing hard) Don't... don't come here. / Remember the good stuff, okay? / (silence)"] =
        "{label}: (respirando con dificultad) No... no vengas. / Acu\195\169rdate de lo bueno, \194\191s\195\173? / (silencio)",
    ["{label}: {you}. I wanted to hear you. That's all. / Don't come. Promise. / (the line stays open, then nothing)"] =
        "{label}: {you}. Quer\195\173a o\195\173rte. Nada m\195\161s. / No vengas. Prom\195\169temelo. / (la l\195\173nea sigue abierta, luego nada)",
    ["{label}: I'm sitting by the window. It's a pretty night. / You were always my favorite. Don't tell. / (silence)"] =
        "{label}: Estoy junto a la ventana. Es una noche bonita. / Siempre te quise un poquito m\195\161s. No le digas a nadie. / (silencio)",
    ["{label}: Remember the lake? The summer you learned to swim? / Think about that, okay? Not this. / (silence)"] =
        "{label}: \194\191Te acuerdas del lago? \194\191El verano en que aprendiste a nadar? / Piensa en eso, \194\191s\195\173? No en esto. / (silencio)",
    ["{label}: They've got us on a bus. The Army. I don't know where to. / I love you. Stay alive."] =
        "{label}: Nos subieron a un autob\195\186s. El Ej\195\169rcito. No s\195\169 a d\195\179nde. / Te quiero. Sigue con vida.",
    ["{label}: Soldiers came. We're in a truck. They won't say where. / I'll find you. I swear I'll find you."] =
        "{label}: Vinieron unos soldados. Vamos en un cami\195\179n. No dicen a d\195\179nde. / Te voy a encontrar. Te juro que te voy a encontrar.",
    ["{label}: We're out! They took us past the fence. / They wouldn't wait. I'm sorry, {you}. I'm so sorry."] =
        "{label}: \194\161Salimos! Nos llevaron al otro lado de la cerca. / No quisieron esperar. Lo siento, {you}. Lo siento tanto.",
    ["{label}: It's a camp. Cots and a tent. They check everybody. / Stay alive. They'll come back for more."] =
        "{label}: Es un campamento. Catres y una carpa. Revisan a todos. / Sigue con vida. Van a volver por m\195\161s.",
    ["{label}: We're leaving. I left you a note at {place}. / I'm sorry. Find us."] =
        "{label}: Nos vamos. Te dej\195\169 una nota en {place}. / Lo siento. B\195\186scanos.",
    ["{label}: We couldn't wait any longer. There's food at {place}. / We love you. Come find us."] =
        "{label}: No pudimos esperar m\195\161s. Hay comida en {place}. / Te queremos. Ven a buscarnos.",
    ["{label}: I left the key where we always do. At {place}. / We had to go. Please understand."] =
        "{label}: Dej\195\169 la llave donde siempre. En {place}. / Tuvimos que irnos. Por favor entiende.",
    ["{label}: This is goodbye for now. Not forever. / Look for us. Don't stop looking."] =
        "{label}: Esto es un adi\195\179s por ahora. No para siempre. / B\195\186scanos. No dejes de buscar.",
    ["Hi, you've reached {first}. I can't get to the phone. Leave a message. / (beep)"] =
        "Hola, habla {first}. No puedo contestar. Deja un mensaje. / (bip)",
    ["This is {first}. Leave your name and number after the beep. / (beep)"] =
        "Soy {first}. Deja tu nombre y n\195\186mero despu\195\169s del tono. / (bip)",
    ["{first} here. Well, not here. You know what to do. / (beep)"] = "Aqu\195\173 {first}. Bueno, no aqu\195\173. Ya sabes qu\195\169 hacer. / (bip)",
    ["The person you are calling is not available. Please leave a message after the tone. / (beep)"] =
        "La persona a la que llama no est\195\161 disponible. Por favor deje un mensaje despu\195\169s del tono. / (bip)",

    -- Your family texts back (Core/FamilyText)
    ["Hurt where?? Wash it right now. Hot water and soap, and wrap it tight"] =
        "\194\191\194\191D\195\179nde te lastimaste?? L\195\161valo ahora mismo. Agua caliente y jab\195\179n, y v\195\169ndalo bien",
    ["What happened? Is it a bite? Tell me it's not a bite"] = "\194\191Qu\195\169 pas\195\179? \194\191Es una mordida? Dime que no es una mordida",
    ["Breathe. Get somewhere with a door that locks and stay quiet"] =
        "Respira. M\195\169tete en alg\195\186n lugar con una puerta que cierre con llave y no hagas ruido",
    ["I'm right here. Stay away from the windows and keep the lights off"] =
        "Aqu\195\173 estoy. Al\195\169jate de las ventanas y deja las luces apagadas",
    ["Still home. [We're not going anywhere till this calms down|The roads are a mess]"] =
        "Seguimos en casa. [No vamos a ning\195\186n lado hasta que esto se calme|Las carreteras son un desastre]",
    ["Home, with the doors locked. Where else would we be"] = "En casa, con las puertas cerradas con llave. D\195\179nde m\195\161s \195\173bamos a estar",
    ["We're at {place}. Come in daylight, not after dark"] = "Estamos en {place}. Ven de d\195\173a, no de noche",
    ["Still at {place}. Knock and say your name"] = "Seguimos en {place}. Toca y di tu nombre",
    ["Not in the dark. Wait for daylight and take the back roads"] =
        "De noche no. Espera a que amanezca y toma los caminos de atr\195\161s",
    ["Only if it's safe. Don't you dare take the highway"] = "Solo si es seguro. Ni se te ocurra tomar la carretera",
    ["What's wrong? Talk to me"] = "\194\191Qu\195\169 pasa? H\195\161blame",
    ["Not okay how? Are you hurt? Tell me the truth"] = "\194\191C\195\179mo que no est\195\161s bien? \194\191Te lastimaste? Dime la verdad",
    ["We're okay. Scared, but okay"] = "Estamos bien. Con miedo, pero bien",
    ["We're fine for now. Are YOU okay? That's what matters"] = "Estamos bien por ahora. \194\191T\195\154 est\195\161s bien? Eso es lo que importa",
    ["Oh thank God. I've been sick with worry"] = "Gracias a Dios. La preocupaci\195\179n me estaba matando",
    ["Okay. Okay. That's the best thing I've heard all day"] = "Bueno. Bueno. Es lo mejor que he o\195\173do en todo el d\195\173a",
    ["Good. Stay that way. Don't take chances"] = "Qu\195\169 bien. Sigue as\195\173. No te arriesgues",
    ["Love you too. So much"] = "Yo tambi\195\169n te quiero. Much\195\173simo",
    ["Miss you like crazy. We'll be together soon"] = "Te extra\195\177o much\195\173simo. Pronto vamos a estar juntos",
    ["Eat what you've got and fill every pot with water while it still runs"] =
        "Come lo que tengas y llena todas las ollas de agua mientras haya",
    ["There's canned stuff in every house. Don't be proud about it"] = "Hay latas en todas las casas. No es momento de orgullo",
    ["Are you somewhere safe? Lock every door"] = "\194\191Est\195\161s en un lugar seguro? Cierra todas las puertas con llave",
    ["The TV just says stay inside. Nobody knows anything"] = "La tele solo dice que nos quedemos adentro. Nadie sabe nada",
    ["Keep your phone charged. Text me every few hours, okay?"] = "Mant\195\169n el tel\195\169fono cargado. Escr\195\173beme cada tantas horas, \194\191s\195\173?",
    ["We're trying to get the radio working"] = "Estamos tratando de hacer funcionar la radio",
    ["Don't go outside after dark. Please"] = "No salgas de noche. Por favor",
    ["I keep hearing sirens. [It won't stop|All night]"] = "Sigo oyendo sirenas. [No paran|Toda la noche]",
    ["Calls won't go through. Texts are better"] = "Las llamadas no entran. Mejor mensajes",
    ["Did you eat today? Don't lie to me"] = "\194\191Comiste hoy? No me mientas",
    ["We've got water and canned stuff. We're okay for now"] = "Tenemos agua y latas. Estamos bien por ahora",
    ["The neighbors aren't answering their door"] = "Los vecinos no abren la puerta",
    ["Stay off the main roads. They're saying the highway's blocked"] =
        "No vayas por las calles principales. Dicen que la carretera est\195\161 bloqueada",
    ["Fill the tub while the water's still on"] = "Llena la tina mientras todav\195\173a haya agua",
    ["Text me when you wake up. I love you"] = "Escr\195\173beme cuando despiertes. Te quiero",
    ["Is anyone with you? Don't be alone if you can help it"] = "\194\191Hay alguien contigo? Que no est\195\169s sin nadie si se puede",
    ["The power flickered again. [Writing this by candle|Saving the battery]"] =
        "La luz parpade\195\179 otra vez. [Te escribo con una vela|Ahorrando bater\195\173a]",
    ["Please be careful. I can't lose you"] = "Por favor ten cuidado. No te puedo perder",
    ["This is insane. Are you seeing the news?"] = "Esto es una locura. \194\191Est\195\161s viendo las noticias?",
    ["Mom keeps calling me. Text her too ok"] = "Mam\195\161 no deja de llamarme. Escr\195\173bele a ella tambi\195\169n ok",
    ["Stay inside. I mean it. People are losing it out there"] = "Qu\195\169date adentro. En serio. La gente se est\195\161 volviendo loca all\195\161 afuera",
    ["Phone's almost dead. Saving it. Text me later"] = "El tel\195\169fono casi no tiene bater\195\173a. Lo estoy ahorrando. Escr\195\173beme luego",
    ["I saw one up close. Can't stop shaking"] = "Vi uno de cerca. No paro de temblar",
    ["Don't do anything stupid. I need you around"] = "No hagas ninguna estupidez. Te necesito",
    ["Lines are jammed. Texting is the only thing that works"] = "Las l\195\173neas est\195\161n saturadas. Los mensajes son lo \195\186nico que funciona",
    ["Remember when we thought the end of the world would be cool? It isn't"] =
        "\194\191Te acuerdas cuando pens\195\161bamos que el fin del mundo ser\195\173a genial? No lo es",
    ["We're at {place}. Come when it's light"] = "Estamos en {place}. Ven cuando sea de d\195\173a",
    ["Still at {place}. We're okay here. Bring water if you can"] = "Seguimos en {place}. Aqu\195\173 estamos bien. Trae agua si puedes",
    ["{place}. Remember it. Take the back roads"] = "{place}. Acu\195\169rdate. Toma los caminos de atr\195\161s",
    ["Sorry, slept all day. The fever's bad. Don't worry"] = "Perd\195\179n, dorm\195\173 todo el d\195\173a. La fiebre est\195\161 fuerte. No te preocupes",
    ["I'm okay. Just tired. So tired"] = "Estoy bien. Solo cansancio. Mucho cansancio",
    ["Don't come here yet. I don't want you catching this"] = "No vengas todav\195\173a. No quiero que te contagies",
    ["My arm's swollen where it got me. Wrapped it. It's fine"] = "Tengo el brazo hinchado donde me agarr\195\179. Lo vend\195\169. Est\195\161 bien",
    ["Can't keep anything down. Talk tomorrow ok?"] = "No retengo nada. Hablamos ma\195\177ana ok?",

    -- Texting back a dead owner's people (Core/Replies) --------------------------------------------------------
    ["KNOX MOBILE: Message not delivered. The number you are texting can't be reached."] =
        "KNOX MOBILE: Mensaje no entregado. No se puede contactar al n\195\186mero al que escribes.",
    ["{owner}?? Oh thank God. Where are you"] = "\194\191\194\191{owner}?? Gracias a Dios. D\195\179nde est\195\161s",
    ["{owner} is that you? Call me. Please call me"] = "{owner} eres t\195\186? Ll\195\161mame. Por favor ll\195\161mame",
    ["Oh my God. {owner}. Are you ok? Are you hurt?"] = "Dios m\195\173o. {owner}. \194\191Est\195\161s bien? \194\191Te pas\195\179 algo?",
    ["Finally. Where ARE you? Are you safe?"] = "Por fin. \194\191D\195\179nde EST\195\129S? \194\191Est\195\161s a salvo?",
    ["{owner}! We've been texting for days. Where are you"] = "\194\161{owner}! Llevamos d\195\173as mand\195\161ndote mensajes. D\195\179nde est\195\161s",
    ["Is this {owner}? Please say it's you"] = "\194\191Eres {owner}? Por favor dime que eres t\195\186",
    ["Why won't you call. This isn't {owner}, is it."] = "Por qu\195\169 no llamas. No eres {owner}, \194\191verdad?",
    ["Who is this. Why do you have {owner}'s phone."] = "Qui\195\169n eres. Por qu\195\169 tienes el tel\195\169fono de {owner}.",
    ["Please just tell me. Is {owner} alive?"] = "Por favor solo dime. \194\191{owner} sigue con vida?",
    ["You're not {owner}. {owner} never writes like that."] = "T\195\186 no eres {owner}. {owner} nunca escribe as\195\173.",
    ["I need you to tell me the truth. Where did you find this phone."] =
        "Necesito que me digas la verdad. D\195\179nde encontraste este tel\195\169fono.",
    ["Ok. Thank you for telling me. I think I knew."] = "Ok. Gracias por dec\195\173rmelo. Creo que ya lo sab\195\173a.",
    ["I'm not going to ask how. Please don't tell me how."] = "No voy a preguntar c\195\179mo. Por favor no me digas c\195\179mo.",
    ["Thank you for keeping it on. I needed to know."] = "Gracias por dejarlo encendido. Necesitaba saberlo.",
    ["Ok. Ok. I'm going to sit down for a while."] = "Ok. Ok. Me voy a sentar un rato.",
    ["I knew when the texts stopped going through. Thank you for being honest."] =
        "Lo supe cuando los mensajes dejaron de llegar. Gracias por tu honestidad.",
    ["Are you still there?"] = "\194\191Sigues ah\195\173?",
    ["Keep the phone charged if you can. I like seeing it go through."] =
        "Mant\195\169n el tel\195\169fono cargado si puedes. Me gusta ver que los mensajes llegan.",
    ["Tell me something about where you are. Anything."] = "Cu\195\169ntame algo de donde est\195\161s. Lo que sea.",
    ["Still here. Still breathing. You?"] = "Sigo aqu\195\173. Sigo respirando. \194\191Y t\195\186?",
    ["I read the old messages every night."] = "Leo los mensajes viejos todas las noches.",
    ["Be careful out there. I mean it."] = "Cu\195\173date all\195\161 afuera. En serio.",
    ["Did you find anything of {owner}'s? You don't have to answer."] = "\194\191Encontraste algo de {owner}? No tienes que contestar.",
    ["{owner}? Is that you? Nobody's heard from anyone at work."] = "\194\191{owner}? \194\191Eres t\195\186? Nadie sabe nada de nadie del trabajo.",
    ["{owner}, if you get this, don't come in. There's nothing left to come in to."] =
        "{owner}, si te llega esto, no vengas. Ya no queda nada a qu\195\169 venir.",
    ["Who is this."] = "Qui\195\169n eres.",
    ["That's not {owner}."] = "T\195\186 no eres {owner}.",
    ["Who's on {owner}'s phone."] = "Qui\195\169n tiene el tel\195\169fono de {owner}.",
    ["Where'd you get that phone."] = "De d\195\179nde sacaste ese tel\195\169fono.",
    ["That's {owner}'s phone. Where'd you get it."] = "Ese es el tel\195\169fono de {owner}. De d\195\179nde lo sacaste.",
    ["You were there when it happened?"] = "\194\191Estabas ah\195\173 cuando pas\195\179?",
    ["Keep it. We know what it sounds like when it rings."] = "Qu\195\169datelo. Sabemos c\195\179mo suena cuando timbra.",
    ["We'll find you."] = "Te vamos a encontrar.",
    ["Don't text this number again."] = "No vuelvas a escribir a este n\195\186mero.",
    ["We left a bag at {place} on the way out. Take it. Somebody should have it."] =
        "Dejamos una bolsa en {place} al salir. Ll\195\169vatela. Alguien deber\195\173a aprovecharla.",
    ["There's a bag at {place}. We couldn't carry it. It's yours."] = "Hay una bolsa en {place}. No pudimos cargarla. Es tuya.",
    ["If you're near {place}, we hid a bag there. Take it. Don't be a hero about it."] =
        "Si est\195\161s cerca de {place}, escondimos una bolsa ah\195\173. Ll\195\169vatela. Sin hero\195\173smos.",
    ["Our house was {home}. If you ever pass it, would you leave the phone there? It should be home."] =
        "Nuestra casa era {home}. Si alguna vez pasas por ah\195\173, \194\191dejar\195\173as el tel\195\169fono? Deber\195\173a estar en casa.",
    ["{owner} lived at {home}. Leave the phone there if you can. I'd like to think of it there."] =
        "{owner} viv\195\173a en {home}. Deja el tel\195\169fono ah\195\173 si puedes. Me gustar\195\173a pensar que est\195\161 ah\195\173.",
    ["If you're ever by {home}, that was ours. Put the phone inside. Please."] =
        "Si alguna vez pasas por {home}, era nuestra. Deja el tel\195\169fono adentro. Por favor.",
    ["One thing. {home}. That's home. If you're near it, take the phone back for me."] =
        "Una cosa. {home}. Esa es nuestra casa. Si est\195\161s cerca, lleva el tel\195\169fono de vuelta por m\195\173.",

    -- Wrong numbers and forwarded rumors (Core/Strangers) ------------------------------------------------------
    ["Is this Carl? Tell Carl the truck is at the quarry. He'll know."] =
        "\194\191Eres Carl? Dile a Carl que la camioneta est\195\161 en la cantera. \195\137l sabr\195\161.",
    ["Mama it's Tisha. This is Darnell's phone. Mine died. Where are you"] =
        "Mami soy Tisha. Este es el tel\195\169fono de Darnell. El m\195\173o se muri\195\179. D\195\179nde est\195\161s",
    ["Did you get the generator going? It's Bobby. Call me"] = "\194\191Pudiste arrancar el generador? Soy Bobby. Ll\195\161mame",
    ["who is this. you called this number twice last night"] = "qui\195\169n es. llamaste a este n\195\186mero dos veces anoche",
    ["Sorry wrong number. If you're near Riverside don't take 31W."] =
        "Perd\195\179n, n\195\186mero equivocado. Si est\195\161s cerca de Riverside no tomes la 31W.",
    ["Dad? Is this still your number?"] = "\194\191Pap\195\161? \194\191Este sigue siendo tu n\195\186mero?",
    ["This is for Pastor Jim. We have six at the house now. Can you take more?"] =
        "Esto es para el pastor Jim. Ya somos seis en la casa. \194\191Puedes recibir a m\195\161s?",
    ["Rachel I'm at your mom's. Nobody's here. The door was open."] =
        "Rachel estoy en casa de tu mam\195\161. No hay nadie. La puerta estaba abierta.",
    ["hey is this the guy with the boat"] = "oye eres el del bote",
    ["Marcy said you have insulin. I can trade batteries. Please."] = "Marcy dijo que tienes insulina. Te cambio pilas. Por favor.",
    ["Kevin pick up your phone. KEVIN."] = "Kevin contesta el tel\195\169fono. KEVIN.",
    ["Stop texting me. I don't know you. I don't know where your sister is."] =
        "Deja de mandarme mensajes. No te conozco. No s\195\169 d\195\179nde est\195\161 tu hermana.",
    ["If anybody gets this. Two adults, one kid, Lime St. We're ok for now."] =
        "Si alguien recibe esto. Dos adultos, un ni\195\177o, Lime St. Estamos bien por ahora.",
    ["is this 555-0190? the radio said to text this number to get on the list"] =
        "es el 555-0190? la radio dijo que mand\195\161ramos mensaje a este n\195\186mero para entrar a la lista",
    ["Wrong number probably. But hi. It's nice to send a text to somebody."] =
        "N\195\186mero equivocado seguro. Pero hola. Se siente bien mandarle un mensaje a alguien.",
    ["Tell Ray I'm sorry about the truck"] = "Dile a Ray que perd\195\179n por lo de la camioneta",
    ["Who has Dennis's phone? This is his brother."] = "\194\191Qui\195\169n tiene el tel\195\169fono de Dennis? Soy su hermano.",
    ["Uncle Pete it's me, we made it to Louisville. Don't come. The bridge is closed"] =
        "T\195\173o Pete soy yo, llegamos a Louisville. No vengas. El puente est\195\161 cerrado",
    ["Did the army come by your street yet"] = "Ya pas\195\179 el ej\195\169rcito por tu calle",
    ["This is the Knox Mobile store on Main. We're closed. Don't come in for your phone."] =
        "Habla la tienda Knox Mobile de Main. Estamos cerrados. No venga por su tel\195\169fono.",
    ["Grandma if you get this the pills are in the blue bag"] = "Abuela si te llega esto las pastillas est\195\161n en la bolsa azul",
    ["it's Shawna. new number. old phone got wet. tell everybody"] =
        "soy Shawna. n\195\186mero nuevo. el otro tel\195\169fono se moj\195\179. av\195\173sales a todos",
    ["Is this the number for the shelter at the school?"] = "\194\191Es el n\195\186mero del refugio de la escuela?",
    ["We're leaving tonight. If you want to come, be at the church at 6."] =
        "Nos vamos esta noche. Si quieres venir, estate en la iglesia a las 6.",
    ["FWD: "] = "RV: ",
    ["FWD FWD: "] = "RV RV: ",
    ["pass it on: "] = "p\195\161salo: ",
    ["got this from a friend: "] = "me lo mand\195\179 un amigo: ",

    -- An A-Life crew's phones (Core/FactionChatter, Data/WireLines) --------------------------------------------
    ["Patrol leaves at [dawn|first light|dusk]. {mate}, you're on point"] =
        "La patrulla sale [al amanecer|con la primera luz|al atardecer]. {mate}, t\195\186 vas adelante",
    ["Supply run to the [pharmacy|gas station|IGA] tomorrow. Bring every bag you have"] =
        "Salida por provisiones [a la farmacia|a la gasolinera|al IGA] ma\195\177ana. Traigan todas las bolsas que tengan",
    ["Saw [three|a few|a lot] of them by the [creek|tracks|highway]. Stay off that road"] =
        "Vi a [tres|unos cuantos|muchos] de ellos por [el arroyo|las v\195\173as|la carretera]. No usen ese camino",
    ["{mate} has watch tonight. Nobody else goes past the fence"] = "{mate} hace guardia esta noche. Nadie m\195\161s pasa la cerca",
    ["Somebody's been in the stash. Count everything"] = "Alguien se meti\195\179 al escondite. Cuenten todo",
    ["Strangers on the west road. Armed. Don't start anything"] = "Desconocidos en el camino del oeste. Armados. No empiecen nada",
    ["Trade meet at the [bridge|church|old school] at noon. Ammo, not cash"] =
        "Trueque en [el puente|la iglesia|la escuela vieja] al mediod\195\173a. Munici\195\179n, no dinero",
    ["{mate2} got scratched. Says it's nothing. Keep an eye on them"] =
        "{mate2} tiene un rasgu\195\177o. Dice que no es nada. No le quiten el ojo",
    ["Generator stays off after dark. They hear it"] = "El generador se queda apagado de noche. Lo oyen",
    ["Two new faces asking to join. We vote tonight"] = "Dos caras nuevas quieren unirse. Votamos esta noche",
    ["Water's low. Whoever's near the creek, fill the jugs"] = "Queda poca agua. Quien est\195\169 cerca del arroyo, llene los garrafones",
    ["Radio's dead again. Use these phones while the towers last"] =
        "La radio muri\195\179 otra vez. Usen estos tel\195\169fonos mientras duren las antenas",
    ["Nobody goes out alone. I mean it"] = "Nadie sale sin compa\195\177\195\173a. En serio",
    ["Found a car with half a tank on Main. {mate} is siphoning it"] =
        "Encontramos un auto con medio tanque en Main. {mate} le est\195\161 sacando la gasolina",
    ["The house past the creek has lights at night. Somebody's living there"] =
        "La casa pasando el arroyo tiene luces de noche. Alguien vive ah\195\173",
    ["If anybody sees a [red|white] pickup, that's not us. Hide"] =
        "Si alguien ve una camioneta [roja|blanca], no somos nosotros. Esc\195\179ndanse",
    ["We're moving the stash tomorrow. Don't ask where yet"] = "Ma\195\177ana movemos el escondite. No pregunten ad\195\179nde todav\195\173a",
    ["Good haul today. Canned peaches. Don't eat them all, {mate}"] =
        "Buen bot\195\173n hoy. Duraznos en lata. No te los comas todos, {mate}",
    ["Fire on the ridge last night. Not ours"] = "Fuego en la loma anoche. No era nuestro",
    ["Boards on every downstairs window by tonight"] = "Tablas en todas las ventanas de abajo para esta noche",
    ["{mate} found a dog. We're keeping it apparently"] = "{mate} encontr\195\179 un perro. Al parecer nos lo quedamos",
    ["Somebody left the gate open. Again"] = "Alguien dej\195\179 el port\195\179n abierto. Otra vez",
    ["Heard engines on the highway. Army or worse. Stay low"] = "Se oyen motores en la carretera. El ej\195\169rcito o algo peor. Ag\195\161chense",
    ["Meeting at the fire after dark. Everybody"] = "Reuni\195\179n junto al fuego al anochecer. Todos",
    ["{owner}, where are you? You were supposed to be back by dark"] =
        "{owner}, \194\191d\195\179nde est\195\161s? Ten\195\173as que volver antes de que oscureciera",
    ["Anybody seen {owner}?"] = "\194\191Alguien ha visto a {owner}?",
    ["{owner} went out [this morning|before noon] and didn't come back"] = "{owner} sali\195\179 [esta ma\195\177ana|antes del mediod\195\173a] y no volvi\195\179",
    ["{mate}, take {owner}'s watch tonight"] = "{mate}, cubre la guardia de {owner} esta noche",
    ["Don't go looking for {owner} alone"] = "Que nadie vaya a buscar a {owner} sin compa\195\177\195\173a",
    ["If {owner} is out there, [the gate's unlocked|we left the porch light on]"] =
        "Si {owner} anda por ah\195\173, [el port\195\179n est\195\161 abierto|dejamos la luz del porche encendida]",
    ["We'll go out for {owner} at first light"] = "Saldremos a buscar a {owner} con la primera luz",
    ["Stop texting {owner}. Please"] = "Dejen de escribirle a {owner}. Por favor",
    ["u on watch tonight or me"] = "te toca guardia hoy o a mi",
    ["bring the good flashlight"] = "trae la linterna buena",
    ["dont tell the others about the peaches"] = "no les digas a los dem\195\161s de los duraznos",
    ["meet me by the fence after"] = "te veo junto a la cerca despu\195\169s",
    ["you see that pickup earlier?"] = "viste esa camioneta hace rato?",
    ["save me a spot by the fire"] = "ap\195\161rtame un lugar junto al fuego",
    ["my feet are killing me. trade boots?"] = "me matan los pies. cambiamos botas?",
    ["we good after this morning?"] = "estamos bien despu\195\169s de lo de esta ma\195\177ana?",
    ["come back. we'll figure it out"] = "regresa. ya veremos c\195\179mo",
    ["they're saying you're gone. tell me they're wrong"] = "dicen que ya no est\195\161s. dime que se equivocan",
    ["i kept your stuff"] = "guard\195\169 tus cosas",
    ["answer me"] = "cont\195\169stame",
    ["i'm sorry about what i said"] = "perd\195\179n por lo que dije",
    ["Out for supplies near {town}."] = "Saliendo por provisiones cerca de {town}.",
    ["Hitting houses by {town}. Back before dark."] = "Revisando casas por {town}. Vuelvo antes de que oscurezca.",
    ["Supply run, {town}. Keep the radio on."] = "Salida por provisiones, {town}. Dejen la radio prendida.",
    ["Going through a street by {town}. Slim pickings."] = "Revisando una calle por {town}. No hay mucho.",
    ["Boarding up the windows here."] = "Tapando las ventanas aqu\195\173.",
    ["Nailing up the back. Need more boards."] = "Clavando la parte de atr\195\161s. Faltan tablas.",
    ["Doing the doors now. Bring nails if you've got them."] = "Ahora las puertas. Traigan clavos si tienen.",
    ["Watching the road out of {town}."] = "Vigilando la salida de {town}.",
    ["Quiet out here."] = "Todo tranquilo aqu\195\173.",
    ["On watch. Nothing moving yet."] = "De guardia. Nada se mueve todav\195\173a.",
    ["Eyes on the road by {town}."] = "Vigilando el camino por {town}.",
    ["Too many of them by {town}. Going around."] = "Demasiados por {town}. Voy a rodear.",
    ["Got company. Moving."] = "Tengo compa\195\177\195\173a. Me muevo.",
    ["Whole crowd of them near {town}. Stay clear."] = "Una multitud de ellos cerca de {town}. Mant\195\169nganse lejos.",
    ["Taking five."] = "Descansando cinco.",
    ["Need a breather."] = "Necesito un respiro.",
    ["Sitting down for a minute. Feet are done."] = "Me siento un minuto. Ya no doy m\195\161s de los pies.",
    ["Back with a bag. Somebody count it."] = "De vuelta con una bolsa. Que alguien la cuente.",
    ["Dropped the haul at the house."] = "Dej\195\169 el bot\195\173n en la casa.",
    ["Brought back what I could carry."] = "Traje lo que pude cargar.",
    ["Made it back."] = "Ya volv\195\173.",
    ["I'm in. Door's shut."] = "Ya entr\195\169. Puerta cerrada.",
    ["Home. Somebody put the coffee on."] = "En casa. Que alguien ponga el caf\195\169.",
    ["Anybody on? Check in."] = "\194\191Alguien en l\195\173nea? Rep\195\179rtense.",
    ["Roll call. Answer when you can."] = "Pasando lista. Contesten cuando puedan.",
    ["Everybody check in before dark."] = "Todos rep\195\179rtense antes de que oscurezca.",
    ["{mate} got hurt. Patching them up."] = "{mate} se lastim\195\179. Estoy curando la herida.",
    ["Need the med bag. {mate}'s bleeding."] = "Necesito el botiqu\195\173n. {mate} est\195\161 sangrando.",
    ["Stopped somebody on the road by {town}. They're handing it over."] =
        "Paramos a alguien en el camino por {town}. Est\195\161 entregando todo.",
    ["Got a stranger by {town}. Easy, nobody's shooting."] = "Tenemos a un desconocido por {town}. Tranquilos, nadie dispara.",
    ["Standoff by {town}. Nobody move yet."] = "Enfrentamiento por {town}. Nadie se mueva todav\195\173a.",
    ["Holding. They haven't backed off."] = "Aguantando. No han retrocedido.",
    ["Got a fire going."] = "Ya prend\195\173 una fogata.",
    ["Warming up a minute."] = "Calent\195\161ndome un minuto.",
    ["Anybody heard from {who}?"] = "\194\191Alguien sabe algo de {who}?",
    ["{who} isn't answering."] = "{who} no contesta.",
    ["{who}, check in."] = "{who}, rep\195\179rtate.",
    ["Still nothing from {who}."] = "Nada todav\195\173a de {who}.",
    ["Everybody in. We go for the place near {town} tonight."] = "Todos adentro. Esta noche vamos por el lugar cerca de {town}.",
    ["Tonight. The place by {town}. Bring everything."] = "Esta noche. El lugar por {town}. Traigan todo.",
    ["We hit {town} after dark. Be at the house by then."] = "Caemos sobre {town} al anochecer. Est\195\169n en la casa para entonces.",
    ["Whoever has {owner}'s phone, we know."] = "Quien tenga el tel\195\169fono de {owner}: lo sabemos.",
    ["{owner}'s phone is still on. Funny, that."] = "El tel\195\169fono de {owner} sigue encendido. Qu\195\169 curioso.",

    -- Numbers that answer with a recording (Core/Recordings) ---------------------------------------------------
    ["Spiffo's"] = "Spiffo's",
    ["Muldraugh Hardware"] = "Ferreter\195\173a Muldraugh",
    ["the Muldraugh pharmacy"] = "la farmacia de Muldraugh",
    ["First Baptist Church of Muldraugh"] = "Primera Iglesia Bautista de Muldraugh",
    ["the Meade County Sheriff, Muldraugh office"] = "la oficina del sheriff del condado de Meade en Muldraugh",
    ["West Point Hardware"] = "Ferreter\195\173a West Point",
    ["Spiffo's West Point"] = "Spiffo's West Point",
    ["West Point Elementary"] = "Primaria West Point",
    ["the Riverside pharmacy"] = "la farmacia de Riverside",
    ["Riverside Methodist Church"] = "Iglesia Metodista de Riverside",
    ["the Riverside Gas-2-Go"] = "el Gas-2-Go de Riverside",
    ["the Rosewood Sheriff's station"] = "la estaci\195\179n del sheriff de Rosewood",
    ["Rosewood Elementary"] = "Primaria Rosewood",
    ["Rosewood Hardware and Feed"] = "Ferreter\195\173a y Forrajes Rosewood",
    ["March Ridge Community Church"] = "Iglesia Comunitaria de March Ridge",
    ["the March Ridge Fossoil"] = "el Fossoil de March Ridge",
    ["Thanks for calling {name} in {town}! / We're open ten to ten, seven days a week. / Leave a message and we'll call you right back."] =
        "\194\161Gracias por llamar a {name} en {town}! / Abrimos de diez a diez, los siete d\195\173as de la semana. / Deje un mensaje y le devolvemos la llamada.",
    ["You've reached {name}. / Our hours are nine to seven. For a refill, leave your name and prescription number after the tone."] =
        "Se comunic\195\179 con {name}. / Nuestro horario es de nueve a siete. Para resurtir una receta, deje su nombre y n\195\186mero de receta despu\195\169s del tono.",
    ["Thank you for calling {name}. / Sunday service is at ten. / Leave a message and the pastor will call you back."] =
        "Gracias por llamar a {name}. / El servicio del domingo es a las diez. / Deje un mensaje y el pastor le devolver\195\161 la llamada.",
    ["You've reached {name}. / If this is an emergency, hang up and dial nine-one-one. / Otherwise leave a message."] =
        "Se comunic\195\179 con {name}. / Si es una emergencia, cuelgue y marque nueve-uno-uno. / Si no, deje un mensaje.",
    ["You've reached {name}. / School is out for the summer. The office is open Tuesdays and Thursdays."] =
        "Se comunic\195\179 con {name}. / La escuela est\195\161 de vacaciones de verano. La oficina abre martes y jueves.",
    ["{name}. We're open eight to six, closed Sundays. / Leave a message."] =
        "{name}. Abrimos de ocho a seis, cerramos los domingos. / Deje un mensaje.",
    ["{name}. We're open twenty-four hours. / Leave a message for the manager."] =
        "{name}. Abrimos las veinticuatro horas. / Deje un mensaje para el gerente.",
    ["You've reached {name}. / Because of the emergency we are closed until further notice. / Please don't come by. Stay safe."] =
        "Se comunic\195\179 con {name}. / Por la emergencia estamos cerrados hasta nuevo aviso. / Por favor no venga. Cu\195\173dese.",
    ["This is {name}. / We are out of antibiotics and fever reducers. / If you are sick, do not come to the pharmacy. Stay home."] =
        "Habla {name}. / Ya no tenemos antibi\195\179ticos ni medicinas para la fiebre. / Si est\195\161 enfermo, no venga a la farmacia. Qu\195\169dese en casa.",
    ["This is {name}. / The fellowship hall is open to anyone who needs somewhere to go. / Come to the side door and knock. We'll let you in."] =
        "Habla {name}. / El sal\195\179n comunitario est\195\161 abierto para quien no tenga ad\195\179nde ir. / Toque en la puerta lateral. Le abriremos.",
    ["You've reached {name}. / Deputies cannot respond to calls that are not emergencies. / Stay inside and keep your doors locked."] =
        "Se comunic\195\179 con {name}. / Los alguaciles no pueden atender llamadas que no sean emergencias. / Qu\195\169dese adentro y con las puertas cerradas con llave.",
    ["This is {name}. / The building is being used by the county. / Please do not come to the school. Please."] =
        "Habla {name}. / El condado est\195\161 usando el edificio. / Por favor no venga a la escuela. Por favor.",
    ["{name}. / We're out of plywood, nails and generators. / We're closing early until this is over."] =
        "{name}. / Se nos acabaron el contrachapado, los clavos y los generadores. / Cerramos temprano hasta que esto pase.",
    ["{name}. / No gas until the truck comes. We don't know when the truck comes."] =
        "{name}. / No hay gasolina hasta que llegue el cami\195\179n. No sabemos cu\195\161ndo llega el cami\195\179n.",
    ["Nine-one-one, please hold. / All of our dispatchers are on other calls. / Please stay on the line. Do not hang up."] =
        "Nueve-uno-uno, por favor espere. / Todos nuestros operadores est\195\161n atendiendo otras llamadas. / Por favor no se retire. No cuelgue.",
    ["You have reached Knox County Emergency Communications. / Because of the number of calls, units cannot be sent to every address. / Stay inside. Lock your doors. Do not go near anyone who is sick."] =
        "Se comunic\195\179 con Comunicaciones de Emergencia del Condado de Knox. / Por la cantidad de llamadas, no se pueden enviar unidades a todos los domicilios. / Qu\195\169dese adentro. Cierre sus puertas con llave. No se acerque a nadie que est\195\169 enfermo.",
    ["This is a recorded message from the Kentucky Division of Emergency Management. / Emergency services in the Knox County area are suspended. / Shelter in place. Listen to the Emergency Broadcast System for instructions."] =
        "Este es un mensaje grabado de la Divisi\195\179n de Manejo de Emergencias de Kentucky. / Los servicios de emergencia en el \195\161rea del condado de Knox est\195\161n suspendidos. / Resgu\195\161rdese donde est\195\161. Escuche el Sistema de Transmisi\195\179n de Emergencia para recibir instrucciones.",
    ["Thank you for calling the Kentucky public information line. / If someone in your home has a fever or has been bitten, keep them in a separate room. / Do not travel. Checkpoints are in place on 31W and the interstate."] =
        "Gracias por llamar a la l\195\173nea de informaci\195\179n p\195\186blica de Kentucky. / Si alguien en su casa tiene fiebre o fue mordido, mant\195\169ngalo en un cuarto aparte. / No viaje. Hay retenes en la 31W y en la interestatal.",
    ["This is the Kentucky public information line. / The Knox County exclusion zone is closed. No one will be allowed to leave. / Do not approach the fence. This message will be updated."] =
        "Esta es la l\195\173nea de informaci\195\179n p\195\186blica de Kentucky. / La zona de exclusi\195\179n del condado de Knox est\195\161 cerrada. No se permitir\195\161 salir a nadie. / No se acerque a la cerca. Este mensaje se actualizar\195\161.",
    ["Kentucky info line"] = "L\195\173nea de informaci\195\179n de Kentucky",
    ["Directory assistance is not available at this time. / Please try your call again later."] =
        "El servicio de informaci\195\179n no est\195\161 disponible en este momento. / Por favor intente su llamada m\195\161s tarde.",
    ["Directory assistance. What city, please?"] = "Informaci\195\179n. \194\191Qu\195\169 ciudad, por favor?",
    ["{town}. One moment."] = "{town}. Un momento.",
    ["The state information line is {number}."] = "La l\195\173nea de informaci\195\179n del estado es el {number}.",
    ["The mailbox you have reached is full."] = "El buz\195\179n al que llam\195\179 est\195\161 lleno.",

    -- PIN clues (Core/Clues): %1 the code, %2 the owner's first name -------------------------------------------
    ["phone %1"] = "tel\195\169fono %1",
    ["new phone code: %1"] = "c\195\179digo nuevo del tel\195\169fono: %1",
    ["PIN %1 - don't lose this one"] = "PIN %1 - no lo pierdas",
    ["cell %1 (NOT the bank card)"] = "celular %1 (NO es el de la tarjeta del banco)",
    ["code for the phone is %1, same as the garage"] = "el c\195\179digo del tel\195\169fono es %1, igual que el del garaje",
    ["%1 phone. remember it this time"] = "%1 tel\195\169fono. acu\195\169rdate esta vez",
    ["phone code = my birthday (month, day)"] = "c\195\179digo del tel\195\169fono = mi cumplea\195\177os (mes, d\195\173a)",
    ["PIN is my bday. month then day"] = "el PIN es mi cumple. mes y luego d\195\173a",
    ["%2 - your new phone code is %1. Write it somewhere that ISN'T the fridge."] =
        "%2 - tu c\195\179digo nuevo del tel\195\169fono es %1. An\195\179talo en alg\195\186n lugar que NO sea el refri.",
    ["%2's cell: %1"] = "celular de %2: %1",
    ["phone PIN %1 (don't tell your brother)"] = "PIN del tel\195\169fono %1 (no le digas a tu hermano)",
    ["%2, the code for the phone is %1. Love you."] = "%2, el c\195\179digo del tel\195\169fono es %1. Te quiero.",
    ["cell code %1 - same as the alarm"] = "c\195\179digo del celular %1 - igual que la alarma",
    ["new phone - %1"] = "tel\195\169fono nuevo - %1",
    ["cell PIN %1 - leave this in the glove box"] = "PIN del celular %1 - deja esto en la guantera",
    ["%2's phone code %1"] = "c\195\179digo del tel\195\169fono de %2: %1",
    ["A strip of masking tape on the back, in marker: %1"] = "Una tira de cinta adhesiva atr\195\161s, escrita con marcador: %1",
    ["Scratched into the battery cover: %1"] = "Rayado en la tapa de la bater\195\173a: %1",
    ["A label on the back: PIN %1"] = "Una etiqueta atr\195\161s: PIN %1",
    ["Written on the back in nail polish: %1"] = "Escrito atr\195\161s con esmalte de u\195\177as: %1",
    ["Hon"] = "Cari\195\177o",
}
