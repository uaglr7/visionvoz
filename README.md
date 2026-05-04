# VisionVoz — Prototipo PIA

**Tema:** Inclusión de Adultos Mayores con Discapacidad Visual.

Single Page Application accesible (WCAG) construida con **HTML5 + Tailwind CSS (CDN) + JavaScript puro**. Simula un asistente de visión artificial con salida por voz (Text-to-Speech) y comandos de voz (Speech Recognition).

## Cómo ejecutarlo

> ⚠ **Importante:** el reconocimiento de voz (botón VOZ) **NO funciona si abres el HTML con doble clic** (`file://`).
> Chrome/Edge envían el audio a un servicio en la nube y exigen `http://` o `https://`.
> Por eso ves *"Error de red en el reconocimiento"* o el micrófono no captura nada.

### Forma recomendada (con voz funcionando)

1. Doble clic en **`serve.bat`** dentro de `PIA P CREAT`.
2. Se abrirá automáticamente **http://localhost:8000/index.html** en tu navegador por defecto.
3. Acepta el permiso de micrófono (icono de candado en la barra de direcciones).
4. Para detener el servidor, cierra la ventana negra o presiona `Ctrl+C`.

`serve.bat` usa Python si está instalado; si no, usa `npx http-server` (Node.js). Si no tienes ninguno, instala [Python](https://www.python.org/downloads/) o usa la extensión **Live Server** de VS Code (clic derecho en `index.html` → *Open with Live Server*).

### Forma rápida (solo escaneo, sin voz)

Doble clic en `index.html`. Funcionarán el escaneo simulado, el TTS (la voz que habla) y los botones AYUDA / REPETIR / PARAR. **Solo el botón VOZ requiere el servidor local.**

> Navegadores recomendados: **Google Chrome** o **Microsoft Edge** (escritorio o Android). Firefox no soporta `SpeechRecognition`.

### Si Edge muestra "Error de red"

Ese error viene del servicio externo de reconocimiento de voz, no del codigo del prototipo.
La app ahora reintenta automaticamente con varios idiomas (`es-ES`, `es-MX`, `es-US`).
Si Edge sigue fallando, se activa un **Modo demostracion de voz** con botones:

- **Dije: AYUDA** → simula que el usuario dijo "Ayuda" y reproduce las instrucciones por audio.
- **Dije: ESCANEAR** → simula que el usuario dijo "Escanear" y ejecuta el escaneo.

Para intentar que Edge reconozca voz real:

- Abre la app desde `http://localhost:8000/index.html`, no desde `file://`.
- Revisa el candado de la barra de direcciones y permite el microfono.
- Verifica que Windows permita microfono a Edge: **Configuracion > Privacidad > Microfono**.
- Desactiva temporalmente VPN, proxy o firewall escolar si bloquean servicios de voz.

## Funcionalidades

- **Botón ESCANEAR (gigante, amarillo):** simula una cámara escaneando durante ~2.5 s y luego anuncia por voz:
  *"Objeto detectado: Frasco de medicina. Paracetamol 500 mg. Tome una tableta cada 8 horas."*
- **Botón VOZ:** activa el reconocimiento de voz. Comandos soportados:
  - `Ayuda` → reproduce las instrucciones de uso.
  - `Escanear` / `cámara` / `qué es esto` → dispara el escaneo.
  - `Repetir` → repite el último mensaje.
  - `Parar` / `detener` → detiene el audio.
- **Botón AYUDA / REPETIR / PARAR:** acceso directo por pantalla.
- **Botón A+ / A-:** aumenta el tamaño del texto.
- **Atajos de teclado:** `Espacio` = escanear, `H` = ayuda, `R` = repetir, `S` = parar, `V` = voz.

## Accesibilidad (WCAG)

- Alto contraste (negro / amarillo `#FFD60A` / blanco).
- Botones gigantes con áreas táctiles ≥ 88 px.
- Tipografía **Atkinson Hyperlegible** (diseñada para baja visión).
- `aria-label`, `aria-live`, `role="status"` y enlace *Saltar al contenido*.
- Foco visible reforzado y soporte de `prefers-reduced-motion`.
- Diseño Mobile First.

## Estructura

```
PIA P CREAT/
├── index.html    # Aplicación completa (HTML + Tailwind CDN + JS)
├── serve.bat     # Servidor local con doble clic (necesario para la voz)
└── README.md     # Este archivo
```

## Capturas para el reporte

Se recomienda capturar:
1. Pantalla inicial (cámara lista).
2. Estado *Escaneando…* (línea amarilla animada).
3. Resultado del escaneo con el texto del medicamento.
4. Botón VOZ en estado *ESCUCHANDO* (rojo pulsante).
5. Vista con texto agrandado (A+).
