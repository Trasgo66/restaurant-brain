#!/bin/bash

# ============================================================
# RESTAURANT BRAIN — Instalador Automático
# Sistema de Inteligencia para Restaurantes
# Módulo de RestaurantMind OS / The Pulse
# ============================================================
# Versión: 1.0
# Autor: Roberto Brisciani
# ============================================================

set -e

# ─── COLORES ───────────────────────────────────────────────
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
BLUE='\033[0;34m'
CYAN='\033[0;36m'
BOLD='\033[1m'
NC='\033[0m'

# ─── BANNER ────────────────────────────────────────────────
clear
echo ""
echo -e "${CYAN}${BOLD}"
echo "  ██████╗ ███████╗███████╗████████╗ █████╗ ██╗   ██╗██████╗  █████╗ ███╗   ██╗████████╗"
echo "  ██╔══██╗██╔════╝██╔════╝╚══██╔══╝██╔══██╗██║   ██║██╔══██╗██╔══██╗████╗  ██║╚══██╔══╝"
echo "  ██████╔╝█████╗  ███████╗   ██║   ███████║██║   ██║██████╔╝███████║██╔██╗ ██║   ██║   "
echo "  ██╔══██╗██╔══╝  ╚════██║   ██║   ██╔══██║██║   ██║██╔══██╗██╔══██║██║╚██╗██║   ██║   "
echo "  ██║  ██║███████╗███████║   ██║   ██║  ██║╚██████╔╝██║  ██║██║  ██║██║ ╚████║   ██║   "
echo "  ╚═╝  ╚═╝╚══════╝╚══════╝   ╚═╝   ╚═╝  ╚═╝ ╚═════╝ ╚═╝  ╚═╝╚═╝  ╚═╝╚═╝  ╚═══╝   ╚═╝   "
echo ""
echo "  ██████╗ ██████╗  █████╗ ██╗███╗   ██╗"
echo "  ██╔══██╗██╔══██╗██╔══██╗██║████╗  ██║"
echo "  ██████╔╝██████╔╝███████║██║██╔██╗ ██║"
echo "  ██╔══██╗██╔══██╗██╔══██║██║██║╚██╗██║"
echo "  ██████╔╝██║  ██║██║  ██║██║██║ ╚████║"
echo "  ╚═════╝ ╚═╝  ╚═╝╚═╝  ╚═╝╚═╝╚═╝  ╚═══╝"
echo -e "${NC}"
echo -e "${BOLD}  Sistema de Inteligencia para Restaurantes${NC}"
echo -e "  Módulo de RestaurantMind OS · The Pulse"
echo ""
echo -e "${YELLOW}  Tu restaurante lleva años acumulando experiencia.${NC}"
echo -e "${YELLOW}  Este sistema la convierte en inteligencia que puedes usar.${NC}"
echo ""
echo "  ─────────────────────────────────────────────────────"
echo ""

# ─── VERIFICAR PREREQUISITOS ───────────────────────────────
echo -e "${BOLD}[1/5] Verificando requisitos...${NC}"
echo ""

# Verificar Claude CLI
if command -v claude &> /dev/null; then
    echo -e "  ${GREEN}✓${NC} Claude CLI instalado"
else
    echo -e "  ${YELLOW}⚠${NC}  Claude CLI no detectado"
    echo ""
    echo -e "  Para instalar Claude CLI:"
    echo -e "  ${CYAN}npm install -g @anthropic-ai/claude-code${NC}"
    echo ""
    echo -e "  ${YELLOW}Puedes continuar la instalación del vault ahora.${NC}"
    echo -e "  ${YELLOW}Instala Claude CLI después y los comandos ya estarán listos.${NC}"
    echo ""
fi

# Verificar que existe ~/.claude/commands/
if [ ! -d "$HOME/.claude/commands" ]; then
    mkdir -p "$HOME/.claude/commands"
    echo -e "  ${GREEN}✓${NC} Carpeta de comandos Claude creada"
else
    echo -e "  ${GREEN}✓${NC} Carpeta de comandos Claude encontrada"
fi

echo ""

# ─── CONFIGURACIÓN ─────────────────────────────────────────
echo -e "${BOLD}[2/5] Configuración de tu restaurante...${NC}"
echo ""

# Nombre del restaurante
echo -e "  ${CYAN}¿Cómo se llama tu restaurante?${NC}"
read -p "  > " RESTAURANT_NAME
RESTAURANT_SLUG=$(echo "$RESTAURANT_NAME" | tr '[:upper:]' '[:lower:]' | tr ' ' '-' | tr -cd 'a-z0-9-')

# Nombre del dueño
echo ""
echo -e "  ${CYAN}¿Tu nombre?${NC}"
read -p "  > " OWNER_NAME

# Tipo de negocio
echo ""
echo -e "  ${CYAN}¿Qué tipo de restaurante es?${NC} (ej: pizzería napolitana, restaurante italiano, tapas bar)"
read -p "  > " RESTAURANT_TYPE

# Perfil del dueño
echo ""
echo -e "  ${CYAN}¿Cuál es tu situación actual?${NC}"
echo "  1) Quiero delegar más — tengo equipo pero sigo siendo imprescindible"
echo "  2) Quiero escalar — quiero abrir más locales o aumentar facturación"
echo "  3) Ambas — delegar primero, luego escalar"
read -p "  Elige (1/2/3): " PROFILE_NUM
case $PROFILE_NUM in
    1) PROFILE="delegation" ;;
    2) PROFILE="scale" ;;
    *) PROFILE="both" ;;
esac

# Facturación aproximada
echo ""
echo -e "  ${CYAN}Facturación anual aproximada (para calibrar el sistema):${NC}"
echo "  1) 300K - 500K €/año"
echo "  2) 500K - 1M €/año"
echo "  3) Más de 1M €/año"
read -p "  Elige (1/2/3): " REVENUE_TIER

# Ubicación del vault
echo ""
echo -e "  ${CYAN}¿Dónde quieres crear el vault de tu restaurante?${NC}"
echo -e "  Dejar vacío para usar: ${YELLOW}$HOME/Documents/${RESTAURANT_NAME}-Brain${NC}"
read -p "  > " VAULT_BASE
if [ -z "$VAULT_BASE" ]; then
    VAULT_PATH="$HOME/Documents/${RESTAURANT_NAME}-Brain"
else
    VAULT_PATH="${VAULT_BASE%/}/${RESTAURANT_NAME}-Brain"
fi

echo ""
echo -e "  ${GREEN}✓${NC} Configuración completada"
echo ""
echo -e "  ${BOLD}Resumen:${NC}"
echo -e "  • Restaurante: ${CYAN}$RESTAURANT_NAME${NC}"
echo -e "  • Dueño: ${CYAN}$OWNER_NAME${NC}"
echo -e "  • Tipo: ${CYAN}$RESTAURANT_TYPE${NC}"
echo -e "  • Vault: ${CYAN}$VAULT_PATH${NC}"
echo ""
read -p "  ¿Todo correcto? Pulsa Enter para continuar o Ctrl+C para cancelar..."

# ─── CREAR ESTRUCTURA DEL VAULT ────────────────────────────
echo ""
echo -e "${BOLD}[3/5] Creando estructura del vault...${NC}"
echo ""

TODAY=$(date +%Y-%m-%d)
DAY_NAME=$(date +"%A %d de %B %Y" | LC_ALL=es_ES.UTF-8 date +"%A %d de %B %Y" 2>/dev/null || date +"%Y-%m-%d")

# Crear carpetas
FOLDERS=(
    "00_CEREBRO"
    "10_OPERACIONES/DAILY_NOTES"
    "10_OPERACIONES/INCIDENCIAS"
    "10_OPERACIONES/PROTOCOLOS"
    "10_OPERACIONES/TURNOS"
    "20_NUMEROS/VENTAS"
    "20_NUMEROS/COSTES"
    "20_NUMEROS/KPIs"
    "30_EQUIPO/PERFILES"
    "30_EQUIPO/FORMACION"
    "30_EQUIPO/CONVERSACIONES"
    "30_EQUIPO/PROCEDIMIENTOS"
    "40_MENU/CARTA_ACTUAL"
    "40_MENU/RENDIMIENTO"
    "40_MENU/IDEAS"
    "50_CLIENTES/FEEDBACK"
    "50_CLIENTES/SEGMENTOS"
    "60_PROVEEDORES"
    "90_ESTRATEGIA/PROYECTOS"
    "90_ESTRATEGIA/DECISIONES"
    "90_ESTRATEGIA/HIPOTESIS"
    ".obsidian"
)

for folder in "${FOLDERS[@]}"; do
    mkdir -p "$VAULT_PATH/$folder"
done

echo -e "  ${GREEN}✓${NC} Estructura de carpetas creada (${#FOLDERS[@]} directorios)"

# ─── CREAR ARCHIVOS BASE ────────────────────────────────────

# CLAUDE.md — El contexto central del AI
cat > "$VAULT_PATH/00_CEREBRO/CLAUDE.md" << CLAUDEEOF
# ${RESTAURANT_NAME} — Contexto para AI

## Quién Soy
**${OWNER_NAME}**, dueño y/o director de **${RESTAURANT_NAME}** (${RESTAURANT_TYPE}).

## Mi Situación
$(if [ "$PROFILE" = "delegation" ]; then echo "Quiero delegar más. Tengo equipo pero sigo siendo imprescindible en demasiadas decisiones. Mi objetivo es que el restaurante funcione sin que yo tenga que estar en todo."; elif [ "$PROFILE" = "scale" ]; then echo "Quiero escalar. El restaurante funciona bien y quiero crecer — más facturación, más locales, o ambas. Mi objetivo es construir un sistema replicable."; else echo "Quiero primero delegar (que el restaurante funcione sin mí en el día a día) y después escalar. Son los dos objetivos en ese orden."; fi)

## Mi Restaurante
- **Nombre:** ${RESTAURANT_NAME}
- **Tipo:** ${RESTAURANT_TYPE}
- **Facturación:** $(case $REVENUE_TIER in 1) echo "300K-500K €/año" ;; 2) echo "500K-1M €/año" ;; 3) echo "Más de 1M €/año" ;; esac)

## Este Vault
Este vault es mi sistema de inteligencia operativa. Contiene:
- \`10_OPERACIONES/DAILY_NOTES/\` → Log diario del restaurante
- \`20_NUMEROS/\` → Ventas, costes, KPIs
- \`30_EQUIPO/\` → Perfiles, formación, conversaciones clave
- \`40_MENU/\` → Carta actual, rendimiento, ideas
- \`50_CLIENTES/\` → Feedback, segmentos
- \`60_PROVEEDORES/\` → Fichas de proveedores
- \`90_ESTRATEGIA/\` → Proyectos, decisiones documentadas, hipótesis
- \`00_CEREBRO/\` → Este archivo + memoria del sistema

## Cómo Ayudarme
- Cuando analices el negocio, usa SIEMPRE la información real del vault
- No inventes datos — si no hay datos, dímelo y dime qué capturar
- Sé directo. No me des rodeos. Tengo un negocio que gestionar
- Enfócate en lo accionable: qué hago mañana a primera hora

## Mis Comandos
- \`/r-dia\` → Resumen ejecutivo del día
- \`/r-emerge\` → Ideas latentes del negocio
- \`/r-semana\` → Review semanal
- \`/r-decision\` → Registrar decisión importante
- \`/r-equipo\` → Análisis patrones del equipo
- \`/r-menu\` → Análisis rendimiento del menú
- \`/r-numeros\` → Análisis financiero
- \`/r-punto-ciego\` → Detector de sesgos antes de decidir
- \`/r-cierre\` → Cierre del día y extracción

---
*Instalado: ${TODAY} | Restaurant Brain v1.0 | RestaurantMind OS*
CLAUDEEOF

echo -e "  ${GREEN}✓${NC} CLAUDE.md (contexto AI) creado"

# VISION.md
cat > "$VAULT_PATH/00_CEREBRO/VISION.md" << VISIONEOF
# Visión de ${RESTAURANT_NAME}

## ¿A dónde va este restaurante en 12 meses?
> [Escribe aquí tu visión — qué quieres que sea este restaurante en un año]

## ¿Qué significa el éxito para mí?
> [No en términos de facturación — en términos de cómo vivirías tú]

## Los 3 cambios más importantes que necesita hacer el restaurante
1. 
2. 
3. 

## Lo que NO voy a hacer (igual de importante)
- 
- 

---
*Última revisión: ${TODAY}*
VISIONEOF

# HIPOTESIS.md
cat > "$VAULT_PATH/90_ESTRATEGIA/HIPOTESIS/HIPOTESIS.md" << HIPEOF
# Hipótesis Activas — ${RESTAURANT_NAME}

> Las hipótesis son creencias sobre el negocio que aún no se han verificado.
> Cada una tiene un % de confianza que se actualiza cuando hay evidencia nueva.
> Usadas por \`/r-punto-ciego\` para detectar sesgos.

---

## HIPÓTESIS ACTIVAS

### H01 — [Escribe tu primera hipótesis]
**Creencia:** "Si hacemos X, Y mejorará"
**Confianza:** 🟡 Medio (50%)
**Evidencia a favor:** Ninguna aún
**Evidencia en contra:** Ninguna aún
**Fecha de revisión:** [+30 días]

---

### H02 — [Segunda hipótesis]
**Creencia:** 
**Confianza:** 🔴 Bajo (30%)
**Evidencia a favor:** 
**Evidencia en contra:** 
**Fecha de revisión:** 

---

## GUÍA: Cómo usar las hipótesis
1. Cuando tomes una decisión importante, pregúntate: "¿qué estoy asumiendo que es verdad?"
2. Escríbelo aquí como hipótesis con tu % de confianza inicial
3. Cada mes, revisa: ¿ha llegado evidencia que sube o baja la confianza?
4. Las hipótesis con 🔴 Bajo son tus puntos ciegos más peligrosos

*Creado: ${TODAY}*
HIPEOF

# DECISION-DNA.md
cat > "$VAULT_PATH/90_ESTRATEGIA/DECISIONES/DECISION-DNA.md" << DNAEOF
# Decision DNA — ${RESTAURANT_NAME}

> Registro de decisiones importantes. Se usa para analizar patrones
> de qué decides bien, qué evitas decidir, y qué errores repites.

---

## DECISIONES REGISTRADAS

*(Usa \`/r-decision [descripción]\` para añadir decisiones)*

---

## PATRONES DETECTADOS
*(Se completa con \`/r-semana\` y análisis mensual)*

### Decido bien cuando:
- 

### Evito decidir cuando:
- 

### Errores que repito:
- 

*Creado: ${TODAY}*
DNAEOF

echo -e "  ${GREEN}✓${NC} Archivos de memoria del sistema creados"

# _INDEX.md
cat > "$VAULT_PATH/_INDEX.md" << INDEXEOF
# ${RESTAURANT_NAME} — Brain

> Sistema de inteligencia operativa instalado el ${TODAY}

## Navegación Rápida

| Sección | Contenido |
|---------|-----------|
| [[00_CEREBRO/CLAUDE.md\|🧠 Contexto AI]] | Config del sistema + comandos |
| [[00_CEREBRO/VISION.md\|🎯 Visión]] | A dónde va el restaurante |
| [[10_OPERACIONES/DAILY_NOTES\|📋 Daily Notes]] | Log diario del restaurante |
| [[20_NUMEROS\|💰 Números]] | Ventas, costes, KPIs |
| [[30_EQUIPO\|👥 Equipo]] | Perfiles y formación |
| [[40_MENU\|🍕 Menú]] | Carta, rendimiento, ideas |
| [[50_CLIENTES\|⭐ Clientes]] | Feedback y segmentos |
| [[60_PROVEEDORES\|🚚 Proveedores]] | Fichas de proveedores |
| [[90_ESTRATEGIA\|🗺️ Estrategia]] | Proyectos y decisiones |

## Comandos del Sistema

\`\`\`
/r-dia           → Resumen ejecutivo + prioridades del día
/r-cierre        → Cierre del día + extracción
/r-semana        → Review semanal completa
/r-emerge        → Ideas latentes del negocio
/r-decision      → Registrar decisión importante
/r-equipo        → Análisis patrones del equipo
/r-menu          → Análisis rendimiento del menú
/r-numeros       → Análisis financiero
/r-punto-ciego   → Detector de sesgos antes de decidir
\`\`\`

## Estado del Sistema
- **Instalado:** ${TODAY}
- **Primera nota:** [[10_OPERACIONES/DAILY_NOTES/${TODAY}\|${TODAY}]]
- **Perfil:** $(case $PROFILE in delegation) echo "Delegación" ;; scale) echo "Escalada" ;; *) echo "Delegación → Escalada" ;; esac)

---
*Restaurant Brain v1.0 · RestaurantMind OS*
INDEXEOF

echo -e "  ${GREEN}✓${NC} Índice principal creado"

# Primera daily note
cat > "$VAULT_PATH/10_OPERACIONES/DAILY_NOTES/${TODAY}.md" << DAILYEOF
# ${TODAY} — Primera nota del sistema

> Bienvenido a tu Restaurant Brain. Esta es tu primera nota.
> Cada día, documenta aquí lo más importante que pasó.

---

## 🎯 Las 3 cosas más importantes de hoy
1. 
2. 
3. 

## 👥 Equipo — ¿algo destacable hoy?
*(incidencias, comportamientos, conversaciones importantes)*

## 💰 Números del día
- Cubiertos: 
- Ticket medio estimado: 
- Incidencia de coste (si la hay): 

## 🔑 Decisiones tomadas hoy
*(aunque sean pequeñas — el patrón importa)*

## ⚡ Lo que hay que resolver mañana
- [ ] 
- [ ] 

## 💡 Ideas / observaciones
*(algo que viste, algo que un cliente dijo, algo que el equipo hizo)*

---
*Cerrado: ${TODAY}*
DAILYEOF

echo -e "  ${GREEN}✓${NC} Primera daily note creada (${TODAY})"

# Fichas de equipo — template
cat > "$VAULT_PATH/30_EQUIPO/PERFILES/_TEMPLATE-PERFIL.md" << TEAMEOF
# [Nombre Apellido] — Perfil

## Datos Básicos
- **Puesto:** 
- **Desde:** 
- **Jornada:** 

## Puntos Fuertes
- 
- 

## Áreas de Mejora
- 
- 

## Conversaciones Clave
*(fechas y resúmenes de conversaciones importantes)*

## Historial
- **Contratado:** 
- **Revisiones salariales:** 
- **Incidencias documentadas:** 

## Notas Personales
*(lo que sabes de esta persona que ayuda a gestionarla bien)*

---
*Última actualización:*
TEAMEOF

# Template de proveedor
cat > "$VAULT_PATH/60_PROVEEDORES/_TEMPLATE-PROVEEDOR.md" << PROVEOF
# [Nombre Proveedor]

## Datos de Contacto
- **Comercial:** 
- **Teléfono:** 
- **Email:** 

## Productos que nos suministra
| Producto | Precio actual | Última actualización |
|---------|---------------|---------------------|
| | | |

## Condiciones comerciales
- **Rappel:** 
- **Días de pago:** 
- **Mínimo de pedido:** 

## Historial de incidencias
- 

## Valoración general
⭐⭐⭐⭐⭐ (1-5)

*Última actualización:*
PROVEOF

# KPIs template
cat > "$VAULT_PATH/20_NUMEROS/KPIs/KPIs-PRINCIPALES.md" << KPIEOF
# KPIs Principales — ${RESTAURANT_NAME}

> Actualizar mensualmente. Usado por \`/r-numeros\` para análisis.

## KPIs Clave (actualizar cada mes)

| Métrica | Objetivo | Enero | Feb | Mar | Abr | May | Jun |
|---------|---------|-------|-----|-----|-----|-----|-----|
| Facturación mensual | | | | | | | |
| Ticket medio | | | | | | | |
| Cubiertos/día (media) | | | | | | | |
| Food cost % | <30% | | | | | | |
| Labor cost % | <35% | | | | | | |
| Margen neto % | >15% | | | | | | |
| Rotación de mesa | | | | | | | |
| % mesa sin reserva | | | | | | | |

## Notas de Interpretación
*(qué hay detrás de los números — contexto que los datos solos no cuentan)*

*Creado: ${TODAY}*
KPIEOF

echo -e "  ${GREEN}✓${NC} Templates de equipo, proveedores y KPIs creados"

# Configuración básica de Obsidian
cat > "$VAULT_PATH/.obsidian/app.json" << 'OBSEOF'
{
  "alwaysUpdateLinks": true,
  "newFileFolderPath": "10_OPERACIONES/DAILY_NOTES",
  "defaultViewMode": "source",
  "foldIndent": true,
  "showUnsupportedFiles": false,
  "vimMode": false,
  "legacyEditor": false
}
OBSEOF

echo -e "  ${GREEN}✓${NC} Configuración Obsidian básica aplicada"

# ─── INSTALAR COMANDOS CLAUDE ───────────────────────────────
echo ""
echo -e "${BOLD}[4/5] Instalando comandos Claude...${NC}"
echo ""

COMMANDS_DIR="$HOME/.claude/commands"
mkdir -p "$COMMANDS_DIR"

# Guardar la ruta del vault para que los comandos la usen
cat > "$COMMANDS_DIR/r-config.md" << CONFIGEOF
# Restaurant Brain — Configuración

Este archivo es usado por los comandos /r-* para localizar el vault del restaurante.

## Configuración
- VAULT_PATH: ${VAULT_PATH}
- RESTAURANT_NAME: ${RESTAURANT_NAME}
- OWNER_NAME: ${OWNER_NAME}
- RESTAURANT_TYPE: ${RESTAURANT_TYPE}
- PROFILE: ${PROFILE}
- INSTALLED: ${TODAY}
CONFIGEOF

# ── COMANDO: /r-dia ─────────────────────────────────────────
cat > "$COMMANDS_DIR/r-dia.md" << 'RDIAEOF'
# Comando: /r-dia — Resumen Ejecutivo del Día

## Propósito
Comenzar el día con claridad: qué pasó ayer, qué pasa hoy, cuáles son las 3 prioridades.

## Instrucciones

### Paso 1: Leer el contexto
- Leer `00_CEREBRO/CLAUDE.md` para contexto del restaurante
- Leer la daily note de ayer (si existe) en `10_OPERACIONES/DAILY_NOTES/`
- Leer la daily note de anteayer (si existe)
- Leer `90_ESTRATEGIA/HIPOTESIS/HIPOTESIS.md` para hipótesis activas

### Paso 2: Revisar pendientes
- Buscar en la última daily note la sección "Lo que hay que resolver mañana"
- Revisar si hay archivos en `90_ESTRATEGIA/PROYECTOS/` con tareas activas

### Paso 3: Generar el briefing del día

Formato de output:
```
━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
🌅 BRIEFING — [NOMBRE RESTAURANTE] — [FECHA]
━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━

📋 DE AYER
[Resumen en 3 líneas de lo más importante de la daily note anterior]

⚠️ PENDIENTES CRÍTICOS
[Lista de cosas que quedaron abiertas ayer o esta semana]

🎯 MIS 3 PRIORIDADES DE HOY
1. [Primera prioridad — la más importante]
2. [Segunda]
3. [Tercera]

🧠 ALERTA DEL SISTEMA
[Si detectas algo en los datos que merece atención — un patrón, un riesgo, una oportunidad]

━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
```

Si no hay datos suficientes en el vault todavía, indicarlo con honestidad:
"El sistema tiene [N] días de datos. A partir del día 7 los análisis serán más precisos."
RDIAEOF

echo -e "  ${GREEN}✓${NC} /r-dia instalado"

# ── COMANDO: /r-cierre ──────────────────────────────────────
cat > "$COMMANDS_DIR/r-cierre.md" << 'RCIERREEOF'
# Comando: /r-cierre — Cierre del Día

## Propósito
Capturar lo más importante del día antes de cerrar. 5 minutos que valen semanas de datos.

## Instrucciones

### Paso 1: Hacer las preguntas de cierre
Preguntar al usuario (una a una, o pedirle que responda en bloque):

1. **Números de hoy** — ¿Cuántos cubiertos? ¿Ticket medio aproximado? ¿Algo fuera de lo normal?
2. **Equipo** — ¿Algo destacable del equipo hoy? (positivo o negativo)
3. **Operaciones** — ¿Alguna incidencia, problema o mejora detectada?
4. **Clientes** — ¿Algún feedback relevante? ¿Algo que se repitió?
5. **Decisiones** — ¿Tomaste alguna decisión hoy, aunque sea pequeña?
6. **Para mañana** — ¿Qué no puede quedarse sin resolver?

### Paso 2: Crear/actualizar la daily note
Crear o actualizar el archivo `10_OPERACIONES/DAILY_NOTES/[FECHA].md` con las respuestas del usuario en el formato estándar de daily note.

### Paso 3: Detectar patrones emergentes
Si llevas 7+ días de datos:
- ¿Hay algo que se repite esta semana que no se había repetido antes?
- ¿Alguna hipótesis en HIPOTESIS.md que los datos de hoy confirman o contradicen?

### Paso 4: Output de cierre

```
━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
🌙 CIERRE — [FECHA]
━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━

✅ Registrado: [resumen de lo capturado]

📊 Dato del día: [el número más importante del día]

💡 Observación del sistema: [si hay un patrón o insight detectable]

➡️ Para mañana: [el pendiente más crítico]

━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
Días de datos en el sistema: [N]
```
RCIERREEOF

echo -e "  ${GREEN}✓${NC} /r-cierre instalado"

# ── COMANDO: /r-emerge ──────────────────────────────────────
cat > "$COMMANDS_DIR/r-emerge.md" << 'REMERGEEOF'
# Comando: /r-emerge — Ideas Latentes del Restaurante

## Propósito
Tu restaurante sabe cosas que tú no sabes que sabe. Este comando las extrae.

Busca conclusiones que las notas IMPLICAN pero nunca ARTICULAN: problemas mencionados
en 5 notas distintas que nadie ha convertido en una decisión, patrones en el equipo
invisibles cuando estás en el día a día, tensiones entre lo que quieres y lo que haces,
y la dirección real hacia la que apunta el negocio.

## Instrucciones

### Paso 1: Recopilar materiales
- Últimas 14 daily notes de `10_OPERACIONES/DAILY_NOTES/`
- Archivos en `90_ESTRATEGIA/DECISIONES/`
- `90_ESTRATEGIA/HIPOTESIS/HIPOTESIS.md`
- `00_CEREBRO/VISION.md`
- Cualquier archivo en `30_EQUIPO/PERFILES/` que exista
- Archivos en `40_MENU/RENDIMIENTO/` si existen
- `20_NUMEROS/KPIs/KPIs-PRINCIPALES.md`

### Paso 2: Minar los 5 tipos de patrones

**2A. Problemas Repetidos Sin Resolver**
Buscar problemas mencionados en 3+ daily notes distintas que no tienen una decisión
documentada como respuesta. Si el equipo o el servicio o un proveedor aparece como
problema 3 veces y no hay una decisión que lo aborde, es un punto ciego activo.

**2B. Oportunidades No Capturadas**
Ideas mencionadas en daily notes ("hoy un cliente preguntó por...", "sería bueno tener...")
que nunca se han convertido en proyectos o decisiones.

**2C. Tensiones Entre Visión y Comportamiento Real**
Comparar `VISION.md` con lo que realmente pasa en las daily notes.
Si la visión dice "delegar" pero las notas muestran al dueño en todo — eso es tensión.

**2D. Patrones de Equipo No Articulados**
Si los mismos nombres aparecen en contextos positivos o negativos consistentemente,
el sistema lo detecta aunque el dueño no lo haya nombrado explícitamente.

**2E. Señales de Clientes No Procesadas**
Feedback de clientes que aparece en las notas pero que nunca se convirtió en cambio
de menú, protocolo o conversación con el equipo.

### Paso 3: Output

```markdown
## 💡 EMERGE — Ideas Latentes de [RESTAURANTE]
**Fecha:** [FECHA] | **Notas analizadas:** [N]

---

### PATRÓN 1: [NOMBRE DEL PATRÓN]
**Tipo:** [Problema repetido / Oportunidad / Tensión / Equipo / Cliente]
**Aparece en:** [Lista de fechas de daily notes]
**Lo que el vault implica:** [2-3 líneas — la conclusión no articulada]
**Por qué importa ahora:** [1 línea]
**Pregunta que activa:** "[Pregunta que deberías hacerte]"

---
[Repetir para 4-7 patrones]

---

### TOP ACCIÓN EMERGENTE
[El insight de mayor impacto + un paso concreto para esta semana]
```

Si hay menos de 7 días de datos: ejecutar igualmente con lo disponible y señalarlo.
REMERGEEOF

echo -e "  ${GREEN}✓${NC} /r-emerge instalado"

# ── COMANDO: /r-semana ──────────────────────────────────────
cat > "$COMMANDS_DIR/r-semana.md" << 'RSEMANAEOF'
# Comando: /r-semana — Review Semanal

## Propósito
Una vez por semana (mejor los lunes): mirar atrás para ver con claridad y hacia adelante
para decidir con intención. El ritual que convierte datos en aprendizaje.

## Instrucciones

### Paso 1: Leer los datos de la semana
- Las 7 daily notes de la semana anterior
- `20_NUMEROS/KPIs/KPIs-PRINCIPALES.md`
- Cualquier decisión tomada esta semana en `90_ESTRATEGIA/DECISIONES/`

### Paso 2: Generar el review

```
━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
📅 REVIEW SEMANAL — [SEMANA DEL X AL Y]
━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━

📊 NÚMEROS DE LA SEMANA
[Resumen de los datos disponibles en el vault]

✅ LO QUE FUNCIONÓ
[3 cosas que fueron bien — ser específico, con evidencia del vault]

⚠️ LO QUE NO FUNCIONÓ
[3 cosas que fallaron o quedaron sin hacer]

🔁 PATRÓN DE LA SEMANA
[Una observación de algo que se repite — en el equipo, en el servicio, en los números]

🎯 LAS 3 PRIORIDADES DE ESTA SEMANA
1. [La más importante]
2. 
3. 

💡 PREGUNTA DE LA SEMANA
[Una pregunta que el análisis genera y que merece reflexión]

━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
Semanas de datos en el sistema: [N]
```

Si es la primera semana: indicarlo y proponer qué capturar esta semana para que
el próximo review sea más potente.
RSEMANAEOF

echo -e "  ${GREEN}✓${NC} /r-semana instalado"

# ── COMANDO: /r-decision ────────────────────────────────────
cat > "$COMMANDS_DIR/r-decision.md" << 'RDECISIONEOF'
# Comando: /r-decision — Registrar Decisión Importante

Decisión: $ARGUMENTS

## Instrucciones

### 1. Analizar la Decisión
Extrae de lo que el usuario dice:
- Qué se decidió
- Por qué (razones y motivación)
- Alternativas que había
- Área del negocio afectada
- Impacto (alto/medio/bajo)

### 2. Si falta contexto, preguntar:
- "¿Qué alternativas consideraste?"
- "¿Cuál es el principal riesgo?"
- "¿Cómo sabrás en 30 días si fue buena decisión?"

### 3. Crear Archivo
Guardar en: `90_ESTRATEGIA/DECISIONES/`
Nombre: `[FECHA]-[titulo-corto].md`

### 4. Formato del Archivo

```yaml
---
type: decision
fecha: [FECHA]
area: [equipo|menu|operaciones|marketing|finanzas|proveedor|estrategia]
impacto: [alto|medio|bajo]
status: activa
revisar: [fecha +30 días]
---
```

# [Título de la Decisión]

## Contexto
¿Qué situación llevó a tomar esta decisión?

## Decisión Tomada
[Descripción clara de qué se decidió]

## Razones
1. 
2. 
3. 

## Alternativas Descartadas
- **Opción A:** [desc] → Descartada porque: [razón]

## Riesgos
| Riesgo | Probabilidad | Mitigación |
|--------|--------------|------------|
| | | |

## Criterios de Éxito (en 30 días)
- [ ] 
- [ ] 

---
*Registrado el [fecha]*

### 5. Confirmar al usuario
```
✅ Decisión registrada
📁 90_ESTRATEGIA/DECISIONES/[nombre].md
📅 Revisión: [fecha +30 días]
```
RDECISIONEOF

echo -e "  ${GREEN}✓${NC} /r-decision instalado"

# ── COMANDO: /r-equipo ──────────────────────────────────────
cat > "$COMMANDS_DIR/r-equipo.md" << 'REQUIPOEOF'
# Comando: /r-equipo — Análisis del Equipo

## Propósito
El equipo es el principal activo y el principal riesgo. Este comando analiza los patrones
reales del equipo usando los datos del vault — no las impresiones del momento.

## Instrucciones

### Paso 1: Recopilar datos
- Últimas 21 daily notes (buscar menciones de personas)
- Archivos en `30_EQUIPO/PERFILES/`
- Archivos en `30_EQUIPO/CONVERSACIONES/`
- Decisiones en `90_ESTRATEGIA/DECISIONES/` relacionadas con equipo

### Paso 2: Analizar

**A. Frecuencia de menciones por persona**
¿Quién aparece más? ¿En qué contexto? (problema, solución, elogio, incidencia)

**B. Ratio positivo/negativo por persona**
¿Las menciones son mayoritariamente positivas o negativas?
Esto detecta el rendimiento real que el dueño puede estar normalizando.

**C. Ausencias significativas**
¿Hay personas del equipo que nunca aparecen en las notas? (puede indicar invisibilidad o ausencia de relación)

**D. Patrones temporales**
¿Los problemas de equipo se concentran en ciertos días o turnos?

### Paso 3: Output

```
━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
👥 ANÁLISIS DE EQUIPO — [FECHA]
Datos: últimas [N] notas
━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━

🌟 LOS QUE TIRAN DEL CARRO
[Nombres con evidencia específica del vault]

⚠️ LOS QUE NECESITAN ATENCIÓN
[Nombres con el patrón detectado]

🔁 PATRÓN RECURRENTE
[El patrón más significativo del equipo esta semana/mes]

💬 CONVERSACIÓN PENDIENTE
[La conversación que los datos sugieren que deberías tener esta semana]

━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
```

Ser específico con evidencia del vault. Nunca generalizar sin datos.
REQUIPOEOF

echo -e "  ${GREEN}✓${NC} /r-equipo instalado"

# ── COMANDO: /r-menu ────────────────────────────────────────
cat > "$COMMANDS_DIR/r-menu.md" << 'RMENUEOF'
# Comando: /r-menu — Análisis del Menú

## Propósito
El menú es la herramienta de ventas más importante del restaurante.
Este comando analiza su rendimiento real con los datos del vault.

## Instrucciones

### Paso 1: Recopilar datos
- Archivos en `40_MENU/CARTA_ACTUAL/`
- Archivos en `40_MENU/RENDIMIENTO/`
- Archivos en `40_MENU/IDEAS/`
- Daily notes que mencionen platos, ventas de productos, o feedback de clientes
- `20_NUMEROS/KPIs/KPIs-PRINCIPALES.md`

### Paso 2: Si hay datos de rendimiento, analizar:
- ¿Qué platos se venden más?
- ¿Cuál es el food cost estimado de cada plato (si está documentado)?
- ¿Qué platos generan más feedback positivo de clientes?
- ¿Hay platos que siempre sobran? ¿Platos que siempre se agotan?

### Paso 3: Si no hay suficientes datos, proponer qué capturar:
Generar una plantilla simple que el dueño puede rellenar en 10 minutos
para empezar a tener datos accionables.

### Paso 4: Output según nivel de datos disponibles

**Con datos:**
```
━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
🍕 ANÁLISIS DE MENÚ — [FECHA]
━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
⭐ TOP VENDEDORES: [lista con datos]
⚠️  LOS QUE LASTRAN: [lista con datos]
💡 OPORTUNIDAD: [insight específico]
🔄 ACCIÓN RECOMENDADA: [1 cambio concreto]
━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
```

**Sin datos:**
"Aún no hay datos de rendimiento de menú. Para obtenerlos en 7 días:
[proporcionar plantilla simple de registro]"
RMENUEOF

echo -e "  ${GREEN}✓${NC} /r-menu instalado"

# ── COMANDO: /r-numeros ─────────────────────────────────────
cat > "$COMMANDS_DIR/r-numeros.md" << 'RNUMEROSEOF'
# Comando: /r-numeros — Análisis Financiero

## Propósito
Los números del restaurante contienen las respuestas a casi todas las preguntas
estratégicas. Este comando los analiza para encontrar patrones accionables.

## Instrucciones

### Paso 1: Recopilar datos
- `20_NUMEROS/KPIs/KPIs-PRINCIPALES.md`
- Archivos en `20_NUMEROS/VENTAS/`
- Archivos en `20_NUMEROS/COSTES/`
- Daily notes con menciones de números, ventas, o costes

### Paso 2: Análisis por nivel de datos

**Si hay datos de 3+ meses:**
- Tendencia de facturación (¿sube, baja, se estabiliza?)
- Evolución del food cost (¿está bajo control?)
- Comparativa meses: ¿qué mes fue mejor y por qué?
- Alerta si algún KPI está fuera del rango saludable (food cost >30%, labor >35%)

**Si hay datos de 1-2 meses:**
- Snapshot del momento actual
- Comparativa con los benchmarks del sector
- Qué falta capturar para el análisis

**Si no hay datos:**
- Proporcionar plantilla de captura básica
- Explicar los 5 KPIs mínimos que todo restaurante debería tener

### Paso 3: Output

```
━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
💰 ANÁLISIS FINANCIERO — [FECHA]
Datos disponibles: [período]
━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━

📈 TENDENCIA: [análisis de la tendencia]

🟢 EN RANGO: [KPIs que están bien]
🔴 FUERA DE RANGO: [KPIs que necesitan atención]

⚡ ACCIÓN MÁS URGENTE: [el número que más necesita intervención]

💡 OPORTUNIDAD DETECTADA: [algo que los números sugieren pero no es obvio]

━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
Benchmarks del sector: Food cost <30% | Labor <35% | Margen neto >12%
```
RNUMEROSEOF

echo -e "  ${GREEN}✓${NC} /r-numeros instalado"

# ── COMANDO: /r-punto-ciego ─────────────────────────────────
cat > "$COMMANDS_DIR/r-punto-ciego.md" << 'RPUNTOCIEGOEOF'
# Comando: /r-punto-ciego — Detector de Sesgos

Decisión a evaluar: $ARGUMENTS

## Propósito
Antes de tomar una decisión importante, detectar qué estás ignorando,
qué asumes que es verdad sin haberlo verificado, y qué sesgos tuyos
están operando en este momento.

## Instrucciones

### Paso 1: Leer el contexto
- `00_CEREBRO/CLAUDE.md` para entender el perfil
- `90_ESTRATEGIA/HIPOTESIS/HIPOTESIS.md` para hipótesis activas
- `90_ESTRATEGIA/DECISIONES/DECISION-DNA.md` para patrones históricos
- Daily notes recientes para contexto del momento

### Paso 2: Análisis de la decisión en 6 dimensiones

**1. ¿Qué información no tienes?**
Datos que existirían y cambiarían la decisión si los tuvieras.

**2. ¿Qué asumes que es verdad?**
Las premisas implícitas de la decisión — las que no cuestionas porque parecen obvias.

**3. ¿Qué patrón histórico está operando?**
Basándote en el Decision DNA: ¿es esta una decisión que históricamente toma bien o mal?

**4. ¿Qué dice el optimista y qué dice el pesimista?**
La versión más positiva posible de este movimiento. Y la más negativa.

**5. ¿Cuál es el coste real de no decidir?**
¿Qué pasa si no haces nada? (el sesgo del status quo es uno de los más caros)

**6. ¿Hay una versión más pequeña y reversible de esta decisión?**
¿Se puede probar antes de comprometerse completamente?

### Paso 3: Output

```
━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
🔍 PUNTO CIEGO — [DECISIÓN]
━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━

❓ LO QUE NO SABES (y deberías saber antes)
[información faltante que cambiaría la decisión]

⚠️ LO QUE ASUMES (sin haberlo verificado)
[premisas implícitas]

🔁 TU PATRÓN EN DECISIONES COMO ESTA
[basado en Decision DNA — si hay datos]

📊 OPTIMISTA VS. PESIMISTA
+ [escenario positivo]
- [escenario negativo]

⚡ VERSIÓN REVERSIBLE
[la forma más pequeña y menos comprometida de probar esto]

━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
Recomendación: [proceder / posponer hasta tener X / reformular]
```
RPUNTOCIEGOEOF

echo -e "  ${GREEN}✓${NC} /r-punto-ciego instalado"

# ─── MÓDULO DE ACCOUNTABILITY ───────────────────────────────
echo ""
echo -e "${BOLD}[4.5/5] Configurar recordatorio diario...${NC}"
echo ""
echo -e "  ${CYAN}¿Quieres recibir una notificación cada noche para hacer el /r-cierre?${NC}"
echo -e "  (Aparecerá como notificación en tu Mac a la hora que elijas)"
echo ""
read -p "  ¿Activar recordatorio diario? (s/n): " SETUP_REMINDER

if [[ "$SETUP_REMINDER" =~ ^[Ss]$ ]]; then
    echo ""
    echo -e "  ${CYAN}¿A qué hora terminas normalmente el servicio?${NC}"
    echo -e "  Dejar vacío para usar las ${YELLOW}22:30${NC}"
    read -p "  Hora (formato HH:MM): " REMIND_TIME
    if [ -z "$REMIND_TIME" ]; then
        REMIND_TIME="22:30"
    fi

    CRON_HOUR="${REMIND_TIME%%:*}"
    CRON_MIN="${REMIND_TIME##*:}"
    CRON_MSG="¿Has hecho tu /r-cierre hoy? Son 5 minutos."
    CRON_TITLE="Restaurant Brain 🧠 — ${RESTAURANT_NAME}"
    CRON_CMD="osascript -e 'display notification \"${CRON_MSG}\" with title \"${CRON_TITLE}\" sound name \"Glass\"' 2>/dev/null"
    CRON_ENTRY="${CRON_MIN} ${CRON_HOUR} * * * ${CRON_CMD}"

    # Añadir al crontab sin duplicar
    EXISTING_CRONTAB=$(crontab -l 2>/dev/null | grep -v "Restaurant Brain" || true)
    echo "$EXISTING_CRONTAB" | { cat; echo "${CRON_ENTRY}"; } | crontab - 2>/dev/null

    echo -e "  ${GREEN}✓${NC} Recordatorio activado: cada noche a las ${REMIND_TIME}"
    echo -e "  ${GREEN}✓${NC} Aparecerá como notificación Mac en tu pantalla"
    echo ""
    echo -e "  ${YELLOW}Para desactivarlo en el futuro:${NC} crontab -e → borrar la línea de Restaurant Brain"
    REMINDER_ACTIVE=true
    REMINDER_TIME="$REMIND_TIME"
else
    echo -e "  ${YELLOW}Recordatorio omitido.${NC} Puedes activarlo después editando el crontab."
    REMINDER_ACTIVE=false
    REMINDER_TIME="—"
fi

# ─── CHECK-IN DÍA 7 ─────────────────────────────────────────
echo ""
echo -e "  ${BOLD}Accountability de 7 días:${NC}"
echo -e "  En 7 días, comparte en la comunidad de RestaurantMind OS:"
echo -e "  ${CYAN}un screenshot de tu primera semana de daily notes${NC}"
echo -e "  → Prueba que el sistema está activo. El grupo refuerza el hábito."
echo ""

# Crear archivo de accountability en el vault
cat > "$VAULT_PATH/00_CEREBRO/ACCOUNTABILITY.md" << ACCEOF
# Accountability — ${RESTAURANT_NAME}

> El hábito del /r-cierre es lo que hace que este sistema funcione.
> Este archivo registra tu racha y tus check-ins.

---

## Racha Actual
**Inicio:** ${TODAY}
**Días consecutivos:** 0 (empieza esta noche)

---

## Check-in Día 7 (${TODAY} + 7 días)
- [ ] Completar 7 daily notes consecutivas
- [ ] Compartir screenshot en comunidad RestaurantMind OS
- [ ] Ejecutar primer /r-emerge

## Check-in Día 30
- [ ] 20+ daily notes escritas
- [ ] Ejecutar /r-equipo y compartir 1 insight en comunidad
- [ ] Ejecutar /r-numeros con datos reales del mes

## Check-in Día 90
- [ ] Sistema integrado en la rutina diaria
- [ ] Compartir caso de uso real en la comunidad
- [ ] Evaluar si ampliar el vault con proveedores y perfiles de equipo

---

## Mis Notas de Racha
*(anota aquí cada vez que completes una semana)*

| Semana | Días completados | Insight más importante |
|--------|-----------------|----------------------|
| Semana 1 | | |
| Semana 2 | | |
| Semana 3 | | |
| Semana 4 | | |

---

*Recordatorio automático: $(if [ "$REMINDER_ACTIVE" = true ]; then echo "ACTIVO — ${REMIND_TIME} cada noche"; else echo "No configurado"; fi)*
*Instalado: ${TODAY}*
ACCEOF

echo -e "  ${GREEN}✓${NC} Sistema de accountability configurado"

# ─── RESUMEN FINAL ──────────────────────────────────────────
echo ""
echo -e "${BOLD}[5/5] Finalizando instalación...${NC}"
echo ""

# Contar archivos creados
TOTAL_FILES=$(find "$VAULT_PATH" -type f | wc -l | tr -d ' ')
TOTAL_COMMANDS=$(ls "$COMMANDS_DIR"/r-*.md 2>/dev/null | wc -l | tr -d ' ')

sleep 0.5

clear
echo ""
echo -e "${GREEN}${BOLD}"
echo "  ╔═══════════════════════════════════════════════════╗"
echo "  ║                                                   ║"
echo "  ║   ✅  RESTAURANT BRAIN INSTALADO                  ║"
echo "  ║                                                   ║"
echo "  ╚═══════════════════════════════════════════════════╝"
echo -e "${NC}"
echo ""
echo -e "  ${BOLD}Restaurante:${NC} ${CYAN}${RESTAURANT_NAME}${NC}"
echo -e "  ${BOLD}Vault:${NC}       ${CYAN}${VAULT_PATH}${NC}"
echo -e "  ${BOLD}Archivos:${NC}    ${CYAN}${TOTAL_FILES} archivos creados${NC}"
echo -e "  ${BOLD}Comandos:${NC}    ${CYAN}${TOTAL_COMMANDS} comandos instalados${NC}"
echo -e "  ${BOLD}Recordatorio:${NC}${CYAN} $(if [ "$REMINDER_ACTIVE" = true ]; then echo "ACTIVO — cada noche a las ${REMINDER_TIME}"; else echo "No configurado"; fi)${NC}"
echo ""
echo "  ─────────────────────────────────────────────────────"
echo ""
echo -e "  ${BOLD}📂 ABRE EL VAULT EN OBSIDIAN:${NC}"
echo -e "  1. Abre Obsidian"
echo -e "  2. Click en 'Open folder as vault'"
echo -e "  3. Selecciona: ${CYAN}${VAULT_PATH}${NC}"
echo ""
echo -e "  ${BOLD}🚀 TUS PRIMEROS 3 PASOS:${NC}"
echo ""
echo -e "  ${CYAN}Paso 1 — Esta tarde:${NC}"
echo -e "  Abre ${VAULT_PATH}/00_CEREBRO/VISION.md"
echo -e "  y escribe a dónde quieres que vaya el restaurante en 12 meses."
echo -e "  (5 minutos. No tiene que ser perfecto.)"
echo ""
echo -e "  ${CYAN}Paso 2 — Esta noche (después del servicio):${NC}"
echo -e "  Ejecuta ${BOLD}claude${NC} en terminal y escribe ${BOLD}/r-cierre${NC}"
echo -e "  Responde las 6 preguntas. Son 5 minutos."
echo -e "  Eso es todo. El sistema empieza a aprender."
echo ""
echo -e "  ${CYAN}Paso 3 — Mañana por la mañana:${NC}"
echo -e "  Ejecuta ${BOLD}claude${NC} y escribe ${BOLD}/r-dia${NC}"
echo -e "  Verás tu primer briefing del día."
echo ""
echo "  ─────────────────────────────────────────────────────"
echo ""
echo -e "  ${BOLD}📋 COMANDOS DISPONIBLES:${NC}"
echo ""
echo -e "  ${CYAN}/r-dia${NC}          → Briefing de la mañana"
echo -e "  ${CYAN}/r-cierre${NC}       → Cierre del día (5 minutos)"
echo -e "  ${CYAN}/r-semana${NC}       → Review semanal (lunes)"
echo -e "  ${CYAN}/r-emerge${NC}       → Ideas latentes (mensual)"
echo -e "  ${CYAN}/r-decision${NC}     → Registrar una decisión"
echo -e "  ${CYAN}/r-equipo${NC}       → Análisis del equipo"
echo -e "  ${CYAN}/r-menu${NC}         → Análisis del menú"
echo -e "  ${CYAN}/r-numeros${NC}      → Análisis financiero"
echo -e "  ${CYAN}/r-punto-ciego${NC}  → Antes de decidir algo importante"
echo ""
echo "  ─────────────────────────────────────────────────────"
echo ""
echo -e "  ${YELLOW}El sistema se vuelve más potente con cada día que documentas.${NC}"
echo -e "  ${YELLOW}A los 7 días: primeros patrones.${NC}"
echo -e "  ${YELLOW}A los 30 días: análisis completo del equipo y del menú.${NC}"
echo -e "  ${YELLOW}A los 90 días: el sistema anticipa antes que tú.${NC}"
echo ""
echo -e "  ${BOLD}Restaurant Brain v1.0 · RestaurantMind OS · The Pulse${NC}"
echo ""
