# 🔧 Documentación Técnica - EMA Crossover EA

## Tabla de Contenidos
1. [Arquitectura del EA](#arquitectura-del-ea)
2. [Estructura del Código](#estructura-del-código)
3. [Funciones Principales](#funciones-principales)
4. [Flujo de Ejecución](#flujo-de-ejecución)
5. [Indicadores Técnicos](#indicadores-técnicos)
6. [Gestión de Órdenes](#gestión-de-órdenes)
7. [Detección de Cruces](#detección-de-cruces)
8. [Cálculo de Pips](#cálculo-de-pips)
9. [Manejo de Errores](#manejo-de-errores)
10. [Optimizaciones](#optimizaciones)
11. [Modificación del Código](#modificación-del-código)

---

## Arquitectura del EA

### Diagrama de Componentes

```
┌─────────────────────────────────────────────────────────┐
│                  EMA_Crossover_EA.mq5                   │
└─────────────────────────────────────────────────────────┘
                           │
        ┌──────────────────┼──────────────────┐
        │                  │                  │
        ▼                  ▼                  ▼
┌──────────────┐  ┌──────────────┐  ┌──────────────┐
│   OnInit()   │  │   OnTick()   │  │ OnDeinit()   │
│Inicialización│  │ Lógica Main  │  │  Limpieza    │
└──────────────┘  └──────────────┘  └──────────────┘
                           │
        ┌──────────────────┼──────────────────┐
        │                  │                  │
        ▼                  ▼                  ▼
┌──────────────┐  ┌──────────────┐  ┌──────────────┐
│ Indicadores  │  │  Detección   │  │   Gestión    │
│   (EMAs)     │  │   Cruces     │  │  Órdenes     │
└──────────────┘  └──────────────┘  └──────────────┘
                                             │
                        ┌────────────────────┼────────────────────┐
                        │                    │                    │
                        ▼                    ▼                    ▼
                ┌──────────────┐    ┌──────────────┐    ┌──────────────┐
                │   OpenBuy()  │    │  OpenSell()  │    │ClosePosition()│
                └──────────────┘    └──────────────┘    └──────────────┘
```

---

## Estructura del Código

### 1. Declaración de Propiedades

```mql5
#property copyright "Expert MQL5 Programmer"
#property link      ""
#property version   "1.00"
#property strict
#property description "Estrategia de Cruce de Medias Móviles Exponenciales"
```

**Propósito**: Metadatos del EA que aparecen en MetaTrader 5

---

### 2. Inclusión de Librerías

```mql5
#include <Trade\Trade.mqh>
```

**Librería**: `Trade.mqh`
**Contenido**: Clase `CTrade` para gestión avanzada de órdenes
**Alternativa**: Funciones nativas `OrderSend()`, `PositionClose()` (menos recomendado)

**Ventajas de usar CTrade**:
- ✅ Manejo automático de errores
- ✅ Reintentos automáticos
- ✅ Código más limpio y legible
- ✅ Compatible con hedge y netting accounts

---

### 3. Parámetros de Entrada

```mql5
input group "=== Configuración de Medias Móviles ==="
input int      Fast_MA_Period = 10;
input int      Slow_MA_Period = 25;

input group "=== Gestión de Dinero ==="
input double   Lots = 0.01;

input group "=== Gestión de Riesgo ==="
input int      StopLoss_Pips = 100;
input int      TakeProfit_Pips = 200;

input group "=== Opciones Adicionales ==="
input bool     CloseOnOpposite = true;
input string   EA_Comment = "EMA Cross";
```

**Palabra clave `input`**:
- Hace que la variable sea configurable desde la interfaz de MT5
- El usuario puede modificarla sin editar el código

**`input group`**:
- Organiza visualmente los parámetros en secciones
- Solo cosmético, no afecta funcionalidad

---

### 4. Variables Globales

```mql5
CTrade trade;                    // Objeto para ejecutar órdenes
int fast_ma_handle;              // Handle del indicador EMA rápida
int slow_ma_handle;              // Handle del indicador EMA lenta
double fast_ma[];                // Buffer para valores de EMA rápida
double slow_ma[];                // Buffer para valores de EMA lenta
```

**Tipos de Variables**:

| Variable | Tipo | Propósito |
|----------|------|-----------|
| `trade` | CTrade | Gestión de órdenes (abrir, cerrar) |
| `fast_ma_handle` | int | Identificador del indicador EMA rápida |
| `slow_ma_handle` | int | Identificador del indicador EMA lenta |
| `fast_ma[]` | double[] | Array para almacenar valores de EMA rápida |
| `slow_ma[]` | double[] | Array para almacenar valores de EMA lenta |

---

## Funciones Principales

### 1. `OnInit()` - Inicialización

**Propósito**: Se ejecuta **una sola vez** cuando el EA se carga en el gráfico

**Responsabilidades**:
1. Validar parámetros de entrada
2. Crear handles de indicadores
3. Configurar arrays
4. Configurar objeto `CTrade`
5. Mostrar mensaje de confirmación

**Código Explicado**:

```mql5
int OnInit()
{
   // PASO 1: Validar parámetros
   if(Fast_MA_Period >= Slow_MA_Period)
   {
      Print("ERROR: EMA rápida debe ser < EMA lenta");
      return(INIT_PARAMETERS_INCORRECT);  // Detiene inicialización
   }

   // PASO 2: Crear indicadores
   fast_ma_handle = iMA(_Symbol, PERIOD_CURRENT, Fast_MA_Period, 0, MODE_EMA, PRICE_CLOSE);
   slow_ma_handle = iMA(_Symbol, PERIOD_CURRENT, Slow_MA_Period, 0, MODE_EMA, PRICE_CLOSE);

   // PASO 3: Verificar creación exitosa
   if(fast_ma_handle == INVALID_HANDLE || slow_ma_handle == INVALID_HANDLE)
   {
      Print("ERROR: No se pudieron crear indicadores");
      return(INIT_FAILED);
   }

   // PASO 4: Configurar arrays como series (índice 0 = más reciente)
   ArraySetAsSeries(fast_ma, true);
   ArraySetAsSeries(slow_ma, true);

   // PASO 5: Configurar magic number (opcional)
   trade.SetExpertMagicNumber(123456);

   return(INIT_SUCCEEDED);  // Inicialización exitosa
}
```

**Valores de Retorno**:
- `INIT_SUCCEEDED` → Todo OK, el EA funcionará
- `INIT_FAILED` → Error crítico, EA se detendrá
- `INIT_PARAMETERS_INCORRECT` → Parámetros inválidos

---

### 2. `OnTick()` - Lógica Principal

**Propósito**: Se ejecuta en **cada tick** (cambio de precio)

**Optimización Importante**:
```mql5
void OnTick()
{
   // Solo ejecutar en nueva barra (optimización)
   static datetime last_bar_time = 0;
   datetime current_bar_time = iTime(_Symbol, PERIOD_CURRENT, 0);

   if(current_bar_time == last_bar_time)
      return;  // No es nueva barra, salir

   last_bar_time = current_bar_time;

   // ... resto del código
}
```

**¿Por qué esta optimización?**
- Sin ella, el código se ejecuta en **cada tick** (cientos de veces por minuto)
- Con ella, solo se ejecuta en **cada nueva barra** (una vez por hora en H1)
- Reduce significativamente el uso de CPU
- Evita señales duplicadas

**Flujo de `OnTick()`**:
1. ✅ Verificar nueva barra
2. ✅ Copiar valores de EMAs
3. ✅ Verificar posiciones abiertas
4. ✅ Detectar cruces
5. ✅ Ejecutar acciones (abrir/cerrar)

---

### 3. `OnDeinit()` - Limpieza

**Propósito**: Se ejecuta cuando el EA se detiene o se elimina del gráfico

```mql5
void OnDeinit(const int reason)
{
   // Liberar recursos de indicadores
   if(fast_ma_handle != INVALID_HANDLE)
      IndicatorRelease(fast_ma_handle);
   if(slow_ma_handle != INVALID_HANDLE)
      IndicatorRelease(slow_ma_handle);

   Print("EA detenido. Razón: ", GetDeinitReasonText(reason));
}
```

**¿Por qué es importante?**
- Libera memoria (handles de indicadores)
- Previene memory leaks
- Buena práctica de programación

---

## Flujo de Ejecución

### Diagrama de Flujo Completo

```
┌─────────────────┐
│  EA se carga    │
│  en gráfico     │
└────────┬────────┘
         │
         ▼
┌─────────────────┐
│   OnInit()      │◄─── Se ejecuta UNA vez
│  - Validar      │
│  - Crear EMAs   │
│  - Configurar   │
└────────┬────────┘
         │
         ▼
    ¿Éxito?
         │
    ┌────┴────┐
    │         │
   SÍ        NO
    │         │
    │         ▼
    │    EA se detiene
    │
    ▼
┌─────────────────┐
│  Esperar tick   │
└────────┬────────┘
         │
         ▼
┌─────────────────┐
│   OnTick()      │◄─── Se ejecuta en CADA tick
└────────┬────────┘
         │
         ▼
  ¿Nueva barra?
         │
    ┌────┴────┐
    │         │
   NO        SÍ
    │         │
    │         ▼
    │  ┌──────────────┐
    │  │Copiar EMAs   │
    │  └──────┬───────┘
    │         │
    │         ▼
    │  ┌──────────────┐
    │  │¿Hay posición?│
    │  └──────┬───────┘
    │         │
    │    ┌────┴────┐
    │    │         │
    │   SÍ        NO
    │    │         │
    │    │         ▼
    │    │  ┌──────────────┐
    │    │  │¿Cruce alcista?│
    │    │  └──────┬───────┘
    │    │         │
    │    │        SÍ → OpenBuy()
    │    │         │
    │    │        NO
    │    │         │
    │    │         ▼
    │    │  ┌──────────────┐
    │    │  │¿Cruce bajista?│
    │    │  └──────┬───────┘
    │    │         │
    │    │        SÍ → OpenSell()
    │    │
    │    ▼
    │  ┌──────────────┐
    │  │¿Cruce inverso?│
    │  └──────┬───────┘
    │         │
    │        SÍ → ClosePosition()
    │
    └────────┬────────┘
             │
             ▼
     Volver a esperar tick
```

---

## Indicadores Técnicos

### Creación de Indicadores EMA

```mql5
fast_ma_handle = iMA(_Symbol, PERIOD_CURRENT, Fast_MA_Period, 0, MODE_EMA, PRICE_CLOSE);
```

**Parámetros de `iMA()`**:

| Parámetro | Valor | Descripción |
|-----------|-------|-------------|
| `symbol` | `_Symbol` | Símbolo actual (ej: EURUSD) |
| `period` | `PERIOD_CURRENT` | Timeframe actual (ej: H1) |
| `ma_period` | `Fast_MA_Period` | Número de periodos (ej: 10) |
| `ma_shift` | `0` | Desplazamiento (0 = sin desplazar) |
| `ma_method` | `MODE_EMA` | Tipo: EMA (exponencial) |
| `applied_price` | `PRICE_CLOSE` | Precio a usar (cierre de vela) |

**Retorno**:
- `int` → Handle (identificador) del indicador
- `INVALID_HANDLE` → Error al crear

---

### Copia de Valores del Indicador

```mql5
if(CopyBuffer(fast_ma_handle, 0, 0, 3, fast_ma) < 0)
{
   Print("Error al copiar EMA rápida");
   return;
}
```

**Parámetros de `CopyBuffer()`**:

| Parámetro | Valor | Descripción |
|-----------|-------|-------------|
| `indicator_handle` | `fast_ma_handle` | Handle del indicador |
| `buffer_num` | `0` | Número de buffer (0 para EMA) |
| `start_pos` | `0` | Posición inicial (0 = más reciente) |
| `count` | `3` | Cantidad de valores a copiar |
| `buffer[]` | `fast_ma` | Array destino |

**Retorno**:
- `≥ 0` → Número de valores copiados (éxito)
- `< 0` → Error

**¿Por qué copiar 3 valores?**
- Índice `[0]` → Barra actual (más reciente)
- Índice `[1]` → Barra anterior
- Índice `[2]` → Barra anterior a la anterior (backup)

---

### Arrays como Series

```mql5
ArraySetAsSeries(fast_ma, true);
```

**Efecto**:
- `true` → Índice [0] = valor más reciente (como en gráficos)
- `false` → Índice [0] = valor más antiguo

**Recomendación**: Siempre usar `true` para facilitar lectura del código

---

## Gestión de Órdenes

### Clase CTrade

```mql5
CTrade trade;
```

**Métodos principales**:

| Método | Descripción | Retorno |
|--------|-------------|---------|
| `Buy()` | Abre posición de compra | `bool` |
| `Sell()` | Abre posición de venta | `bool` |
| `PositionClose()` | Cierra posición | `bool` |
| `SetExpertMagicNumber()` | Define magic number | `void` |
| `ResultOrder()` | Ticket de la última orden | `ulong` |
| `ResultRetcode()` | Código de resultado | `uint` |
| `ResultRetcodeDescription()` | Descripción del resultado | `string` |

---

### Abrir Posición BUY

```mql5
void OpenBuy()
{
   double ask = SymbolInfoDouble(_Symbol, SYMBOL_ASK);
   int digits = (int)SymbolInfoInteger(_Symbol, SYMBOL_DIGITS);

   double sl = NormalizeDouble(ask - PipsToPrice(StopLoss_Pips), digits);
   double tp = NormalizeDouble(ask + PipsToPrice(TakeProfit_Pips), digits);

   if(trade.Buy(Lots, _Symbol, ask, sl, tp, EA_Comment))
   {
      Print("BUY abierta. Ticket: ", trade.ResultOrder());
   }
   else
   {
      Print("Error: ", trade.ResultRetcodeDescription());
   }
}
```

**Parámetros de `trade.Buy()`**:

| Parámetro | Tipo | Descripción |
|-----------|------|-------------|
| `volume` | `double` | Tamaño del lote (ej: 0.01) |
| `symbol` | `string` | Par a operar (ej: "EURUSD") |
| `price` | `double` | Precio de apertura (Ask para BUY) |
| `sl` | `double` | Precio de Stop Loss |
| `tp` | `double` | Precio de Take Profit |
| `comment` | `string` | Comentario de la orden |

---

### Abrir Posición SELL

```mql5
void OpenSell()
{
   double bid = SymbolInfoDouble(_Symbol, SYMBOL_BID);
   int digits = (int)SymbolInfoInteger(_Symbol, SYMBOL_DIGITS);

   double sl = NormalizeDouble(bid + PipsToPrice(StopLoss_Pips), digits);
   double tp = NormalizeDouble(bid - PipsToPrice(TakeProfit_Pips), digits);

   if(trade.Sell(Lots, _Symbol, bid, sl, tp, EA_Comment))
   {
      Print("SELL abierta. Ticket: ", trade.ResultOrder());
   }
}
```

**Diferencias BUY vs SELL**:

|  | BUY | SELL |
|--|-----|------|
| **Precio de apertura** | Ask (precio de compra) | Bid (precio de venta) |
| **Stop Loss** | `ask - SL_pips` | `bid + SL_pips` |
| **Take Profit** | `ask + TP_pips` | `bid - TP_pips` |

---

### Cerrar Posición

```mql5
void ClosePosition(string reason)
{
   if(trade.PositionClose(_Symbol))
   {
      Print("Posición cerrada. Razón: ", reason);
   }
   else
   {
      Print("Error al cerrar. Código: ", GetLastError());
   }
}
```

**Nota**: `PositionClose()` cierra la posición del símbolo actual automáticamente.

---

## Detección de Cruces

### Cruce Alcista (BUY Signal)

```mql5
bool DetectBullishCross()
{
   return (fast_ma[1] <= slow_ma[1]) && (fast_ma[0] > slow_ma[0]);
}
```

**Lógica**:
1. En la barra **anterior** `[1]`: EMA rápida ≤ EMA lenta
2. En la barra **actual** `[0]`: EMA rápida > EMA lenta
3. **Conclusión**: La EMA rápida acaba de cruzar **por encima**

**Visualización**:
```
Barra [1]:    ──────── (EMA lenta)
              ──────── (EMA rápida)  ← Igual o debajo

Barra [0]:    ──────── (EMA lenta)
                 ╱
                ╱ (EMA rápida)  ← Ahora arriba → SEÑAL BUY
```

---

### Cruce Bajista (SELL Signal)

```mql5
bool DetectBearishCross()
{
   return (fast_ma[1] >= slow_ma[1]) && (fast_ma[0] < slow_ma[0]);
}
```

**Lógica**:
1. En la barra **anterior** `[1]`: EMA rápida ≥ EMA lenta
2. En la barra **actual** `[0]`: EMA rápida < EMA lenta
3. **Conclusión**: La EMA rápida acaba de cruzar **por debajo**

**Visualización**:
```
Barra [1]:    ──────── (EMA rápida)  ← Igual o arriba
              ──────── (EMA lenta)

Barra [0]:         ╲
                    ╲ (EMA rápida)  ← Ahora debajo → SEÑAL SELL
              ──────── (EMA lenta)
```

---

## Cálculo de Pips

### Función `PipsToPrice()`

```mql5
double PipsToPrice(int pips)
{
   double point = SymbolInfoDouble(_Symbol, SYMBOL_POINT);
   int digits = (int)SymbolInfoInteger(_Symbol, SYMBOL_DIGITS);

   if(digits == 3 || digits == 5)
      return pips * point * 10;
   else
      return pips * point;
}
```

**Problema que resuelve**:
- En Forex, algunos brokers usan **5 dígitos** (ej: EURUSD = 1.10523)
- Otros usan **3 dígitos** para Yen (ej: USDJPY = 110.523)
- **1 pip** ≠ **1 point** en estos casos

**Tabla de Conversión**:

| Par | Dígitos | 1 Point | 1 Pip | Factor |
|-----|---------|---------|-------|--------|
| EURUSD | 5 | 0.00001 | 0.0001 | ×10 |
| GBPUSD | 5 | 0.00001 | 0.0001 | ×10 |
| USDJPY | 3 | 0.001 | 0.01 | ×10 |
| Gold (XAU) | 2 | 0.01 | 0.01 | ×1 |
| Oil (WTI) | 2 | 0.01 | 0.01 | ×1 |

**Ejemplo**:
```mql5
// EURUSD (5 dígitos)
StopLoss_Pips = 100
point = 0.00001
PipsToPrice(100) = 100 × 0.00001 × 10 = 0.0100 (100 pips reales)
```

---

### Normalización de Precios

```mql5
double sl = NormalizeDouble(ask - PipsToPrice(StopLoss_Pips), digits);
```

**`NormalizeDouble()`**:
- Redondea el número al número de dígitos especificado
- **Esencial** para evitar errores "Invalid stops" del broker

**Ejemplo sin normalizar**:
```mql5
ask = 1.10500
SL = 1.10500 - 0.0100 = 1.09500000000001  // Error de precisión
// Broker rechaza la orden
```

**Ejemplo con normalizar**:
```mql5
ask = 1.10500
SL = NormalizeDouble(1.10500 - 0.0100, 5) = 1.09500  // Correcto
// Broker acepta la orden
```

---

## Manejo de Errores

### Códigos de Error Comunes

```mql5
if(!trade.Buy(Lots, _Symbol, ask, sl, tp, EA_Comment))
{
   Print("Error: ", GetLastError());
   Print("Descripción: ", trade.ResultRetcodeDescription());
}
```

**Códigos MQL5 Comunes**:

| Código | Nombre | Causa | Solución |
|--------|--------|-------|----------|
| 10004 | TRADE_RETCODE_REQUOTE | Precio cambió | Reintentar |
| 10006 | TRADE_RETCODE_REJECT | Orden rechazada | Verificar parámetros |
| 10013 | TRADE_RETCODE_INVALID_ORDER | Orden inválida | Revisar SL/TP |
| 10014 | TRADE_RETCODE_INVALID_VOLUME | Volumen inválido | Ajustar lote |
| 10015 | TRADE_RETCODE_INVALID_PRICE | Precio inválido | Normalizar precio |
| 10016 | TRADE_RETCODE_INVALID_STOPS | SL/TP inválido | Revisar niveles de stop |
| 10019 | TRADE_RETCODE_NO_MONEY | Saldo insuficiente | Reducir lote |

---

### Función `GetDeinitReasonText()`

```mql5
string GetDeinitReasonText(int reason)
{
   switch(reason)
   {
      case REASON_PROGRAM:     return "Terminado por el usuario";
      case REASON_REMOVE:      return "Eliminado del gráfico";
      case REASON_RECOMPILE:   return "Recompilado";
      case REASON_CHARTCHANGE: return "Cambio de símbolo/periodo";
      case REASON_CHARTCLOSE:  return "Gráfico cerrado";
      case REASON_PARAMETERS:  return "Parámetros modificados";
      default:                 return "Razón desconocida";
   }
}
```

**Propósito**: Registrar por qué se detuvo el EA (útil para debugging)

---

## Optimizaciones

### 1. Ejecución Solo en Nueva Barra

```mql5
static datetime last_bar_time = 0;
datetime current_bar_time = iTime(_Symbol, PERIOD_CURRENT, 0);

if(current_bar_time == last_bar_time)
   return;

last_bar_time = current_bar_time;
```

**Beneficio**:
- Reduce ejecuciones de ~1000/hora a ~1/hora (en H1)
- Ahorra CPU
- Evita señales duplicadas

---

### 2. Validación de Parámetros en `OnInit()`

```mql5
if(Fast_MA_Period >= Slow_MA_Period)
{
   Print("ERROR");
   return(INIT_PARAMETERS_INCORRECT);
}
```

**Beneficio**:
- Detecta errores **antes** de empezar a operar
- Evita comportamiento inesperado

---

### 3. Uso de `ArraySetAsSeries()`

```mql5
ArraySetAsSeries(fast_ma, true);
```

**Beneficio**:
- Código más intuitivo (`[0]` = más reciente)
- Menos errores de lógica

---

## Modificación del Código

### Añadir Filtro de Hora

**Objetivo**: Solo operar en ciertas horas del día

```mql5
// Añadir parámetros de entrada
input int StartHour = 8;   // Hora de inicio
input int EndHour = 18;    // Hora de fin

// En OnTick(), antes de detectar cruces:
MqlDateTime time_now;
TimeToStruct(TimeCurrent(), time_now);

if(time_now.hour < StartHour || time_now.hour > EndHour)
   return;  // Fuera del horario, no operar
```

---

### Añadir Trailing Stop

**Objetivo**: Mover el SL a favor de la ganancia

```mql5
// Añadir parámetro
input int TrailingStop_Pips = 50;

// Nueva función
void TrailStop()
{
   if(!PositionSelect(_Symbol))
      return;

   double point = SymbolInfoDouble(_Symbol, SYMBOL_POINT);
   int digits = (int)SymbolInfoInteger(_Symbol, SYMBOL_DIGITS);
   long type = PositionGetInteger(POSITION_TYPE);
   double open_price = PositionGetDouble(POSITION_PRICE_OPEN);
   double current_sl = PositionGetDouble(POSITION_SL);

   if(type == POSITION_TYPE_BUY)
   {
      double bid = SymbolInfoDouble(_Symbol, SYMBOL_BID);
      double new_sl = NormalizeDouble(bid - PipsToPrice(TrailingStop_Pips), digits);

      if(new_sl > current_sl && new_sl < bid)
      {
         trade.PositionModify(_Symbol, new_sl, PositionGetDouble(POSITION_TP));
      }
   }
   else if(type == POSITION_TYPE_SELL)
   {
      double ask = SymbolInfoDouble(_Symbol, SYMBOL_ASK);
      double new_sl = NormalizeDouble(ask + PipsToPrice(TrailingStop_Pips), digits);

      if(new_sl < current_sl && new_sl > ask)
      {
         trade.PositionModify(_Symbol, new_sl, PositionGetDouble(POSITION_TP));
      }
   }
}

// Llamar en OnTick()
void OnTick()
{
   // ... código existente ...

   TrailStop();  // Añadir esta línea
}
```

---

### Añadir Filtro de Spread

**Objetivo**: No operar si el spread es demasiado alto

```mql5
// Añadir parámetro
input int MaxSpread_Pips = 3;

// En OnTick(), antes de abrir órdenes:
long spread = SymbolInfoInteger(_Symbol, SYMBOL_SPREAD);
double point = SymbolInfoDouble(_Symbol, SYMBOL_POINT);
double spread_pips = spread * point / PipsToPrice(1);

if(spread_pips > MaxSpread_Pips)
{
   Print("Spread muy alto: ", spread_pips, " pips");
   return;
}
```

---

### Añadir Gestión de Dinero Avanzada

**Objetivo**: Calcular lote automáticamente basado en % de riesgo

```mql5
// Añadir parámetro
input double RiskPercent = 1.0;  // % del capital a arriesgar

// Nueva función
double CalculateLotSize()
{
   double balance = AccountInfoDouble(ACCOUNT_BALANCE);
   double risk_money = balance * RiskPercent / 100;
   double point = SymbolInfoDouble(_Symbol, SYMBOL_POINT);
   double tick_value = SymbolInfoDouble(_Symbol, SYMBOL_TRADE_TICK_VALUE);

   double lot_size = risk_money / (StopLoss_Pips * PipsToPrice(1) / point * tick_value);

   // Normalizar al step del broker
   double lot_step = SymbolInfoDouble(_Symbol, SYMBOL_VOLUME_STEP);
   lot_size = MathFloor(lot_size / lot_step) * lot_step;

   // Respetar límites
   double min_lot = SymbolInfoDouble(_Symbol, SYMBOL_VOLUME_MIN);
   double max_lot = SymbolInfoDouble(_Symbol, SYMBOL_VOLUME_MAX);

   if(lot_size < min_lot) lot_size = min_lot;
   if(lot_size > max_lot) lot_size = max_lot;

   return lot_size;
}

// Usar en OpenBuy() y OpenSell():
double calculated_lot = CalculateLotSize();
trade.Buy(calculated_lot, _Symbol, ask, sl, tp, EA_Comment);
```

---

## 📚 Recursos Adicionales

### Documentación Oficial MQL5
- [Referencia del lenguaje MQL5](https://www.mql5.com/es/docs)
- [Clase CTrade](https://www.mql5.com/es/docs/standardlibrary/tradeclasses/ctrade)
- [Funciones de indicadores](https://www.mql5.com/es/docs/indicators)

### Funciones Útiles de MQL5

| Función | Propósito |
|---------|-----------|
| `SymbolInfoDouble()` | Obtener información del símbolo (Ask, Bid, Point, etc.) |
| `SymbolInfoInteger()` | Obtener info entera (Digits, Spread, etc.) |
| `AccountInfoDouble()` | Info de la cuenta (Balance, Equity, Margin) |
| `PositionSelect()` | Verificar si hay posición abierta |
| `PositionGetDouble()` | Obtener datos de posición (SL, TP, Profit) |
| `PositionGetInteger()` | Obtener tipo de posición (BUY/SELL) |
| `TimeCurrent()` | Hora actual del servidor |
| `iTime()` | Tiempo de apertura de una barra |
| `MathFloor()` | Redondear hacia abajo |
| `NormalizeDouble()` | Redondear a N decimales |

---

## 🎯 Checklist para Modificar el Código

Antes de modificar el EA:

- [ ] Hice una copia de seguridad del código original
- [ ] Entiendo qué quiero cambiar y por qué
- [ ] Leí la documentación de las funciones que voy a usar
- [ ] Probé los cambios en el Strategy Tester primero
- [ ] Revisé que no hay errores de compilación
- [ ] Probé en cuenta demo antes de cuenta real
- [ ] Documenté los cambios que hice

---

**¡Buena suerte modificando el código!** 💻🚀

Para más información, consulta:
- **README.md** - Introducción general
- **MANUAL_USUARIO.md** - Guía de uso
- **FAQ.md** - Preguntas frecuentes
