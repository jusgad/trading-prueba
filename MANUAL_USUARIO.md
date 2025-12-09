# 📘 Manual de Usuario - EMA Crossover EA

## Tabla de Contenidos
1. [Introducción](#introducción)
2. [Cómo Funciona la Estrategia](#cómo-funciona-la-estrategia)
3. [Configuración de Parámetros](#configuración-de-parámetros)
4. [Uso del EA](#uso-del-ea)
5. [Interpretación de Señales](#interpretación-de-señales)
6. [Gestión de Riesgo](#gestión-de-riesgo)
7. [Optimización](#optimización)
8. [Mejores Prácticas](#mejores-prácticas)
9. [Ejemplos Prácticos](#ejemplos-prácticos)

---

## Introducción

El **EMA Crossover EA** es un Expert Advisor completamente automático que opera basándose en el cruce de dos Medias Móviles Exponenciales (EMAs).

### ¿Qué es una Media Móvil Exponencial (EMA)?

Una **EMA** es un indicador técnico que:
- Calcula el **promedio del precio** de un activo durante un periodo determinado
- Da **más peso a los precios recientes** (a diferencia de la SMA)
- Se utiliza para identificar **tendencias** en el mercado

### Ventajas de esta Estrategia

✅ **Simple de entender** - Ideal para principiantes
✅ **Visual** - Fácil de ver en el gráfico
✅ **Automática** - El EA hace todo por ti
✅ **Probada** - Estrategia clásica utilizada por millones de traders
✅ **Personalizable** - Puedes ajustar todos los parámetros

---

## Cómo Funciona la Estrategia

### Concepto Básico

El EA utiliza **dos EMAs**:

1. **EMA Rápida** (periodo corto, ej: 10)
   - Reacciona rápidamente a cambios de precio
   - Representa la tendencia a corto plazo

2. **EMA Lenta** (periodo largo, ej: 25)
   - Reacciona más lentamente
   - Representa la tendencia a largo plazo

### Señales de Trading

#### 📈 SEÑAL DE COMPRA (BUY)

**Condición**: La EMA Rápida cruza **POR ENCIMA** de la EMA Lenta

```
       ╱ EMA Rápida (cruza hacia arriba)
      ╱
     ╱
────────── EMA Lenta
```

**Interpretación**: El precio está ganando impulso alcista → Oportunidad de COMPRA

**Acción del EA**: Abre automáticamente una posición BUY con SL y TP

---

#### 📉 SEÑAL DE VENTA (SELL)

**Condición**: La EMA Rápida cruza **POR DEBAJO** de la EMA Lenta

```
────────── EMA Lenta
     ╲
      ╲
       ╲ EMA Rápida (cruza hacia abajo)
```

**Interpretación**: El precio está ganando impulso bajista → Oportunidad de VENTA

**Acción del EA**: Abre automáticamente una posición SELL con SL y TP

---

### Cierre de Posiciones

El EA puede cerrar posiciones de **dos maneras**:

1. **Por Stop Loss o Take Profit**
   - Si el precio alcanza el SL → Cierra con pérdida
   - Si el precio alcanza el TP → Cierra con ganancia

2. **Por Cruce Inverso** (si `CloseOnOpposite = true`)
   - Si tienes una posición BUY y ocurre un cruce bajista → Cierra la posición
   - Si tienes una posición SELL y ocurre un cruce alcista → Cierra la posición

---

## Configuración de Parámetros

### 📊 Configuración de Medias Móviles

#### `Fast_MA_Period` (EMA Rápida)
- **Descripción**: Número de periodos para calcular la EMA rápida
- **Valor por defecto**: 10
- **Rango recomendado**: 5-20
- **Efecto**:
  - ⬇️ Valor menor → Más señales, más sensible, más "ruido"
  - ⬆️ Valor mayor → Menos señales, más estable

**Ejemplos**:
- **5**: Muy sensible, muchas señales (scalping)
- **10**: Balance moderado (recomendado para principiantes)
- **20**: Más conservador, menos señales

---

#### `Slow_MA_Period` (EMA Lenta)
- **Descripción**: Número de periodos para calcular la EMA lenta
- **Valor por defecto**: 25
- **Rango recomendado**: 20-50
- **Regla importante**: Debe ser **MAYOR** que `Fast_MA_Period`

**Ejemplos**:
- **20**: Rápido, para timeframes cortos
- **25**: Balance moderado (recomendado)
- **50**: Más conservador, para tendencias largas

---

### 💰 Gestión de Dinero

#### `Lots` (Tamaño del Lote)
- **Descripción**: Volumen de cada operación
- **Valor por defecto**: 0.01
- **Unidad**: Lotes estándar

**Tabla de Referencia**:
| Lotes | Tamaño Contrato | Riesgo | Recomendado para |
|-------|-----------------|--------|------------------|
| 0.01 | 1,000 unidades | Muy bajo | Principiantes, cuenta pequeña |
| 0.1 | 10,000 unidades | Bajo-Medio | Cuenta mediana |
| 1.0 | 100,000 unidades | Alto | Cuenta grande, expertos |

**Recomendación**:
- **Cuenta Demo**: 0.01 - 0.1 para probar
- **Cuenta Real (< $1,000)**: 0.01
- **Cuenta Real (> $1,000)**: Máximo 1-2% de riesgo por operación

**Cálculo de Riesgo por Operación**:
```
Riesgo = Lotes × Valor del Pip × StopLoss_Pips
```

Ejemplo:
- Lotes: 0.01
- Valor del pip (EURUSD): $0.10
- StopLoss: 100 pips
- **Riesgo total**: 0.01 × $0.10 × 100 = **$10 por operación**

---

### 🛡️ Gestión de Riesgo

#### `StopLoss_Pips` (Stop Loss en Pips)
- **Descripción**: Distancia en pips desde el precio de entrada donde se cerrará la operación con pérdida
- **Valor por defecto**: 100 pips
- **Rango recomendado**: 50-200 pips

**Efectos**:
- ⬇️ SL menor (ej: 50 pips):
  - ✅ Menos riesgo por operación
  - ❌ Más probabilidad de que se active
- ⬆️ SL mayor (ej: 200 pips):
  - ✅ Más espacio para que el precio se mueva
  - ❌ Más riesgo por operación

**Recomendación por Timeframe**:
| Timeframe | StopLoss Recomendado |
|-----------|---------------------|
| M15 | 30-50 pips |
| H1 | 50-100 pips |
| H4 | 100-150 pips |
| D1 | 150-300 pips |

---

#### `TakeProfit_Pips` (Take Profit en Pips)
- **Descripción**: Distancia en pips desde el precio de entrada donde se cerrará la operación con ganancia
- **Valor por defecto**: 200 pips
- **Rango recomendado**: 50-300 pips

**Relación SL/TP (Risk-Reward Ratio)**:
```
Ratio = TakeProfit_Pips / StopLoss_Pips
```

**Ejemplos**:
- SL: 100, TP: 200 → Ratio 1:2 (arriesgas 1 para ganar 2) ✅ **Recomendado**
- SL: 100, TP: 100 → Ratio 1:1 (arriesgas 1 para ganar 1)
- SL: 100, TP: 300 → Ratio 1:3 (arriesgas 1 para ganar 3) ⚠️ Menos probable

**Recomendación**: Mantén un ratio mínimo de **1:1.5** o **1:2**

---

### ⚙️ Opciones Adicionales

#### `CloseOnOpposite` (Cerrar en Señal Opuesta)
- **Descripción**: Si es `true`, el EA cerrará la posición actual cuando detecte un cruce inverso
- **Valor por defecto**: `true`
- **Opciones**: `true` o `false`

**Ejemplo**:
- Tienes una posición BUY abierta
- Ocurre un cruce bajista (señal SELL)
- Si `CloseOnOpposite = true` → El EA cierra la BUY inmediatamente
- Si `CloseOnOpposite = false` → La BUY permanece abierta hasta SL o TP

**¿Cuándo usar `true`?**
- Trading activo
- Quieres seguir la tendencia más reciente
- Prefieres menos riesgo

**¿Cuándo usar `false`?**
- Confías en tu SL/TP
- Quieres dar más espacio a la operación
- Estrategia más pasiva

---

#### `EA_Comment` (Comentario)
- **Descripción**: Texto que aparecerá en el historial de operaciones
- **Valor por defecto**: "EMA Cross"
- **Utilidad**: Identificar fácilmente las operaciones del EA

---

## Uso del EA

### Inicio Rápido (3 Pasos)

#### 1️⃣ Abre un Gráfico
- Selecciona tu par favorito (EURUSD, GBPUSD, etc.)
- Elige un timeframe (H1 recomendado para principiantes)

#### 2️⃣ Arrastra el EA al Gráfico
- Navegador → Expert Advisors → EMA_Crossover_EA
- Arrastra al gráfico

#### 3️⃣ Activa AlgoTrading
- Haz clic en el botón **AlgoTrading** (debe estar verde ✅)

**¡Listo!** El EA empezará a monitorear el mercado automáticamente.

---

### Monitoreo del EA

#### 📊 Verificar que Está Funcionando

1. **En el Gráfico** (esquina superior derecha):
   ```
   EMA_Crossover_EA
   😊 ← Cara sonriente = Funcionando correctamente
   😞 ← Cara triste = Hay un problema
   ```

2. **En la Pestaña "Expertos"**:
   - Ve a: Vista → Caja de herramientas → Expertos
   - Deberías ver mensajes del EA

**Mensaje de Inicio Correcto**:
```
╔════════════════════════════════════════════════════════╗
║    EA EMA CROSSOVER INICIALIZADO CORRECTAMENTE        ║
╚════════════════════════════════════════════════════════╝
Símbolo: EURUSD
Timeframe: H1
EMA Rápida: 10 periodos
EMA Lenta: 25 periodos
...
```

---

#### 📈 Ver las Operaciones

**Posiciones Abiertas**:
- Ve a: Vista → Caja de herramientas → Comercio
- Aquí verás todas las posiciones activas

**Historial de Operaciones**:
- Ve a: Vista → Caja de herramientas → Historial de cuenta
- Haz clic derecho → Selecciona el periodo (hoy, esta semana, etc.)

---

### Modificar Configuración

#### Mientras el EA Está Activo:

1. Haz clic derecho en el gráfico
2. Expert Advisors → Propiedades
3. Pestaña **Parámetros de entrada**
4. Modifica los valores
5. Haz clic en **OK**

**Nota**: Los cambios se aplicarán desde ese momento, no afectarán operaciones ya abiertas.

---

### Detener el EA

#### Opción 1: Desactivar AlgoTrading
- Haz clic en el botón **AlgoTrading** (se pondrá rojo ❌)
- El EA dejará de abrir nuevas operaciones
- Las posiciones abiertas permanecerán

#### Opción 2: Eliminar del Gráfico
- Haz clic derecho en el gráfico
- Expert Advisors → Eliminar
- El EA se detendrá completamente

---

## Interpretación de Señales

### Mensajes del EA en la Pestaña "Expertos"

#### ✅ Posición BUY Abierta:
```
╔════════════════════════════════════════════════════════╗
║           POSICIÓN BUY ABIERTA EXITOSAMENTE           ║
╚════════════════════════════════════════════════════════╝
Ticket: 123456789
Precio de entrada: 1.10500
Stop Loss: 1.09500 (100 pips)
Take Profit: 1.12500 (200 pips)
Lote: 0.01
EMA Rápida[0]: 1.10520
EMA Lenta[0]: 1.10480
```

**Interpretación**:
- El EA abrió una compra en EURUSD a 1.10500
- Si el precio baja a 1.09500 → Pérdida de ~100 pips
- Si el precio sube a 1.12500 → Ganancia de ~200 pips
- La EMA rápida (1.10520) está por encima de la lenta (1.10480) → Tendencia alcista

---

#### ✅ Posición Cerrada:
```
════════════════════════════════════════════════════════
POSICIÓN CERRADA
Razón: Cruce bajista detectado
════════════════════════════════════════════════════════
```

**Interpretación**:
- El EA cerró la posición porque detectó un cruce inverso
- Revisa el historial para ver si fue ganancia o pérdida

---

#### ❌ Error al Abrir Posición:
```
ERROR al abrir posición BUY. Código: 10014
Razón: Invalid volume
```

**Posibles causas**:
- El tamaño del lote es incorrecto
- No hay suficiente margen
- El símbolo no permite ese volumen

**Solución**:
- Verifica el parámetro `Lots`
- Consulta los requisitos mínimos/máximos de tu broker

---

## Gestión de Riesgo

### Reglas de Oro

#### 1️⃣ Regla del 1-2%
**Nunca arriesgues más del 1-2% de tu capital por operación**

**Ejemplo**:
- Capital: $1,000
- Riesgo máximo por operación (2%): $20
- Si tu SL es 100 pips y cada pip vale $0.10 (lote 0.01):
  - Riesgo = 0.01 × $0.10 × 100 = $10 ✅ Correcto (1% de $1,000)

---

#### 2️⃣ Diversificación
**No pongas todos los huevos en una canasta**

- Usa el EA en múltiples pares (EURUSD, GBPUSD, USDJPY)
- Diversifica timeframes (H1 en un par, H4 en otro)
- No abras más de 3-5 posiciones simultáneas

---

#### 3️⃣ Ratio Riesgo/Beneficio
**Siempre busca ganar más de lo que arriesgas**

**Ratios recomendados**:
- ⭐ **1:2** → Arriesgas 100 pips para ganar 200 pips
- ⭐ **1:1.5** → Arriesgas 100 pips para ganar 150 pips
- ❌ **1:1** → Solo empatas a largo plazo

---

#### 4️⃣ Drawdown Máximo
**Define una pérdida máxima aceptable**

- Si pierdes el 20% de tu capital → **DETÉN EL EA** y revisa la estrategia
- Nunca intentes "recuperar" pérdidas aumentando el lote

---

### Tamaño de Lote Según Capital

| Capital | Lote Recomendado | Riesgo por Op (100 pips SL) |
|---------|------------------|----------------------------|
| $100 | 0.01 | $1 (1%) |
| $500 | 0.01 | $1 (0.2%) |
| $1,000 | 0.01 - 0.02 | $1-2 (0.1-0.2%) |
| $5,000 | 0.05 - 0.10 | $5-10 (0.1-0.2%) |
| $10,000 | 0.10 - 0.20 | $10-20 (0.1-0.2%) |

---

## Optimización

### ¿Qué es Optimizar?

**Optimizar** significa encontrar los mejores valores para los parámetros del EA basándose en datos históricos.

### Cómo Optimizar en MetaTrader 5

#### 1️⃣ Abrir el Probador de Estrategias
- Presiona **Ctrl + R**
- O ve a: Vista → Probador de estrategias

#### 2️⃣ Configurar el Probador
- **Expert Advisor**: Selecciona `EMA_Crossover_EA`
- **Símbolo**: Elige el par (ej: EURUSD)
- **Periodo**: Elige el timeframe (ej: H1)
- **Fecha**: Selecciona un rango (ej: 1 año atrás hasta hoy)
- **Modo**: Selecciona "Optimización"

#### 3️⃣ Seleccionar Parámetros a Optimizar
- Haz clic en **Parámetros de entrada**
- Marca la casilla de los parámetros que quieres optimizar (ej: `Fast_MA_Period`, `Slow_MA_Period`)
- Define rangos:
  - **Fast_MA_Period**: Start=5, Step=1, Stop=20
  - **Slow_MA_Period**: Start=20, Step=5, Stop=50

#### 4️⃣ Ejecutar Optimización
- Haz clic en **Iniciar**
- Espera a que termine (puede tardar minutos u horas)

#### 5️⃣ Analizar Resultados
- Ve a la pestaña **Resultados de optimización**
- Ordena por "Beneficio neto" o "Factor de beneficio"
- **No elijas el mejor resultado directamente** (puede ser sobreoptimización)
- Elige valores que funcionen bien en varios escenarios

---

### Consejos de Optimización

#### ⚠️ Evita la Sobreoptimización (Overfitting)
- No optimices con datos de menos de 6 meses
- Prueba los parámetros optimizados en datos diferentes (forward testing)
- Si funciona perfectamente en el pasado pero mal en demo → Sobreoptimización

#### ✅ Busca Robustez
- Parámetros que funcionen bien en **múltiples pares**
- Resultados consistentes en **diferentes periodos**
- No busques perfección, busca consistencia

---

## Mejores Prácticas

### 1️⃣ Prueba SIEMPRE en Demo Primero
- Mínimo **1-2 semanas** de prueba en cuenta demo
- Verifica que el EA funciona como esperas
- Analiza los resultados

### 2️⃣ Empieza con Configuración Conservadora
- Lotes pequeños (0.01)
- SL amplios (100-150 pips)
- Ratio 1:2 (TP = 2 × SL)

### 3️⃣ Monitorea Regularmente
- Revisa las operaciones diariamente
- Verifica mensajes de error en la pestaña "Expertos"
- Analiza el historial semanalmente

### 4️⃣ Lleva un Diario de Trading
- Anota cambios de parámetros
- Registra resultados
- Identifica patrones de éxito/fracaso

### 5️⃣ No Cambies Parámetros Constantemente
- Dale tiempo al EA (mínimo 20-30 operaciones)
- No modifiques después de 2-3 pérdidas seguidas
- Evalúa resultados a largo plazo

### 6️⃣ Respeta tu Gestión de Riesgo
- No aumentes el lote después de pérdidas
- No quites el SL "para darle espacio"
- Sigue tu plan

---

## Ejemplos Prácticos

### Ejemplo 1: Configuración Conservadora (Principiante)

**Perfil**: Principiante, capital $500, cuenta demo

**Configuración**:
```
Fast_MA_Period = 10
Slow_MA_Period = 30
Lots = 0.01
StopLoss_Pips = 150
TakeProfit_Pips = 300 (ratio 1:2)
CloseOnOpposite = true
```

**Timeframe**: H4
**Par**: EURUSD

**Ventajas**:
- Pocas señales (más tiempo para analizar)
- Bajo riesgo
- Ratio favorable

**Desventajas**:
- Ganancias lentas
- Requiere paciencia

---

### Ejemplo 2: Configuración Agresiva (Avanzado)

**Perfil**: Trader experimentado, capital $5,000, probado en demo

**Configuración**:
```
Fast_MA_Period = 5
Slow_MA_Period = 20
Lots = 0.05
StopLoss_Pips = 50
TakeProfit_Pips = 100 (ratio 1:2)
CloseOnOpposite = true
```

**Timeframe**: M15 o H1
**Par**: GBPUSD, EURUSD

**Ventajas**:
- Muchas señales (trading activo)
- Potencial de ganancias rápidas

**Desventajas**:
- Mayor riesgo
- Más "ruido" (señales falsas)
- Requiere experiencia

---

### Ejemplo 3: Configuración Balanceada (Intermedio)

**Perfil**: Trader con experiencia moderada, capital $2,000

**Configuración**:
```
Fast_MA_Period = 12
Slow_MA_Period = 26
Lots = 0.02
StopLoss_Pips = 80
TakeProfit_Pips = 160 (ratio 1:2)
CloseOnOpposite = true
```

**Timeframe**: H1
**Par**: EURUSD, USDJPY

**Ventajas**:
- Balance entre frecuencia y calidad de señales
- Riesgo moderado
- Adecuado para la mayoría de traders

---

## 📊 Timeframes Recomendados por Estilo

| Estilo de Trading | Timeframe | Fast MA | Slow MA | SL (pips) | TP (pips) |
|-------------------|-----------|---------|---------|-----------|-----------|
| **Scalping** | M5 - M15 | 5 | 15 | 20-30 | 40-60 |
| **Day Trading** | M15 - H1 | 10 | 25 | 50-100 | 100-200 |
| **Swing Trading** | H4 - D1 | 12 | 26 | 100-150 | 200-300 |
| **Posición** | D1 - W1 | 20 | 50 | 200-300 | 400-600 |

---

## 🎯 Checklist del Usuario

Antes de usar el EA en cuenta real, verifica:

- [ ] Lo probé en demo por al menos 1-2 semanas
- [ ] Entiendo cómo funciona la estrategia EMA
- [ ] Configuré un tamaño de lote apropiado (máx 1-2% riesgo)
- [ ] Definí mi SL y TP basándome en análisis (no al azar)
- [ ] Tengo un ratio riesgo/beneficio mínimo de 1:1.5
- [ ] Configuré `CloseOnOpposite` según mi estrategia
- [ ] Probé en múltiples pares y timeframes
- [ ] Leí y entendí toda la documentación
- [ ] Tengo un plan de gestión de riesgo
- [ ] Estoy preparado para pérdidas ocasionales

---

## ⚠️ Recordatorios Finales

> **Ningún EA gana el 100% del tiempo.** Las pérdidas son parte del trading.

> **Los resultados pasados NO garantizan resultados futuros.** El mercado cambia constantemente.

> **NUNCA arriesgues dinero que no puedas permitirte perder.**

> **El trading requiere educación, práctica y disciplina.** Un EA es una herramienta, no una solución mágica.

---

**¡Buena suerte y happy trading!** 📈🚀

Para más información, consulta:
- **FAQ.md** - Preguntas frecuentes
- **DOCUMENTACION_TECNICA.md** - Detalles técnicos del código
- **GUIA_INSTALACION.md** - Instalación paso a paso
