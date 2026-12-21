-- TortoiseForever Selfbot Panel — Spanish (Mexico) translation. Credits: Tempritscher
-- Key = the English text in the add-on, value = the translation. A missing key is shown in English.
-- Keep the %s / %d placeholders and \n line breaks. The commands sent to the server are never translated.

TFSP_LOCALES = TFSP_LOCALES or {}
-- Mexican Spanish: the Spanish (Spain) texts, with these words changed
TFSP_LOCALES.esMX = setmetatable({
    ["In combat: press Enter to send %s"] = "En combate: presiona Intro para enviar %s",
    ["The server does not answer on the add-on channel. The panel now uses chat commands; click the switch again."] = "El servidor no responde en el canal de accesorios. El panel usa ahora comandos de chat; vuelve a hacer clic en el interruptor.",
    ["Press Ctrl+C to copy the link, then paste it into your browser."] = "Presiona Ctrl+C para copiar el enlace y pégalo en tu navegador.",
    ["Buy Me a Coffee"] = "Invítame un café",
    ["Ready. Hover any switch to see what it does."] = "Listo. Pasa el mouse por un interruptor para ver qué hace.",
    ["Not known yet: the server has not answered. Click Refresh, or start the self bot."] = "Aún desconocido: el servidor no ha respondido. Haz clic en Actualizar o activa el self-bot.",
    ["Click Refresh List to ask the server."] = "Haz clic en Actualizar lista para preguntarle al servidor.",
    ["Click Ask the Server. The answer also appears in your chat."] = "Haz clic en Preguntar al servidor. La respuesta aparece también en tu chat.",
    ["Left click: window on / off. Right click: self bot on / off. Shift + right click: these settings. Drag it around the minimap."] = "Clic izquierdo: ventana sí/no. Clic derecho: self-bot sí/no. Shift + clic derecho: estos ajustes. Arrástralo alrededor del minimapa.",
    ["Sends every switch as a .bot self chat command instead of the hidden add-on channel. Only for servers whose bot module does not answer on the add-on channel. In combat the command waits in the chat box for Enter."] = "Envía cada interruptor como comando de chat .bot self en lugar del canal oculto de accesorios. Solo para servidores cuyo módulo de bots no responde en el canal de accesorios. En combate el comando espera en el chat a que presiones Intro.",
    ["Left click: open / close the window.\nRight click: self bot on / off.\nShift + right click: settings.\nDrag: move the button."] = "Clic izquierdo: abrir / cerrar la ventana.\nClic derecho: self-bot sí / no.\nShift + clic derecho: ajustes.\nArrastrar: mover el botón.",
    ["Press the key, the server picks the next spell of your rotation and casts it on your target: one spell per press, in combat too. It works for every class.\n1. Pick a row below.  2. Bind Key: press the key you want, or Make Macro: drop the macro on an action bar.  3. Select an enemy and press it again and again."] = "Presiona la tecla, el servidor elige el siguiente hechizo de tu rotación y lo lanza a tu objetivo: un hechizo por pulsación, también en combate. Funciona con todas las clases.\n1. Elige una fila abajo.  2. Asignar tecla: presiona la tecla que quieras, o Crear macro: suelta la macro en una barra de acción.  3. Selecciona un enemigo y presiónala una y otra vez.",
    ["Click, then press the key (Shift, Ctrl and Alt combinations and mouse buttons 3 to 5 work too). Esc cancels."] = "Haz clic y presiona la tecla (también con Mayús, Ctrl y Alt, y los botones 3 a 5 del mouse). Esc cancela.",
    ["Press the key for %s"] = "Presiona la tecla para %s",
}, { __index = TFSP_LOCALES.esES })
