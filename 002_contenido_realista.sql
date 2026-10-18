USE udlaverso_db;
SET NAMES utf8mb4;

-- Contenido editorial revisado: conserva IDs, relaciones, imágenes y métricas.
-- Las descripciones presentan los registros como prototipos y experiencias
-- académicas, sin atribuir reconocimientos o despliegues que no estén documentados.

UPDATE proyecto SET
  descripcioncorta_proyecto = 'Prototipo de laboratorio virtual para explorar sensores de temperatura, humedad, movimiento y presión mediante escenarios interactivos de Internet de las Cosas.',
  descripcionlarga_proyecto = 'El Laboratorio IoT propone una experiencia de aprendizaje para reconocer el funcionamiento básico de sensores y sistemas conectados sin depender de un montaje físico en cada práctica. El usuario puede consultar lecturas simuladas, relacionarlas con variables del entorno y observar cómo cambian los datos en un escenario tridimensional.\n\nLa propuesta sirve como apoyo para cursos de programación, electrónica y análisis de datos. Su alcance es demostrativo: permite practicar conceptos de captura, visualización e interpretación de información antes de llevarlos a dispositivos reales.',
  objetivo_proyecto = 'Apoyar la formación práctica en IoT mediante la simulación de sensores, la visualización de datos y ejercicios de programación en un entorno interactivo.'
WHERE id_proyecto = 1;

UPDATE proyecto SET
  descripcioncorta_proyecto = 'Experiencia educativa que representa relaciones entre especies, hábitats y variables ambientales para introducir conceptos de ecología y conservación.',
  descripcionlarga_proyecto = 'El Simulador de Ecosistemas Virtuales Educativos recrea escenarios naturales en los que se pueden observar relaciones entre flora, fauna y condiciones ambientales. La interacción está pensada para acompañar explicaciones de clase sobre cadenas tróficas, ciclos de vida y cambios en un hábitat.\n\nSe trata de un recurso de apoyo y no de un modelo predictivo de ecosistemas reales. Sus parámetros son simplificados para facilitar la exploración y pueden servir como punto de partida para actividades de comparación, formulación de preguntas y discusión sobre biodiversidad amazónica.',
  objetivo_proyecto = 'Facilitar el aprendizaje de conceptos ecológicos mediante una representación tridimensional, interactiva y accesible de las relaciones entre organismos y ambiente.'
WHERE id_proyecto = 2;

UPDATE proyecto SET
  descripcioncorta_proyecto = 'Aula digital con objetos 3D y actividades guiadas para relacionar contenidos teóricos con ejercicios visuales e interactivos.',
  descripcionlarga_proyecto = 'El Aula Virtual de Realidad Aumentada reúne escenas y objetos tridimensionales que pueden utilizarse como complemento de una clase presencial o virtual. La propuesta permite presentar un tema, explorar sus elementos y plantear una actividad breve de observación o evaluación.\n\nEl proyecto está orientado a prototipar experiencias de aprendizaje con realidad aumentada, por lo que su utilidad depende de la planeación pedagógica y de los dispositivos disponibles. La tecnología funciona como recurso visual para explicar conceptos y no sustituye al docente, las lecturas ni las prácticas de laboratorio.',
  objetivo_proyecto = 'Diseñar actividades de apoyo a la enseñanza que conecten contenidos teóricos con objetos 3D y ejercicios interactivos de realidad aumentada.'
WHERE id_proyecto = 3;

UPDATE proyecto SET
  descripcioncorta_proyecto = 'Recurso visual para explicar fuentes renovables, consumo y sostenibilidad energética mediante escenas interactivas de realidad aumentada.',
  descripcionlarga_proyecto = 'La Plataforma de Innovación Energética en RA presenta situaciones sencillas relacionadas con generación solar, uso responsable de la energía y balance entre consumo y disponibilidad. Los modelos tridimensionales ayudan a identificar componentes de una instalación y a seguir el recorrido de la energía en un escenario de aprendizaje.\n\nEl contenido está planteado como una introducción para actividades de educación ambiental y tecnología. Las escenas no reemplazan mediciones de campo ni cálculos de ingeniería, pero permiten conversar sobre decisiones energéticas y sobre la importancia de adaptar las soluciones a las condiciones de cada territorio.',
  objetivo_proyecto = 'Acercar conceptos de energías renovables y sostenibilidad a través de visualizaciones interactivas que puedan utilizarse en actividades educativas.'
WHERE id_proyecto = 4;

UPDATE proyecto SET
  descripcioncorta_proyecto = 'Recorrido digital que organiza contenidos universitarios de interés académico, cultural y científico en una experiencia tridimensional.',
  descripcionlarga_proyecto = 'El Museo Virtual Interactivo Universitario funciona como una sala digital para presentar proyectos, piezas visuales y materiales de divulgación. El recorrido permite agrupar contenidos por temática y acompañarlos con textos breves, imágenes y enlaces relacionados.\n\nLa propuesta busca ampliar las formas de mostrar el trabajo universitario y facilitar su consulta desde distintos dispositivos. Su contenido puede crecer de manera gradual mediante exposiciones temáticas, siempre que cada pieza incluya información de contexto, autoría y fuente institucional cuando corresponda.',
  objetivo_proyecto = 'Organizar y divulgar contenidos universitarios mediante un recorrido digital accesible, navegable y adaptable a futuras exposiciones.'
WHERE id_proyecto = 5;

UPDATE proyecto SET
  descripcioncorta_proyecto = 'Espacio digital para documentar proyectos de clase, compartir avances y facilitar el trabajo colaborativo entre estudiantes y docentes.',
  descripcionlarga_proyecto = 'La Red Académica de Colaboración Digital propone reunir en un mismo espacio la descripción de iniciativas, sus recursos y el estado de avance de cada trabajo. La plataforma puede apoyar la comunicación de equipos y la consulta de resultados entre áreas que desarrollan proyectos relacionados.\n\nEl alcance presentado corresponde a una propuesta de colaboración y publicación de contenidos. Para convertirse en un servicio institucional requeriría definir roles, permisos, protección de datos, moderación y reglas de conservación de la información.',
  objetivo_proyecto = 'Facilitar la documentación y el intercambio de proyectos académicos mediante un espacio digital con información organizada y colaboración guiada.'
WHERE id_proyecto = 6;

UPDATE proyecto SET
  descripcioncorta_proyecto = 'Simulación visual para introducir ideas de física cuántica con representaciones sencillas de estados, partículas y fenómenos microscópicos.',
  descripcionlarga_proyecto = 'El Simulador de Física Cuántica en RA utiliza modelos visuales para acercar conceptos que no pueden observarse directamente, como estados, probabilidades y cambios en sistemas microscópicos. Las interacciones están pensadas para acompañar una explicación y permitir que el estudiante compare escenarios.\n\nPor su carácter didáctico, la experiencia simplifica las matemáticas y no pretende reemplazar una formulación formal ni un experimento de laboratorio. Puede utilizarse como introducción, material de discusión o apoyo para identificar las ideas que necesitan una explicación más profunda.',
  objetivo_proyecto = 'Apoyar la introducción a conceptos de física cuántica mediante representaciones visuales y actividades interactivas de baja complejidad.'
WHERE id_proyecto = 7;

UPDATE proyecto SET
  descripcioncorta_proyecto = 'Mapa digital que relaciona lugares, relatos y elementos de interés cultural para explorar el patrimonio de la región de forma interactiva.',
  descripcionlarga_proyecto = 'El Mapa Interactivo del Patrimonio Cultural propone una navegación por puntos de interés acompañados de fotografías, descripciones y referencias históricas o comunitarias. La experiencia busca que cada lugar pueda consultarse desde una vista general y también desde una ficha con información más detallada.\n\nEl proyecto debe crecer con fuentes verificables y con la participación de las comunidades relacionadas con cada contenido. La plataforma es un medio de divulgación y aprendizaje; no reemplaza los inventarios oficiales ni pretende fijar por sí sola el valor patrimonial de un sitio.',
  objetivo_proyecto = 'Promover el conocimiento y la documentación responsable del patrimonio cultural mediante un mapa interactivo con contenidos contextualizados.'
WHERE id_proyecto = 8;

UPDATE proyecto SET
  descripcioncorta_proyecto = 'Laboratorio digital para repasar procesos de biotecnología y microbiología mediante modelos, secuencias guiadas y escenarios controlados.',
  descripcionlarga_proyecto = 'El Laboratorio Virtual de Biotecnología presenta procedimientos y conceptos de genética y microbiología en un entorno donde el estudiante puede seguir pasos, identificar materiales y observar resultados simulados. El recurso favorece la preparación previa y la conversación sobre normas de bioseguridad.\n\nLas escenas son educativas y no sustituyen una práctica de laboratorio ni validan resultados experimentales. Su valor está en permitir una primera aproximación sin riesgo, reforzar vocabulario técnico y preparar preguntas para las sesiones con equipos y muestras reales.',
  objetivo_proyecto = 'Reforzar conocimientos iniciales de biotecnología mediante simulaciones guiadas que preparen al estudiante para prácticas de laboratorio.'
WHERE id_proyecto = 9;

UPDATE proyecto SET
  descripcioncorta_proyecto = 'Recorrido tridimensional del sistema solar para ubicar planetas, comparar escalas y consultar información astronómica introductoria.',
  descripcionlarga_proyecto = 'El Explorador Espacial Universitario organiza una experiencia de consulta sobre el sistema solar usando modelos tridimensionales y fichas informativas. El usuario puede recorrer los cuerpos celestes, comparar características generales y seguir una narración pensada para actividades de divulgación científica.\n\nLas distancias y tamaños se representan con escalas adaptadas a la navegación, por lo que la experiencia no debe interpretarse como una visualización proporcional completa. Las fuentes astronómicas y las fechas de actualización deben mostrarse junto con cada dato para mantener el contenido claro y responsable.',
  objetivo_proyecto = 'Acercar conceptos básicos de astronomía mediante una experiencia tridimensional que combine navegación, comparación y consulta de información.'
WHERE id_proyecto = 10;

UPDATE proyecto SET
  descripcioncorta_proyecto = 'Recorrido digital del campus que reúne espacios, servicios y actividades universitarias en una interfaz interactiva.',
  descripcionlarga_proyecto = 'El Campus Virtual Interactivo propone una forma de consultar espacios y servicios universitarios desde un entorno digital. Cada punto del recorrido puede enlazar información práctica, actividades o contenidos institucionales, de modo que el visitante encuentre una orientación inicial antes de acudir al campus o a los canales oficiales.\n\nLa experiencia debe mantenerse alineada con la información institucional vigente y contar con alternativas de navegación para quienes no utilicen gráficos 3D. Su función es orientar y divulgar; los trámites, horarios y anuncios oficiales deben confirmarse siempre en los canales autorizados de la Universidad.',
  objetivo_proyecto = 'Ofrecer una guía digital accesible para conocer espacios y servicios universitarios mediante un recorrido interactivo actualizado.'
WHERE id_proyecto = 11;

UPDATE proyecto SET
  descripcioncorta_proyecto = 'Escenario de aprendizaje que simula variables de un cultivo, como humedad, luz y nutrientes, para introducir agricultura de precisión.',
  descripcionlarga_proyecto = 'El Simulador de Agricultura Inteligente representa un cultivo en el que algunas variables pueden modificarse para observar sus efectos en el desarrollo de las plantas. Los sensores son virtuales y sirven para explicar cómo se capturan datos y cómo podrían apoyar decisiones de riego, iluminación o seguimiento.\n\nLa propuesta es educativa y no reemplaza una recomendación agronómica ni una medición en campo. Su aporte consiste en conectar IoT, programación y sostenibilidad con problemas cercanos al territorio amazónico, incentivando el análisis de datos antes de implementar soluciones físicas.',
  objetivo_proyecto = 'Relacionar IoT, análisis de datos y sostenibilidad con situaciones agrícolas mediante una simulación interactiva de variables de cultivo.'
WHERE id_proyecto = 12;

UPDATE proyecto SET
  descripcioncorta_proyecto = 'Entorno de práctica para programar comportamientos básicos de robots y observar sus movimientos en escenarios tridimensionales.',
  descripcionlarga_proyecto = 'El Laboratorio de Robótica en RA permite explorar instrucciones, sensores y respuestas de un robot simulado dentro de un escenario controlado. El estudiante puede revisar una secuencia, cambiar parámetros y observar cómo una decisión de programación modifica el movimiento o la tarea asignada.\n\nLa experiencia está pensada para introducir lógica, automatización y resolución de problemas. Los resultados pertenecen a una simulación y deben contrastarse con las limitaciones de un robot real, como el ruido de los sensores, la energía disponible, la fricción y la seguridad del entorno.',
  objetivo_proyecto = 'Fortalecer el razonamiento lógico y la comprensión de la automatización mediante prácticas de programación con robots simulados.'
WHERE id_proyecto = 13;

UPDATE proyecto SET
  descripcioncorta_proyecto = 'Experiencia educativa sobre biodiversidad marina que permite consultar especies y relaciones ecológicas en escenas tridimensionales.',
  descripcionlarga_proyecto = 'El Explorador Marino Virtual acerca al aula algunos ambientes y organismos marinos mediante modelos 3D, fichas informativas y recorridos guiados. La propuesta permite comparar adaptaciones, reconocer relaciones entre especies y conversar sobre amenazas como la contaminación o la pérdida de hábitat.\n\nEl contenido debe presentarse como material introductorio y apoyarse en fuentes científicas y de conservación. Las escenas son una representación simplificada de los ecosistemas, por lo que no sustituyen el trabajo de campo ni la consulta de colecciones o bases de datos especializadas.',
  objetivo_proyecto = 'Despertar interés por la biodiversidad marina mediante una experiencia visual que conecte especies, hábitats y conservación.'
WHERE id_proyecto = 14;

UPDATE proyecto SET
  descripcioncorta_proyecto = 'Sala digital para presentar proyectos, prototipos y experiencias de innovación desarrollados en contextos académicos de la Amazonia.',
  descripcionlarga_proyecto = 'El Museo Virtual de la Innovación Amazónica organiza una colección digital de iniciativas relacionadas con tecnología, educación, ambiente y cultura. Cada pieza puede mostrar su propósito, proceso, herramientas y aprendizajes, permitiendo que el visitante entienda tanto el resultado como el contexto en el que fue creado.\n\nLa plataforma está pensada como una vitrina editorial que puede incorporar nuevos contenidos con criterios de autoría, fecha y fuente. Presentar los trabajos como prototipos o proyectos académicos ayuda a comunicar sus alcances reales y evita confundir una demostración con una solución ya desplegada.',
  objetivo_proyecto = 'Divulgar proyectos de innovación académica de la Amazonia mediante una colección digital contextualizada, accesible y fácil de actualizar.'
WHERE id_proyecto = 15;

UPDATE noticia SET
  titulo_noticia = 'Avances en el visor UA3D',
  contenido_noticia = 'El visor UA3D se presenta como un recurso para recorrer escenas tridimensionales y consultar los proyectos publicados en el UdlaVerso. La propuesta reúne navegación, modelos visuales y fichas de contexto para que estudiantes y visitantes entiendan qué se construyó y con qué propósito.\n\nLas mejoras descritas corresponden a una línea de trabajo del proyecto: optimizar la navegación, organizar los recursos y facilitar la consulta desde distintos dispositivos. La experiencia debe complementarse con información técnica y pedagógica de cada proyecto, ya que un visor no sustituye la explicación ni la validación de los contenidos.'
WHERE id_noticia = 1;

UPDATE noticia SET
  titulo_noticia = 'Islas de aprendizaje para explorar la biodiversidad',
  contenido_noticia = 'Las Islas de Aprendizaje proponen pequeños escenarios interactivos para conversar sobre biodiversidad, relaciones entre especies y cuidado del ambiente. Cada isla puede combinar modelos, textos breves y preguntas que orienten la observación.\n\nEl material está pensado como apoyo para actividades de clase y divulgación. Sus representaciones son simplificadas, por lo que deben acompañarse de fuentes, ejemplos locales y la orientación de docentes o especialistas cuando se aborden temas de conservación.'
WHERE id_noticia = 2;

UPDATE noticia SET
  titulo_noticia = 'El UdlaVerso reúne experiencias de innovación educativa',
  contenido_noticia = 'El UdlaVerso reúne proyectos que exploran el uso de realidad aumentada, modelado 3D y recursos interactivos en contextos de aprendizaje. La colección permite consultar la idea central de cada propuesta, sus herramientas y el tipo de experiencia que busca construir.\n\nEl portal funciona como espacio de documentación y divulgación de prototipos académicos. Presentar cada iniciativa con su alcance, autoría y estado de desarrollo ayuda a reconocer el trabajo realizado sin confundir una demostración tecnológica con un producto institucional terminado.'
WHERE id_noticia = 3;

UPDATE noticia SET
  titulo_noticia = 'Realidad aumentada como apoyo para aprender biología',
  contenido_noticia = 'Los modelos de realidad aumentada pueden ayudar a observar estructuras biológicas desde distintos ángulos y a relacionar una explicación con una representación tridimensional. En el UdlaVerso, esta idea se aplica a experiencias sobre anatomía, tejidos y sistemas que pueden utilizarse como complemento de una clase.\n\nLa visualización facilita la conversación y la identificación de partes, pero no reemplaza el material de estudio ni las prácticas de laboratorio. La calidad de la experiencia depende de que los modelos estén documentados y de que la actividad tenga un propósito pedagógico claro.'
WHERE id_noticia = 4;

UPDATE noticia SET
  titulo_noticia = 'Una mirada interactiva a los ecosistemas amazónicos',
  contenido_noticia = 'Las simulaciones tridimensionales permiten representar algunas relaciones entre flora, fauna y condiciones ambientales de un ecosistema. Esta línea de trabajo del UdlaVerso busca ofrecer un punto de partida para hablar sobre biodiversidad amazónica, cambios en el entorno y responsabilidad ambiental.\n\nLos escenarios tienen una finalidad educativa y no pretenden reproducir toda la complejidad de un ecosistema real. Para enriquecer la experiencia, pueden acompañarse con datos de campo, fuentes científicas y ejemplos de las comunidades y territorios de la región.'
WHERE id_noticia = 5;

UPDATE noticia SET
  titulo_noticia = 'Realidad virtual como recurso para el aprendizaje',
  contenido_noticia = 'La realidad virtual puede ofrecer entornos controlados para recorrer un laboratorio, visualizar un proceso o practicar una secuencia antes de enfrentarse a una situación real. En el contexto del UdlaVerso, estas experiencias se plantean como recursos complementarios para explicar contenidos y estimular la participación.\n\nSu incorporación requiere considerar accesibilidad, disponibilidad de dispositivos, duración de la actividad y acompañamiento docente. La tecnología aporta valor cuando responde a una necesidad de aprendizaje concreta y cuando se integra con otras estrategias de clase.'
WHERE id_noticia = 6;

UPDATE noticia SET
  titulo_noticia = 'El portal organiza recursos para la colaboración académica',
  contenido_noticia = 'El UdlaVerso cuenta con una estructura para presentar proyectos y reunir información sobre sus objetivos, herramientas y autores. Esta organización facilita que estudiantes y docentes consulten avances, encuentren experiencias relacionadas y comuniquen mejor el proceso detrás de cada prototipo.\n\nUna plataforma colaborativa necesita reglas claras para publicar, revisar y actualizar contenidos. Por eso, además de las funciones técnicas, es importante definir permisos, responsables y criterios de protección de datos antes de ampliar su uso a nuevos equipos o dependencias.'
WHERE id_noticia = 7;

UPDATE noticia SET
  titulo_noticia = 'Exploración de experiencias de realidad extendida',
  contenido_noticia = 'La realidad extendida reúne recursos de realidad aumentada, virtual y mixta para relacionar objetos digitales con espacios de exploración. El UdlaVerso utiliza esta idea como marco para presentar prototipos que combinan escenas, modelos 3D y narrativas interactivas.\n\nCada modalidad tiene requisitos y posibilidades diferentes. La selección debe responder al contenido, al dispositivo disponible y a la actividad que se quiere proponer, procurando que la experiencia siga siendo comprensible para quienes acceden desde una pantalla convencional.'
WHERE id_noticia = 8;

UPDATE noticia SET
  titulo_noticia = 'Formación docente para integrar tecnologías inmersivas',
  contenido_noticia = 'La integración de tecnologías inmersivas en el aula requiere algo más que conocer una herramienta. También implica definir un objetivo de aprendizaje, preparar los recursos, orientar la interacción y evaluar si la experiencia ayudó a comprender el tema.\n\nLos contenidos del UdlaVerso pueden servir como referencia para que docentes y estudiantes conversen sobre estas posibilidades. La adopción debe hacerse de manera gradual, teniendo en cuenta accesibilidad, conectividad, tiempo de clase y acompañamiento durante el uso.'
WHERE id_noticia = 9;

UPDATE noticia SET
  titulo_noticia = 'Muestra virtual de proyectos estudiantiles',
  contenido_noticia = 'La muestra virtual de proyectos estudiantiles reúne experiencias que combinan programación, diseño, ciencia y comunicación. El recorrido permite conocer la pregunta o necesidad que dio origen a cada propuesta, observar una parte del resultado y consultar las herramientas utilizadas.\n\nAdemás de exhibir una interfaz o un modelo 3D, una muestra académica debe comunicar el proceso: qué se logró, qué queda pendiente y qué aprendizajes obtuvo el equipo. Esta información ayuda a valorar el trabajo estudiantil con expectativas claras y cercanas a su estado real de desarrollo.'
WHERE id_noticia = 10;
