# Restaurant Brain
## Sistema de Inteligencia Operativa para Restaurantes
### Módulo de RestaurantMind OS · The Pulse

---

## Qué es esto

Restaurant Brain es un sistema que convierte la experiencia acumulada de tu restaurante en inteligencia que puedes usar.

La mayoría de los restauradores tienen décadas de conocimiento en la cabeza — qué funciona con el equipo, qué platos venden más, qué proveedores fallan, qué errores se repiten. El problema es que ese conocimiento es **invisible**: no está documentado, no es analizable, y cuando algo falla vuelves a cero.

Restaurant Brain captura esa experiencia en un sistema estructurado y usa Inteligencia Artificial para analizarla y encontrar patrones que tú no puedes ver porque estás demasiado dentro del negocio.

---

## Los 3 componentes del sistema

### 1. El Vault (tu memoria)
Una carpeta en tu ordenador con archivos de texto organizados. Es donde vive todo el conocimiento del negocio: notas diarias, decisiones, datos del equipo, menú, números. No es una app, no depende de ningún servidor externo, es tuya.

### 2. Claude AI (el cerebro analítico)
Una inteligencia artificial que puede leer todo tu vault simultáneamente y encontrar patrones que tú no ves. A diferencia de buscar en Google o preguntarle a un consultor, Claude conoce **tu** contexto específico porque lo tiene todo documentado.

### 3. Los Comandos (los protocolos)
9 instrucciones predefinidas que le dicen al AI exactamente qué analizar y cómo. Son protocolos consistentes — cada vez que ejecutas `/r-emerge` hace lo mismo, lo que permite comparar resultados a lo largo del tiempo.

---

## Instalación (un solo comando)

### Requisitos previos
- **Obsidian** (gratuito): [obsidian.md](https://obsidian.md) — para ver y editar el vault
- **Claude** (de pago): [claude.ai/download](https://claude.ai/download) — el Plan Pro es suficiente
- **Terminal** (ya lo tienes en Mac o Windows)

### Instalar
Abre Terminal y ejecuta:

```bash
bash <(curl -s https://[URL-DE-DISTRIBUCIÓN]/install.sh)
```

*(Si Roberto te ha enviado el archivo directamente):*
```bash
bash ~/Downloads/restaurant-brain-install.sh
```

El instalador te hace 5 preguntas (nombre del restaurante, tu nombre, dónde crear la carpeta...) y en menos de 2 minutos tienes el sistema completo listo.

---

## Qué se instala exactamente

### En tu ordenador (el vault)
```
[Tu-Restaurante]-Brain/
├── 00_CEREBRO/
│   ├── CLAUDE.md          ← Contexto del AI (configurado con tu info)
│   └── VISION.md          ← A dónde va tu restaurante
├── 10_OPERACIONES/
│   └── DAILY_NOTES/       ← Una nota por día (hábito central del sistema)
├── 20_NUMEROS/
│   └── KPIs/              ← Tus métricas clave
├── 30_EQUIPO/
│   └── PERFILES/          ← Un archivo por persona de tu equipo
├── 40_MENU/
│   ├── CARTA_ACTUAL/      ← Tu carta con food cost
│   └── RENDIMIENTO/       ← Qué se vende, qué no
├── 50_CLIENTES/           ← Feedback y segmentos
├── 60_PROVEEDORES/        ← Fichas de proveedores
└── 90_ESTRATEGIA/
    ├── DECISIONES/        ← Cada decisión importante documentada
    └── HIPOTESIS/         ← Tus creencias sobre el negocio
```

### En tu Terminal (los comandos)
9 comandos que puedes usar desde Claude:

| Comando | Cuándo usarlo | Tiempo |
|---------|---------------|--------|
| `/r-dia` | Cada mañana antes de empezar | 2 min |
| `/r-cierre` | Cada noche después del servicio | 5 min |
| `/r-semana` | Cada lunes | 10 min |
| `/r-emerge` | Una vez al mes | 8 min |
| `/r-decision [desc]` | Cuando tomas una decisión importante | 3 min |
| `/r-equipo` | Cuando hay fricción en el equipo | 5 min |
| `/r-menu` | Antes de cambiar la carta | 5 min |
| `/r-numeros` | Revisión financiera mensual | 5 min |
| `/r-punto-ciego [dec]` | Antes de decidir algo grande | 5 min |

---

## Cómo funciona en la práctica

### Flujo diario (10 minutos en total)

**Mañana (2 minutos)**
Abres Terminal, escribes `claude`, ejecutas `/r-dia`. El sistema te dice qué pasó ayer, qué quedó pendiente, y cuáles son tus 3 prioridades de hoy. Si llevas datos en el vault, también te lanza alertas si hay algo que merece atención.

**Noche (5-8 minutos)**
Después del servicio, ejecutas `/r-cierre`. El sistema te hace 6 preguntas simples: cuántos cubiertos, algo del equipo, alguna incidencia, decisiones del día, para mañana. Con tus respuestas crea automáticamente la nota del día.

**Eso es todo.** El sistema hace el resto con lo que le das.

### Qué pasa con el tiempo

| Días de uso | Qué gana el sistema |
|-------------|---------------------|
| 7 días | Primeros patrones detectables |
| 30 días | Análisis completo de equipo y menú |
| 90 días | El sistema anticipa problemas antes que tú |
| 6 meses | Decisiones estratégicas con base de datos real |

---

## Por qué Obsidian y no una app

**Es tuyo.** Todo son archivos de texto en tu ordenador. Si mañana Obsidian cierra, tus archivos siguen ahí y puedes abrirlos con cualquier editor.

**Es simple.** No hay funcionalidades que aprender. Markdown es texto con asteriscos para negritas. Si puedes escribir un WhatsApp, puedes usar este sistema.

**Es potente con el AI.** Claude puede leer todos los archivos de texto del vault. Si fuera una app propietaria, el AI no tendría acceso.

**No tiene coste mensual.** Obsidian es gratis para uso personal. El único coste es Claude Pro (~20€/mes), que probablemente ya tienes.

---

## Preguntas Frecuentes

**¿Cuánto tiempo lleva al día?**
7-10 minutos. El `/r-cierre` son 5 minutos después del servicio. El `/r-dia` son 2 minutos por la mañana. Los análisis más profundos (`/r-emerge`, `/r-semana`) son opcionales y semanales/mensuales.

**¿Qué pasa si un día no escribo la nota?**
Nada grave. El sistema funciona con los datos que tiene. Si llevas 3 semanas sin escribir, simplemente habrá un gap en el análisis. No se "rompe" nada.

**¿Necesito saber programar?**
No. La instalación es un comando de Terminal que puedes copiar y pegar. Las notas son texto normal. Los comandos se ejecutan escribiendo `/r-dia` en Claude.

**¿Es seguro? ¿Quién ve mis datos?**
Tus notas viven en tu ordenador. Claude las lee solo cuando ejecutas un comando — y solo durante esa sesión. No hay ningún servidor que almacene el contenido de tu vault.

**¿Funciona en Windows?**
Sí. Obsidian tiene versión Windows. El instalador funciona en Terminal de Windows (WSL recomendado) o Git Bash. Claude funciona igual en todos los sistemas.

---

## Soporte

Este módulo es parte de **RestaurantMind OS** y **The Pulse**.

Si tienes dudas durante la instalación o el uso, plantéalas en la comunidad del programa.

---

*Restaurant Brain v1.0*
*RestaurantMind OS · The Pulse · Roberto Brisciani*
