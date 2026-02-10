# Memoria del Proyecto: ClearTime
**Módulo:** Desarrollo de Interfaces  
**Ciclo:** 2º DAM  
**Alumno:** [Nombre del Alumno]  
**Fecha:** 10 de febrero de 2026

---

## 1. Definición de Requisitos Visuales

El objetivo principal del diseño de **ClearTime** era crear una interfaz limpia, accesible y alegre para la gestión de horarios y fichajes laborales.

Los pilares de nuestro diseño original eran:
*   **Paleta de colores distintiva:** Uso de un amarillo suave (`AppColors.primaryYellow`) como fondo para reducir la fatiga visual, contrastado con un azul sólido (`AppColors.primaryBlue`) para elementos interactivos principales y toques de rosa (`AppColors.primaryPink`) para acciones secundarias o destacados.
*   **Legibilidad:** Tipografía clara y espaciados generosos (`Padding` de 24.0 en la mayoría de contenedores) para evitar la sensación de agobio de las apps de gestión tradicionales.
*   **Formas amigables:** Uso extensivo de bordes redondeados (`BorderRadius.circular(16)`) en tarjetas, botones e inputs para transmitir cercanía.

En la implementación con Flutter, hemos trasladado estos valores directamente al `ThemeData` de la aplicación, asegurando que cualquier nuevo widget herede automáticamente esta identidad visual.

## 2. Tabla de Implementación

A continuación, se detalla la correspondencia entre el diseño planteado en el primer trimestre y el prototipo funcional actual.

| Componente | Estado | Justificación Técnica / Comentarios |
| :--- | :--- | :--- |
| **Pantalla de Login** | ✅ Idéntico | Se ha mantenido la estructura central. Como mejora técnica, hemos implementado un **LayoutBuilder** que adapta el diseño a una fila (row) en pantallas apaisadas (tablets/escritorio) y columna en móviles, mejorando la usabilidad multiplataforma. |
| **Barra de Navegación** | 🛠 Modificado | En el diseño original era una barra sólida. En la implementación, hemos optado por un efecto **Glassmorphism** (vidrio esmerilado) usando `BackdropFilter` y `BoxDecoration` con opacidad. **Motivo:** Mejora la estética moderna y da sensación de profundidad sobre el contenido desplazable. |
| **Menú Principal** | ✅ Idéntico | Se ha implementado un `SliverGrid` para asegurar un rendimiento óptimo con muchos elementos de menú. Los iconos y colores coinciden 100% con la guía de estilo. |
| **Gestión de Navegación** | 🛠 Modificado | Hemos añadido una animación `Twist` (animación implícita) en el logo del Login y transiciones suaves (`Curves.easeInOut`) en el `PageView` del Home, algo que no se podía apreciar en los bocetos estáticos de Figma. |
| **Inputs de Texto** | ✅ Idéntico | Se han creado estilos personalizados en `InputDecorationTheme` para replicar exactamente los bordes y estados de foco (azul más grueso) definidos en el diseño. |

## 3. Desarrollo y Reevaluación

Durante la fase de desarrollo en Flutter, nos hemos encontrado con situaciones que nos han obligado a reevaluar ciertas decisiones de diseño para aprovechar mejor las capacidades del framework:

### Arquitectura de Navegación
Originalmente pensamos en una navegación lineal simple. Sin embargo, al implementar la app, nos dimos cuenta de que el usuario necesita acceder rápidamente a las secciones principales (Calendario, Ficha, Perfil) sin perder el contexto.
*   **Decisión:** Implementar un `PageView` controlado por una `BottomNavigationBar`. Esto permite deslizar lateralmente entre pantallas principales con un gesto natural (swipe), mejorando la fluidez respecto al diseño "click-to-navigate".

### Interactividad y Feedback
El diseño estático no mostraba qué pasaba al interactuar.
*   **Evolución:** Hemos añadido `MaterialScrollBehavior` para permitir el arrastre con ratón en versiones de escritorio/web, y efectos de `InkWell` (ondas al tocar) en los botones para dar feedback táctil inmediato, algo crucial para la experiencia de usuario en Android.

### Animaciones
Para hacer la entrada a la aplicación más acogedora, implementamos una animación de entrada (`TweenAnimationBuilder`) en el logo de la pantalla de carga y login. Esto no estaba en los requisitos iniciales, pero añade un nivel de pulido profesional que diferencia nuestro prototipo.

## 4. Dificultades en el Traslado

Pasar de Figma a Flutter ha presentado retos interesantes:

1.  **Gestión del Teclado en Móvil:**
    *   *Problema:* Al pulsar en los campos de texto del login, el teclado virtual tapaba el botón de "Entrar".
    *   *Solución:* Envolver el contenido en un `SingleChildScrollView` y usar `SafeArea`, asegurando que todo el contenido sea accesible incluso en pantallas pequeñas.

2.  **Sombras y Elevación:**
    *   *Problema:* Las sombras personalizadas en Figma eran complejas de replicar exactamente con la propiedad `elevation` de Material.
    *   *Solución:* Utilizamos `BoxShadow` dentro de `BoxDecoration` para tener un control granular sobre el color, radio de difuminado y offset de la sombra, logrando el efecto "tierna" que buscábamos (sombras azuladas suaves en lugar de negras duras).

3.  **Responsividad:**
    *   *Problema:* El diseño se veía bien en el emulador de Pixel, pero se deformaba en tablets.
    *   *Solución:* Uso de `LayoutBuilder` y `ConstrainedBox` en el Login para limitar el ancho máximo del contenido en pantallas grandes, evitando que los formularios se "estiren" excesivamente.

## Conclusión

El prototipo funcional de **ClearTime** cumple con los objetivos de diseño marcados: es funcional, estéticamente fiel a la marca y técnicamente robusto gracias al uso de las mejores prácticas de Flutter (State Management sencillo, Widgets modulares y Tematización global). Hemos ido un paso más allá de lo estático, dotando a la aplicación de vida mediante animaciones y transiciones fluidas.
