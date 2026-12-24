import 'study_catalog.dart';

enum StudyPlate {
  body('cuerpo'),
  skeleton('esqueleto'),
  organs('organos'),
  teethFront('dientes_frente'),
  teethSide('dientes_lateral'),
  gynecoFront('gineco_frente'),
  gynecoSide('gineco_lateral');

  const StudyPlate(this.slug);

  final String slug;

  static StudyPlate? tryParse(String raw) {
    for (final plate in values) {
      if (plate.slug == raw) return plate;
    }
    return null;
  }
}

class StudyGuideLine {
  const StudyGuideLine(this.name, this.line);

  final String name;
  final String line;
}

abstract final class StudyPlates {
  static String asset(StudyAnimal animal, StudyPlate plate) {
    return 'assets/estudio/${animal.slug}_${plate.slug}.png';
  }

  static bool available(StudyAnimal animal, StudyPlate plate) {
    if (animal == StudyAnimal.bull) {
      return plate != StudyPlate.gynecoFront && plate != StudyPlate.gynecoSide;
    }
    return true;
  }

  static List<StudyPlate> forAnimal(StudyAnimal animal) {
    return [
      for (final plate in StudyPlate.values)
        if (available(animal, plate)) plate,
    ];
  }

  static List<StudyGuideLine> guide(StudyAnimal animal, StudyPlate plate) {
    return switch (plate) {
      StudyPlate.body => _body[animal]!,
      StudyPlate.skeleton => _skeleton[animal]!,
      StudyPlate.organs => _organs[animal]!,
      StudyPlate.teethFront || StudyPlate.teethSide => _teeth[animal]!,
      StudyPlate.gynecoFront || StudyPlate.gynecoSide => _gyneco[animal]!,
    };
  }
}

const _body = <StudyAnimal, List<StudyGuideLine>>{
  StudyAnimal.horse: [
    StudyGuideLine('Cabeza', 'Cráneo largo de herbívoro, de perfil.'),
    StudyGuideLine('Tronco', 'Tórax profundo y abdomen de gran volumen.'),
    StudyGuideLine('Casco', 'Un solo dedo apoya todo el peso del miembro.'),
    StudyGuideLine('Cola', 'Crin sobre vértebras caudales.'),
  ],
  StudyAnimal.dog: [
    StudyGuideLine('Hocico', 'Cara de carnívoro doméstico, no de felino.'),
    StudyGuideLine(
      'Miembro torácico',
      'La pata gira porque radio y ulna están separados.',
    ),
    StudyGuideLine(
      'Tronco',
      'Cuerpo de carnívoro, más corto que el del caballo.',
    ),
    StudyGuideLine('Cola', 'Cola corta, sin la longitud del gato.'),
  ],
  StudyAnimal.cat: [
    StudyGuideLine('Gato doméstico', 'Felino pequeño de casa, no un tigre.'),
    StudyGuideLine('Cola', 'Larga y flexible.'),
    StudyGuideLine('Miembro', 'Zancada corta de un felino que salta en casa.'),
    StudyGuideLine(
      'Cabeza',
      'Cráneo redondeado, caninos de gato, no de gran felino.',
    ),
  ],
  StudyAnimal.rabbit: [
    StudyGuideLine('Orejas', 'Largas y móviles.'),
    StudyGuideLine(
      'Miembro posterior',
      'Pata trasera mucho más larga que la delantera.',
    ),
    StudyGuideLine('Incisivos', 'Dientes de roedor que no dejan de crecer.'),
    StudyGuideLine('Cuerpo', 'Tronco compacto de herbívoro doméstico.'),
  ],
  StudyAnimal.turtle: [
    StudyGuideLine('Caparazón', 'Espaldar alto de tortuga terrestre.'),
    StudyGuideLine('Patas', 'Miembros con garras, sin membrana de pantano.'),
    StudyGuideLine(
      'Cabeza',
      'Sale y entra; el cráneo no tiene fenestras temporales.',
    ),
    StudyGuideLine('Cola', 'Corta, detrás del caparazón.'),
  ],
  StudyAnimal.caiman: [
    StudyGuideLine('Hocico', 'Cráneo alargado de caimán, no de lagarto.'),
    StudyGuideLine('Dorso', 'Osteodermos forman la armadura.'),
    StudyGuideLine('Miembros', 'Patas cortas a los lados del tronco.'),
    StudyGuideLine('Cola', 'Larga y alta, el motor en el agua.'),
  ],
  StudyAnimal.parrot: [
    StudyGuideLine(
      'Pico',
      'Curvo y ganchudo, para abrir alimento. No es un pico de pato.',
    ),
    StudyGuideLine(
      'Pata',
      'Cigodáctila: dos dedos adelante y dos atrás, para trepar.',
    ),
    StudyGuideLine('Ala', 'Pluma de vuelo sobre un ala de ave.'),
    StudyGuideLine('Cola', 'Plumas largas de loro, no la cola corta del pato.'),
  ],
  StudyAnimal.duck: [
    StudyGuideLine(
      'Pico',
      'Ancho y plano, de filtrador. No es el pico curvo del loro.',
    ),
    StudyGuideLine('Membrana', 'Pata palmeada, con piel entre los dedos.'),
    StudyGuideLine('Cuerpo', 'Ave acuática, de perfil bajo.'),
    StudyGuideLine('Cola', 'Corta, detrás del cuerpo.'),
  ],
  StudyAnimal.tiger: [
    StudyGuideLine(
      'Cabeza',
      'Cráneo grande de felino mayor, no de gato doméstico.',
    ),
    StudyGuideLine('Cuerpo', 'Tronco y miembros a la escala del salto.'),
    StudyGuideLine('Cola', 'Larga, usada al equilibrar el salto.'),
    StudyGuideLine('Pelaje', 'Rayas de tigre sobre un felino grande.'),
  ],
  StudyAnimal.cow: [
    StudyGuideLine(
      'Ubre',
      'Glándula mamaria entre las patas traseras. El toro no la tiene.',
    ),
    StudyGuideLine('Tronco', 'Abdomen amplio de rumiante de granja.'),
    StudyGuideLine('Patas', 'Cuatro patas. El apoyo es en dos dedos.'),
    StudyGuideLine('Cabeza', 'Perfil de vaca, con hocico de herbívoro.'),
  ],
  StudyAnimal.bull: [
    StudyGuideLine('Toro', 'Macho bovino de granja. No tiene ubre.'),
    StudyGuideLine('Cuello', 'Más grueso y corto que el de la vaca.'),
    StudyGuideLine(
      'Tronco',
      'Abdomen de rumiante, de la misma especie que la vaca.',
    ),
    StudyGuideLine('Patas', 'Cuatro patas que apoyan dos dedos.'),
  ],
  StudyAnimal.sheep: [
    StudyGuideLine(
      'Lana',
      'Vellón que cubre el tronco. No es el pelo corto de la vaca.',
    ),
    StudyGuideLine('Cuerpo', 'Rumiante pequeño de granja.'),
    StudyGuideLine(
      'Ubre',
      'La hembra tiene ubre, más pequeña que la de la vaca.',
    ),
    StudyGuideLine('Patas', 'Cuatro patas. Cada una apoya dos dedos.'),
  ],
  StudyAnimal.monkey: [
    StudyGuideLine('Mono', 'Primate con cola. No es un humano.'),
    StudyGuideLine('Cola', 'Sale del tronco y se ve por detrás.'),
    StudyGuideLine('Manos', 'Cinco dedos en cada mano.'),
    StudyGuideLine('Pies', 'Cinco dedos en cada pie.'),
  ],
  StudyAnimal.pig: [
    StudyGuideLine(
      'Hocico',
      'Disco del hocico, para hozar. No es un rumiante.',
    ),
    StudyGuideLine('Cuerpo', 'Tronco de cerdo doméstico de granja.'),
    StudyGuideLine('Patas', 'Cuatro patas.'),
    StudyGuideLine('Cola', 'Corta, sobre el anca.'),
  ],
  StudyAnimal.goat: [
    StudyGuideLine('Chiva', 'Cabra doméstica. No es una oveja.'),
    StudyGuideLine('Pelo', 'Pelo de cabra. No lleva lana de oveja.'),
    StudyGuideLine('Ubre', 'La hembra tiene ubre.'),
    StudyGuideLine('Patas', 'Cuatro patas de rumiante, con dos dedos.'),
  ],
  StudyAnimal.hen: [
    StudyGuideLine(
      'Pico',
      'Pico corto de gallina. No es ganchudo ni ancho de pato.',
    ),
    StudyGuideLine('Alas', 'Dos alas cubiertas de plumas.'),
    StudyGuideLine(
      'Patas',
      'Dos patas con dedos. No hay membrana entre los dedos.',
    ),
    StudyGuideLine('Cuerpo', 'Ave de granja, de perfil.'),
  ],
  StudyAnimal.guineaPig: [
    StudyGuideLine('Cuy', 'Roedor compacto. No es un conejo.'),
    StudyGuideLine('Cabeza', 'Cara corta, sin orejas largas de conejo.'),
    StudyGuideLine('Cuerpo', 'Tronco redondo, sin cola larga.'),
    StudyGuideLine('Patas', 'Cuatro patas cortas.'),
  ],
  StudyAnimal.llama: [
    StudyGuideLine('Cuello', 'Cuello largo. No tiene joroba de camello.'),
    StudyGuideLine('Cuerpo', 'Camélido de granja, de perfil.'),
    StudyGuideLine('Patas', 'Cuatro patas. Cada una apoya dos dedos.'),
    StudyGuideLine('Cabeza', 'Hocico de llama, con orejas largas.'),
  ],
  StudyAnimal.iguana: [
    StudyGuideLine('Cresta', 'Escamas a lo largo del dorso.'),
    StudyGuideLine('Cola', 'Cola larga. No hay caparazón.'),
    StudyGuideLine('Patas', 'Cuatro patas con dedos y garras.'),
    StudyGuideLine('Cuerpo', 'Reptil de perfil, sin concha.'),
  ],
  StudyAnimal.hamster: [
    StudyGuideLine('Hámster', 'Roedor pequeño de casa.'),
    StudyGuideLine('Mejillas', 'Abazones a los lados de la cara.'),
    StudyGuideLine('Cuerpo', 'Tronco corto, con cola muy corta.'),
    StudyGuideLine('Patas', 'Cuatro patas pequeñas.'),
  ],
};

const _skeleton = <StudyAnimal, List<StudyGuideLine>>{
  StudyAnimal.horse: [
    StudyGuideLine('Cráneo', 'Alargado.'),
    StudyGuideLine('Sin clavícula', 'El miembro torácico no tiene clavícula.'),
    StudyGuideLine('Hueso cañón', 'Tercer metacarpiano largo, un solo dedo.'),
    StudyGuideLine(
      'Corvejón',
      'Tarso del miembro posterior, con cañón y menudillo.',
    ),
    StudyGuideLine('Fórmula', 'C7 T18 L6 S5. La fíbula es reducida.'),
  ],
  StudyAnimal.dog: [
    StudyGuideLine('Cráneo', 'De carnívoro, con mandíbula.'),
    StudyGuideLine('Radio y ulna', 'Huesos separados en el antebrazo.'),
    StudyGuideLine(
      'Sin clavícula',
      'No se marca clavícula, a diferencia del gato.',
    ),
    StudyGuideLine('Coxal', 'Cintura pelviana con fíbula propia.'),
    StudyGuideLine('Fórmula', 'C7 T13 L7.'),
  ],
  StudyAnimal.cat: [
    StudyGuideLine(
      'Clavícula vestigial',
      'Un resto óseo, no la ausencia total del perro.',
    ),
    StudyGuideLine('Cola', 'Muchas vértebras caudales.'),
    StudyGuideLine('Miembro', 'Radio y ulna separados, dedos con garras.'),
    StudyGuideLine('Fórmula', 'C7 T13 L7, como base de felino pequeño.'),
  ],
  StudyAnimal.rabbit: [
    StudyGuideLine(
      'Incisivos',
      'En el cráneo ligero, de crecimiento continuo.',
    ),
    StudyGuideLine('Pelvis', 'Larga, preparada para el salto.'),
    StudyGuideLine('Tibia', 'Muy desarrollada. La fíbula se fusiona en parte.'),
    StudyGuideLine('Fórmula', 'C7 T12 L7.'),
  ],
  StudyAnimal.turtle: [
    StudyGuideLine(
      'Espaldar',
      'Caparazón óseo fusionado a costillas y vértebras del tronco.',
    ),
    StudyGuideLine('Plastrón', 'Cara ventral del caparazón.'),
    StudyGuideLine('Cráneo', 'Anápsido, sin fenestras temporales.'),
    StudyGuideLine(
      'Cinturas',
      'Escápula y pelvis quedan dentro del caparazón.',
    ),
    StudyGuideLine('Dedos', 'Manos y pies con dedos, no un casco.'),
  ],
  StudyAnimal.caiman: [
    StudyGuideLine('Cráneo', 'Alargado, con mandíbula larga.'),
    StudyGuideLine('Osteodermos', 'Placas óseas sobre el dorso.'),
    StudyGuideLine(
      'Gastralia',
      'Costillas abdominales, además de las dorsales.',
    ),
    StudyGuideLine('Cola', 'Serie larga de vértebras caudales.'),
    StudyGuideLine(
      'Miembros',
      'Huesos cortos: húmero, radio, ulna, fémur, tibia y fíbula.',
    ),
  ],
  StudyAnimal.parrot: [
    StudyGuideLine('Pico', 'Curvo y sin dientes.'),
    StudyGuideLine('Fúrcula', 'Horquilla del hombro.'),
    StudyGuideLine('Quilla', 'Carina del esternón, donde se ancla el vuelo.'),
    StudyGuideLine('Sinsacro', 'Vértebras del tronco y la pelvis fusionadas.'),
    StudyGuideLine('Pigóstilo', 'Extremo óseo de la cola.'),
    StudyGuideLine(
      'Ala',
      'Húmero, radio, ulna y carpometacarpo. Huesos neumáticos.',
    ),
    StudyGuideLine(
      'Pata',
      'Fémur, tibiotarso y tarsometatarso. Dedos de agarre, no palmeados.',
    ),
  ],
  StudyAnimal.duck: [
    StudyGuideLine(
      'Pico',
      'Ancho. El filtro es blando; el hueso no es un gancho.',
    ),
    StudyGuideLine('Fúrcula', 'Horquilla, como en el loro.'),
    StudyGuideLine('Quilla', 'Esternón con carina de ave.'),
    StudyGuideLine('Sinsacro', 'Bloque fusionado de la pelvis.'),
    StudyGuideLine('Pigóstilo', 'Cola ósea corta.'),
    StudyGuideLine(
      'Tibiotarso',
      'Largo. La membrana se ve en el cuerpo, no en el hueso.',
    ),
    StudyGuideLine('Ala', 'Húmero, radio, ulna y carpometacarpo.'),
  ],
  StudyAnimal.tiger: [
    StudyGuideLine(
      'Cráneo robusto',
      'Mucho más macizo que el del gato doméstico.',
    ),
    StudyGuideLine('Caninos grandes', 'Colmillos largos en el maxilar.'),
    StudyGuideLine(
      'Clavícula vestigial',
      'Resto pequeño, como en otros felinos.',
    ),
    StudyGuideLine('Húmero y fémur', 'Gruesos, a la escala del salto.'),
    StudyGuideLine('Garras retráctiles', 'Falanges con la uña que se esconde.'),
    StudyGuideLine('Fórmula', 'C7 T13 L7. Cola larga.'),
  ],
  StudyAnimal.cow: [
    StudyGuideLine('Sin clavícula', 'El miembro torácico no tiene clavícula.'),
    StudyGuideLine(
      'Metacarpo',
      'Un hueso para dos dedos, no el cañón de un solo dedo.',
    ),
    StudyGuideLine(
      'Metatarso',
      'También de dos dedos, en el miembro posterior.',
    ),
    StudyGuideLine('Fíbula', 'Reducida, junto a la tibia.'),
    StudyGuideLine('Fórmula', 'C7 T13 L6 S5.'),
  ],
  StudyAnimal.bull: [
    StudyGuideLine('Cráneo', 'De bovino, la misma base ósea que la vaca.'),
    StudyGuideLine('Sin clavícula', 'Tampoco hay clavícula en el toro.'),
    StudyGuideLine('Metacarpo', 'Dos dedos. La ubre no es un hueso.'),
    StudyGuideLine('Metatarso', 'Dos dedos en el miembro posterior.'),
    StudyGuideLine('Fórmula', 'C7 T13 L6 S5, igual que la vaca.'),
  ],
  StudyAnimal.sheep: [
    StudyGuideLine(
      'Sin clavícula',
      'El miembro torácico de la oveja no tiene clavícula.',
    ),
    StudyGuideLine(
      'Metacarpo',
      'Dos dedos, en un rumiante más pequeño que la vaca.',
    ),
    StudyGuideLine('Metatarso', 'Dos dedos, detrás.'),
    StudyGuideLine(
      'Cráneo',
      'Corto. La lana se ve en el cuerpo, no en el hueso.',
    ),
  ],
  StudyAnimal.monkey: [
    StudyGuideLine(
      'Clavícula',
      'Hueso completo en el hombro, no un resto vestigial.',
    ),
    StudyGuideLine('Cola', 'Vértebras caudales. Un humano no lleva esta cola.'),
    StudyGuideLine('Mano', 'Cinco dedos.'),
    StudyGuideLine('Pie', 'Cinco dedos.'),
  ],
  StudyAnimal.pig: [
    StudyGuideLine(
      'Hocico',
      'Los huesos de la cara acaban en el disco del hocico.',
    ),
    StudyGuideLine('Sin clavícula', 'No hay clavícula en el miembro torácico.'),
    StudyGuideLine('Radio y ulna', 'Huesos separados en el miembro torácico.'),
    StudyGuideLine(
      'Patas',
      'Cuatro miembros: el posterior lleva fémur, tibia y fíbula.',
    ),
  ],
  StudyAnimal.goat: [
    StudyGuideLine('Sin clavícula', 'La cabra no tiene clavícula.'),
    StudyGuideLine('Metacarpo', 'Dos dedos, como oveja y vaca.'),
    StudyGuideLine('Metatarso', 'Dos dedos en el miembro posterior.'),
    StudyGuideLine('Cráneo', 'De cabra, más angosto que el de la oveja.'),
  ],
  StudyAnimal.hen: [
    StudyGuideLine('Fúrcula', 'Las clavículas fusionadas, en el pecho.'),
    StudyGuideLine('Quilla', 'Saliente del esternón, donde se apoya el vuelo.'),
    StudyGuideLine('Sinsacro', 'Vértebras de la pelvis soldadas.'),
    StudyGuideLine('Pigóstilo', 'El final de la cola, donde nacen las plumas.'),
    StudyGuideLine('Pico', 'Corto. No es el pico ganchudo del loro.'),
  ],
  StudyAnimal.guineaPig: [
    StudyGuideLine('Incisivos', 'Dientes de roedor, de crecimiento continuo.'),
    StudyGuideLine('Clavícula', 'Hueso del hombro, presente en el cuy.'),
    StudyGuideLine('Cráneo', 'Corto, sin el hocico largo del conejo.'),
    StudyGuideLine('Cola', 'No hay una cola larga de vértebras.'),
  ],
  StudyAnimal.llama: [
    StudyGuideLine('Cuello', 'Muchas vértebras cervicales en un cuello largo.'),
    StudyGuideLine('Sin clavícula', 'El miembro torácico no tiene clavícula.'),
    StudyGuideLine('Dedos', 'Dos dedos en cada pata, con uña y almohadilla.'),
    StudyGuideLine('Fórmula', 'C7 T12 L7 S5.'),
  ],
  StudyAnimal.iguana: [
    StudyGuideLine('Cráneo', 'De reptil, sin caparazón.'),
    StudyGuideLine('Costillas', 'Costillas de tronco. No forman un espaldar.'),
    StudyGuideLine('Cola', 'Vértebras caudales largas.'),
    StudyGuideLine('Patas', 'Cuatro miembros, con fémur, tibia y húmero.'),
  ],
  StudyAnimal.hamster: [
    StudyGuideLine('Cráneo', 'Pequeño, de roedor.'),
    StudyGuideLine('Incisivos', 'De crecimiento continuo.'),
    StudyGuideLine('Clavícula', 'Presente en el hombro.'),
    StudyGuideLine('Cola', 'Muy corta. Los abazones no son hueso.'),
  ],
};

const _organs = <StudyAnimal, List<StudyGuideLine>>{
  StudyAnimal.horse: [
    StudyGuideLine('Encéfalo', 'Dentro del cráneo.'),
    StudyGuideLine('Ojo', 'En la órbita, a un lado de la cabeza.'),
    StudyGuideLine('Cavidad nasal', 'Conducto del aire en el hocico.'),
    StudyGuideLine('Dientes', 'En las arcadas de la boca del herbívoro.'),
    StudyGuideLine('Lengua', 'Músculo en el suelo de la boca.'),
    StudyGuideLine('Laringe', 'En el cuello, al inicio de la vía aérea.'),
    StudyGuideLine('Tráquea', 'Tubo de aire por el cuello hasta el tórax.'),
    StudyGuideLine(
      'Esófago',
      'Lleva el alimento por el cuello hasta el estómago.',
    ),
    StudyGuideLine('Pulmones', 'En el tórax, a ambos lados.'),
    StudyGuideLine('Corazón', 'En el tórax, de cuatro cámaras.'),
    StudyGuideLine(
      'Diafragma',
      'Separa tórax y abdomen. No está en la cabeza.',
    ),
    StudyGuideLine('Hígado', 'En el abdomen, caudal al diafragma.'),
    StudyGuideLine('Estómago', 'Pequeño para el tamaño del animal.'),
    StudyGuideLine('Ciego', 'Grande: ahí fermenta la fibra.'),
    StudyGuideLine('Colon mayor', 'Voluminoso, después del ciego.'),
    StudyGuideLine('Riñón derecho', 'En el abdomen; tiene forma de corazón.'),
    StudyGuideLine('Riñón izquierdo', 'En el abdomen, con forma de haba.'),
  ],
  StudyAnimal.dog: [
    StudyGuideLine('Encéfalo', 'Dentro del cráneo.'),
    StudyGuideLine('Ojo', 'En la órbita, a un lado de la cabeza.'),
    StudyGuideLine('Cavidad nasal', 'Conducto del aire en el hocico.'),
    StudyGuideLine('Dientes', 'En las arcadas de la boca del carnívoro.'),
    StudyGuideLine('Lengua', 'Músculo en el suelo de la boca.'),
    StudyGuideLine('Laringe', 'En el cuello, al inicio de la vía aérea.'),
    StudyGuideLine('Tráquea', 'Tubo de aire por el cuello hasta el tórax.'),
    StudyGuideLine(
      'Esófago',
      'Lleva el alimento por el cuello hasta el estómago.',
    ),
    StudyGuideLine('Pulmones', 'En el tórax, a ambos lados.'),
    StudyGuideLine('Corazón', 'En el tórax, de cuatro cámaras.'),
    StudyGuideLine('Diafragma', 'Separa tórax y abdomen.'),
    StudyGuideLine('Hígado', 'En el abdomen, caudal al diafragma.'),
    StudyGuideLine('Estómago', 'Simple, de carnívoro.'),
    StudyGuideLine('Ciego', 'Pequeño.'),
    StudyGuideLine('Intestino', 'Delgado largo y colon.'),
    StudyGuideLine('Riñón derecho', 'En el abdomen, con forma de haba.'),
    StudyGuideLine('Riñón izquierdo', 'En el abdomen, con forma de haba.'),
  ],
  StudyAnimal.cat: [
    StudyGuideLine('Estómago', 'Simple, de carnívoro pequeño.'),
    StudyGuideLine('Ciego', 'Pequeño, como en el perro.'),
    StudyGuideLine('Hígado', 'En el abdomen craneal.'),
    StudyGuideLine('Pulmones y corazón', 'Tórax con diafragma.'),
    StudyGuideLine('Riñones', 'Dos, de felino doméstico.'),
  ],
  StudyAnimal.rabbit: [
    StudyGuideLine('Estómago', 'Simple, antes del intestino.'),
    StudyGuideLine('Ciego', 'Enorme: ocupa gran parte del abdomen.'),
    StudyGuideLine('Colon', 'Proximal, junto al ciego.'),
    StudyGuideLine('Hígado', 'En el abdomen craneal.'),
    StudyGuideLine('Pulmones y corazón', 'Tórax de mamífero, con diafragma.'),
    StudyGuideLine('Riñones', 'Dos, dorsales.'),
  ],
  StudyAnimal.turtle: [
    StudyGuideLine(
      'Pulmones',
      'Dorsales, pegados bajo el espaldar. No es un tórax de mamífero.',
    ),
    StudyGuideLine(
      'Sin diafragma',
      'El caparazón no deja un diafragma de mamífero.',
    ),
    StudyGuideLine('Hígado', 'En la cavidad, bajo los pulmones.'),
    StudyGuideLine('Estómago e intestino', 'Terminan en la cloaca.'),
    StudyGuideLine(
      'Corazón',
      'Dos aurículas y un ventrículo con tabique incompleto.',
    ),
    StudyGuideLine('Riñones', 'Dorsales, hacia la cloaca.'),
  ],
  StudyAnimal.caiman: [
    StudyGuideLine(
      'Tronco alargado',
      'Corazón y pulmones van en fila en un cuerpo largo.',
    ),
    StudyGuideLine(
      'Pulmones',
      'Con músculo diafragmático, no un diafragma de mamífero.',
    ),
    StudyGuideLine(
      'Corazón',
      'Cuatro cámaras, con las dos aortas del crocodiliano.',
    ),
    StudyGuideLine('Hígado', 'Caudal a los pulmones.'),
    StudyGuideLine('Estómago e intestino', 'Hasta la cloaca.'),
    StudyGuideLine('Riñones', 'Alargados. No hay vejiga urinaria.'),
  ],
  StudyAnimal.parrot: [
    StudyGuideLine('Corazón', 'Cuatro cámaras, con cayado aórtico derecho.'),
    StudyGuideLine(
      'Pulmones',
      'Pequeños y fijos. No hay diafragma de mamífero.',
    ),
    StudyGuideLine('Hígado', 'En la cavidad, caudal al corazón.'),
    StudyGuideLine(
      'Proventrículo y molleja',
      'Estómago glandular y estómago muscular.',
    ),
    StudyGuideLine(
      'Intestino',
      'Termina en la cloaca. Hay buche en el cuello.',
    ),
    StudyGuideLine('Riñones', 'Pegados al sinsacro. No hay vejiga.'),
  ],
  StudyAnimal.duck: [
    StudyGuideLine('Corazón', 'De ave, cuatro cámaras.'),
    StudyGuideLine('Pulmones', 'De ave, sin diafragma de mamífero.'),
    StudyGuideLine('Hígado', 'En la cavidad del tronco.'),
    StudyGuideLine('Molleja', 'Estómago muscular después del proventrículo.'),
    StudyGuideLine('Intestino', 'Hasta la cloaca.'),
    StudyGuideLine('Riñones', 'Junto al sinsacro, sin vejiga urinaria.'),
  ],
  StudyAnimal.tiger: [
    StudyGuideLine(
      'Estómago',
      'Simple y grande, de carnívoro. No es el ciego del caballo.',
    ),
    StudyGuideLine('Ciego', 'Pequeño.'),
    StudyGuideLine('Hígado', 'Voluminoso, acorde al tamaño del felino.'),
    StudyGuideLine(
      'Pulmones y corazón',
      'Tórax de mamífero grande, con diafragma.',
    ),
    StudyGuideLine('Riñones', 'Dos, de un felino de gran tamaño.'),
  ],
  StudyAnimal.cow: [
    StudyGuideLine('Rumen', 'Primer compartimento y el más grande.'),
    StudyGuideLine('Retículo', 'Segundo compartimento, pegado al rumen.'),
    StudyGuideLine('Omaso', 'Tercer compartimento, antes del abomaso.'),
    StudyGuideLine('Abomaso', 'Cuarto compartimento, el estómago glandular.'),
    StudyGuideLine('Diafragma', 'Separa el tórax del abdomen.'),
    StudyGuideLine(
      'Ubre',
      'Cuelga en la región inguinal. El toro no la tiene.',
    ),
  ],
  StudyAnimal.bull: [
    StudyGuideLine('Rumen', 'Primer compartimento, como en la vaca.'),
    StudyGuideLine('Retículo', 'Segundo compartimento del estómago.'),
    StudyGuideLine('Omaso', 'Tercer compartimento.'),
    StudyGuideLine('Abomaso', 'Cuarto compartimento, glandular.'),
    StudyGuideLine('Diafragma', 'Separa tórax y abdomen.'),
    StudyGuideLine('Sin ubre', 'El toro no tiene ubre.'),
  ],
  StudyAnimal.sheep: [
    StudyGuideLine('Rumen', 'Fermenta el forraje. Es el compartimento mayor.'),
    StudyGuideLine('Retículo', 'Segundo compartimento, junto al rumen.'),
    StudyGuideLine('Omaso', 'Tercer compartimento.'),
    StudyGuideLine('Abomaso', 'Estómago glandular, el cuarto.'),
    StudyGuideLine('Diafragma', 'Separa tórax y abdomen de la oveja.'),
    StudyGuideLine(
      'Ubre',
      'La hembra la tiene bajo el abdomen, entre las patas.',
    ),
  ],
  StudyAnimal.monkey: [
    StudyGuideLine(
      'Estómago',
      'Simple, de una cámara. El mono no es rumiante.',
    ),
    StudyGuideLine('Diafragma', 'Músculo entre tórax y abdomen.'),
    StudyGuideLine('Hígado', 'En el abdomen, caudal al diafragma.'),
    StudyGuideLine('Intestino', 'Delgado y colon de primate.'),
  ],
  StudyAnimal.pig: [
    StudyGuideLine(
      'Estómago',
      'Una sola cámara. No hay rumen, retículo, omaso ni abomaso.',
    ),
    StudyGuideLine('Diafragma', 'Separa tórax y abdomen.'),
    StudyGuideLine('Hígado', 'En el abdomen, caudal al diafragma.'),
    StudyGuideLine(
      'Intestino',
      'Delgado y colon, después del estómago simple.',
    ),
  ],
  StudyAnimal.goat: [
    StudyGuideLine(
      'Rumen',
      'La cabra rumia: el rumen es el primer compartimento.',
    ),
    StudyGuideLine('Retículo', 'Segundo compartimento.'),
    StudyGuideLine('Omaso', 'Tercer compartimento.'),
    StudyGuideLine('Abomaso', 'Cuarto compartimento, glandular.'),
    StudyGuideLine('Diafragma', 'Separa tórax y abdomen.'),
    StudyGuideLine(
      'Ubre',
      'Glándula de la hembra. No es la ubre grande de la vaca.',
    ),
  ],
  StudyAnimal.hen: [
    StudyGuideLine('Buche', 'Dilatación del esófago. La gallina sí lo tiene.'),
    StudyGuideLine('Proventrículo', 'Estómago glandular, antes de la molleja.'),
    StudyGuideLine('Molleja', 'Estómago muscular.'),
    StudyGuideLine('Siringe', 'Órgano de la voz, al final de la tráquea.'),
    StudyGuideLine('Cloaca', 'Salida común. No hay diafragma de mamífero.'),
  ],
  StudyAnimal.guineaPig: [
    StudyGuideLine('Estómago', 'Una sola cámara. El cuy no rumia.'),
    StudyGuideLine('Ciego', 'Enorme. Ahí fermenta la fibra.'),
    StudyGuideLine('Diafragma', 'Separa tórax y abdomen.'),
    StudyGuideLine('Intestino', 'Después del ciego sigue el colon.'),
  ],
  StudyAnimal.llama: [
    StudyGuideLine('Compartimento 1', 'El más grande. No se llama rumen.'),
    StudyGuideLine(
      'Compartimento 2',
      'El segundo. La llama no tiene cuatro estómagos.',
    ),
    StudyGuideLine(
      'Compartimento 3',
      'El tercero reúne lo que en la vaca son omaso y abomaso.',
    ),
    StudyGuideLine('Diafragma', 'Separa tórax y abdomen.'),
  ],
  StudyAnimal.iguana: [
    StudyGuideLine('Colon', 'Grande, de un reptil que come plantas.'),
    StudyGuideLine('Cloaca', 'Salida común de digestivo y orina.'),
    StudyGuideLine('Pulmones', 'En el tronco. No hay diafragma de mamífero.'),
    StudyGuideLine('Corazón', 'Tres cavidades, no las cuatro del caimán.'),
  ],
  StudyAnimal.hamster: [
    StudyGuideLine('Abazones', 'Bolsas en las mejillas, fuera de la boca.'),
    StudyGuideLine('Estómago', 'Una sola cámara.'),
    StudyGuideLine('Diafragma', 'Separa tórax y abdomen.'),
    StudyGuideLine('Intestino', 'Delgado y colon de un roedor pequeño.'),
  ],
};

const _teeth = <StudyAnimal, List<StudyGuideLine>>{
  StudyAnimal.horse: [
    StudyGuideLine(
      'Fórmula',
      'En el macho adulto hay 42 piezas: caninos y, arriba, el diente de lobo.',
    ),
    StudyGuideLine(
      'Diente de lobo',
      'Es el 105 y el 205. Abajo no se dibuja el 305 ni el 405.',
    ),
    StudyGuideLine(
      'Muelas',
      'Premolares y molares forman la fila de la mejilla, hasta el molar 3.',
    ),
  ],
  StudyAnimal.dog: [
    StudyGuideLine(
      'Fórmula',
      '42 dientes permanentes. El número es el de Triadan.',
    ),
    StudyGuideLine(
      'Cuadrantes',
      '1 y 4 son el lado derecho del perro. 2 y 3 son el izquierdo.',
    ),
    StudyGuideLine(
      'Muelas',
      'Arriba hay dos molares. Abajo hay tres: el 311 y el 411.',
    ),
  ],
  StudyAnimal.cat: [
    StudyGuideLine(
      'Fórmula',
      '30 dientes. Faltan el premolar 1 de arriba y los dos primeros de abajo.',
    ),
    StudyGuideLine('Ausentes', 'No existen 105, 205, 305, 306, 405 ni 406.'),
    StudyGuideLine(
      'Molar',
      'Hay un solo molar por lado: el 109, el 209, el 309 y el 409.',
    ),
  ],
  StudyAnimal.rabbit: [
    StudyGuideLine('Fórmula', '28 dientes. No hay caninos.'),
    StudyGuideLine(
      'Clavija',
      'El 102 y el 202 son pequeños y están detrás del incisivo grande.',
    ),
    StudyGuideLine(
      'Abajo',
      'Un solo incisivo por lado. Las muelas empiezan en el premolar 3.',
    ),
  ],
  StudyAnimal.turtle: [
    StudyGuideLine('Sin dientes', 'La tortuga no tiene piezas dentales.'),
    StudyGuideLine('Pico', 'El pico superior y el inferior son córneos.'),
  ],
  StudyAnimal.caiman: [
    StudyGuideLine(
      'Forma',
      'Todos los dientes son cónicos y parecidos. No son incisivos ni molares.',
    ),
    StudyGuideLine(
      'Cuenta',
      'Por lado: 5 premaxilares, 14 maxilares y 18 mandibulares. En total, 74.',
    ),
    StudyGuideLine(
      'Recambio',
      'Un diente nuevo puede sustituir al que se cae.',
    ),
  ],
  StudyAnimal.parrot: [
    StudyGuideLine('Sin dientes', 'El loro no tiene piezas dentales.'),
    StudyGuideLine(
      'Pico',
      'El pico superior es ganchudo. El inferior es más corto.',
    ),
  ],
  StudyAnimal.duck: [
    StudyGuideLine('Sin dientes', 'El pato no tiene piezas dentales.'),
    StudyGuideLine(
      'Pico',
      'Es ancho. Las lamelas del borde filtran y no son dientes.',
    ),
  ],
  StudyAnimal.tiger: [
    StudyGuideLine('Fórmula', '30 dientes, la misma fórmula del gato.'),
    StudyGuideLine('Caninos', 'Son grandes. Sirven para sujetar la presa.'),
    StudyGuideLine(
      'Ausentes',
      'No existen el premolar 1 de arriba ni los dos primeros premolares de abajo.',
    ),
  ],
  StudyAnimal.cow: [
    StudyGuideLine('Fórmula', '32 dientes. Delante, arriba, no hay dientes.'),
    StudyGuideLine(
      'Rodete',
      'La almohadilla de arriba sustituye a los incisivos superiores.',
    ),
    StudyGuideLine(
      'Canino',
      'El 304 y el 404 son anchos y van en la fila de los incisivos.',
    ),
  ],
  StudyAnimal.bull: [
    StudyGuideLine(
      'Fórmula',
      '32 dientes, igual que la vaca. El cráneo lleva cuernos.',
    ),
    StudyGuideLine('Rodete', 'Delante, arriba, no hay dientes.'),
    StudyGuideLine(
      'Canino',
      'Es ancho y está en la fila de los incisivos, no es un colmillo.',
    ),
  ],
  StudyAnimal.sheep: [
    StudyGuideLine(
      'Fórmula',
      '32 dientes. Delante, arriba, está el rodete dentario.',
    ),
    StudyGuideLine(
      'Canino',
      'El 304 y el 404 van en la fila de los incisivos.',
    ),
    StudyGuideLine(
      'Muelas',
      'Premolar 2, 3 y 4, y tres molares, en cada lado.',
    ),
  ],
  StudyAnimal.monkey: [
    StudyGuideLine('Fórmula', '36 dientes. Es un capuchino, no una persona.'),
    StudyGuideLine(
      'Delante',
      'Dos incisivos y un canino por lado. No hay un tercer incisivo.',
    ),
    StudyGuideLine('Muelas', 'Tres premolares y tres molares en cada lado.'),
  ],
  StudyAnimal.pig: [
    StudyGuideLine('Fórmula', '44 dientes, la fórmula completa del mamífero.'),
    StudyGuideLine('Colmillo', 'El canino es largo: 104, 204, 304 y 404.'),
    StudyGuideLine(
      'Premolar 1',
      'Sí existe y es pequeño. Va detrás del colmillo.',
    ),
  ],
  StudyAnimal.goat: [
    StudyGuideLine('Fórmula', '32 dientes, la misma cuenta de la oveja.'),
    StudyGuideLine('Rodete', 'Delante, arriba, no hay dientes.'),
    StudyGuideLine('Canino', 'Es ancho y está en la fila de los incisivos.'),
  ],
  StudyAnimal.hen: [
    StudyGuideLine('Sin dientes', 'La gallina no tiene piezas dentales.'),
    StudyGuideLine(
      'Pico',
      'Es corto. No es el pico ancho del pato ni el ganchudo del loro.',
    ),
  ],
  StudyAnimal.guineaPig: [
    StudyGuideLine(
      'Fórmula',
      '20 dientes. Un solo incisivo por lado y ninguna clavija.',
    ),
    StudyGuideLine('Muelas', 'Un premolar y tres molares en cada lado.'),
    StudyGuideLine('Crecimiento', 'Los dientes no dejan de crecer.'),
  ],
  StudyAnimal.llama: [
    StudyGuideLine(
      'Fórmula',
      'En el macho adulto hay 30 piezas. Delante, arriba, está el rodete.',
    ),
    StudyGuideLine(
      'Dientes de pelea',
      'Son puntiagudos: el incisivo 3 de arriba y los caninos.',
    ),
    StudyGuideLine(
      'Abajo',
      'Tres incisivos anchos, el diente de pelea, un premolar y tres molares.',
    ),
  ],
  StudyAnimal.iguana: [
    StudyGuideLine(
      'Forma',
      'Dientes parecidos, con el borde dentado. No son incisivos ni molares.',
    ),
    StudyGuideLine(
      'Cuenta',
      'En esta lámina, por lado: 5 premaxilares, 22 maxilares y 27 mandibulares.',
    ),
    StudyGuideLine('Edad', 'El número cambia un poco con el tamaño y la edad.'),
  ],
  StudyAnimal.hamster: [
    StudyGuideLine(
      'Fórmula',
      '16 dientes: un incisivo y tres molares en cada lado.',
    ),
    StudyGuideLine('Sin premolares', 'No hay premolares ni caninos.'),
    StudyGuideLine('Abazones', 'Las bolsas de las mejillas no son dientes.'),
  ],
};

const _gyneco = <StudyAnimal, List<StudyGuideLine>>{
  StudyAnimal.horse: [
    StudyGuideLine(
      'Útero',
      'Dos cuernos y un cuerpo ancho. El cuello tiene pliegues.',
    ),
    StudyGuideLine(
      'Fosa',
      'Cada ovario tiene fosa de ovulación. Eso es de yegua.',
    ),
    StudyGuideLine('Salida', 'Vagina, vestíbulo, vulva y clítoris.'),
  ],
  StudyAnimal.dog: [
    StudyGuideLine('Útero', 'Dos cuernos largos y un cuerpo corto.'),
    StudyGuideLine('Cuello', 'Un solo cuello uterino, antes de la vagina.'),
    StudyGuideLine('Salida', 'Vestíbulo, vulva y clítoris.'),
  ],
  StudyAnimal.cat: [
    StudyGuideLine('Útero', 'Dos cuernos y un cuerpo corto, como en la perra.'),
    StudyGuideLine('Cuello', 'Un solo cuello uterino.'),
    StudyGuideLine('Salida', 'Vagina, vestíbulo, vulva y clítoris.'),
  ],
  StudyAnimal.rabbit: [
    StudyGuideLine('Útero', 'Dos cuernos separados. No hay cuerpo uterino.'),
    StudyGuideLine('Cuellos', 'Cada cuerno termina en su propio cuello.'),
    StudyGuideLine('Salida', 'Los dos cuellos abren a una sola vagina.'),
  ],
  StudyAnimal.turtle: [
    StudyGuideLine('Ovarios', 'Dos ovarios, con folículos amarillos.'),
    StudyGuideLine('Oviductos', 'Dos oviductos. No hay útero de mamífero.'),
    StudyGuideLine('Cloaca', 'Los oviductos terminan en la cloaca.'),
  ],
  StudyAnimal.caiman: [
    StudyGuideLine('Ovarios', 'Dos ovarios con folículos.'),
    StudyGuideLine('Oviductos', 'Dos oviductos, sin cuernos uterinos.'),
    StudyGuideLine('Cloaca', 'La salida es la cloaca, no una vulva.'),
  ],
  StudyAnimal.parrot: [
    StudyGuideLine('Ovario', 'Solo queda el ovario izquierdo.'),
    StudyGuideLine(
      'Oviducto',
      'Infundíbulo, magno, istmo, glándula de la cáscara y vagina.',
    ),
    StudyGuideLine('Cloaca', 'El oviducto termina en la cloaca.'),
  ],
  StudyAnimal.duck: [
    StudyGuideLine('Ovario', 'La pata usa solo el ovario izquierdo.'),
    StudyGuideLine('Oviducto', 'El magno va antes del istmo.'),
    StudyGuideLine('Cloaca', 'Después de la vagina viene la cloaca.'),
  ],
  StudyAnimal.tiger: [
    StudyGuideLine('Útero', 'Dos cuernos largos y un cuerpo corto.'),
    StudyGuideLine('Cuello', 'Un solo cuello uterino.'),
    StudyGuideLine('Salida', 'Vagina, vestíbulo, vulva y clítoris.'),
  ],
  StudyAnimal.cow: [
    StudyGuideLine('Útero', 'Cuernos enrollados y cuerpo corto.'),
    StudyGuideLine(
      'Cuello',
      'El cuello tiene anillos. No hay fosa de ovulación.',
    ),
    StudyGuideLine('Salida', 'Vagina, vestíbulo, vulva y clítoris.'),
  ],
  StudyAnimal.sheep: [
    StudyGuideLine('Útero', 'Cuernos enrollados, como en la vaca.'),
    StudyGuideLine('Cuello', 'Cuello con anillos. Sin fosa de ovulación.'),
    StudyGuideLine('Salida', 'Vagina, vestíbulo, vulva y clítoris.'),
  ],
  StudyAnimal.monkey: [
    StudyGuideLine(
      'Útero',
      'Un solo cuerpo, en forma de pera. No hay cuernos.',
    ),
    StudyGuideLine('Cuello', 'Un cuello uterino, debajo del cuerpo.'),
    StudyGuideLine('Salida', 'Vagina, vestíbulo, vulva y clítoris.'),
  ],
  StudyAnimal.pig: [
    StudyGuideLine('Útero', 'Cuernos muy largos y enrollados.'),
    StudyGuideLine('Cuello', 'El cuello parece un tirabuzón.'),
    StudyGuideLine('Salida', 'Vagina, vestíbulo, vulva y clítoris.'),
  ],
  StudyAnimal.goat: [
    StudyGuideLine('Útero', 'Cuernos enrollados y cuerpo corto.'),
    StudyGuideLine('Cuello', 'Anillos en el cuello. No hay fosa de ovulación.'),
    StudyGuideLine('Salida', 'Vagina, vestíbulo, vulva y clítoris.'),
  ],
  StudyAnimal.hen: [
    StudyGuideLine('Ovario', 'Solo el ovario izquierdo está desarrollado.'),
    StudyGuideLine(
      'Oviducto',
      'Magno, luego istmo, luego la glándula de la cáscara.',
    ),
    StudyGuideLine('Cloaca', 'La vagina abre a la cloaca.'),
  ],
  StudyAnimal.guineaPig: [
    StudyGuideLine('Útero', 'Dos cuernos y un cuerpo corto.'),
    StudyGuideLine('Cuellos', 'Hay dos cuellos, uno al lado del otro.'),
    StudyGuideLine('Salida', 'Los dos cuellos abren a una sola vagina.'),
  ],
  StudyAnimal.llama: [
    StudyGuideLine(
      'Útero',
      'El cuerno izquierdo es más grande que el derecho.',
    ),
    StudyGuideLine(
      'Cuello',
      'Cuerpo corto y cuello con anillos. Sin fosa de ovulación.',
    ),
    StudyGuideLine('Salida', 'Vagina, vestíbulo, vulva y clítoris.'),
  ],
  StudyAnimal.iguana: [
    StudyGuideLine('Ovarios', 'Dos ovarios con folículos.'),
    StudyGuideLine(
      'Oviductos',
      'Dos oviductos. No hay útero ni cuello uterino.',
    ),
    StudyGuideLine('Cloaca', 'La salida es la cloaca.'),
  ],
  StudyAnimal.hamster: [
    StudyGuideLine('Útero', 'Dos cuernos separados. No hay un cuerpo único.'),
    StudyGuideLine('Cuellos', 'Cada cuerno tiene su propio cuello.'),
    StudyGuideLine('Salida', 'Los dos cuellos abren a una sola vagina.'),
  ],
};
