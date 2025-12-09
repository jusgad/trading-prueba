# Expert Advisor - EMA Crossover (Cruce de Medias Móviles)

## 📋 Descripción General

**EMA Crossover EA** es un Expert Advisor (Asesor Experto) desarrollado para la plataforma **MetaTrader 5** que implementa automáticamente la estrategia de trading basada en el **cruce de Medias Móviles Exponenciales (EMA)**.

Esta estrategia es una de las más populares y utilizadas en el trading, especialmente para traders principiantes e intermedios, debido a su simplicidad y efectividad.

---

## 🎯 ¿Qué hace este EA?

El EA monitorea constantemente dos Medias Móviles Exponenciales:
- **EMA Rápida** (periodo corto, por defecto 10)
- **EMA Lenta** (periodo largo, por defecto 25)

### Lógica de Trading:

✅ **SEÑAL DE COMPRA (BUY)**
- Cuando la EMA rápida cruza **por encima** de la EMA lenta
- El EA abre automáticamente una posición de COMPRA

✅ **SEÑAL DE VENTA (SELL)**
- Cuando la EMA rápida cruza **por debajo** de la EMA lenta
- El EA abre automáticamente una posición de VENTA

✅ **CIERRE AUTOMÁTICO**
- El EA puede cerrar automáticamente las posiciones cuando detecta un cruce inverso

---

## 🌟 Características Principales

| Característica | Descripción |
|---------------|-------------|
| **Estrategia** | Cruce de Medias Móviles Exponenciales (EMA) |
| **Plataforma** | MetaTrader 5 (MT5) |
| **Lenguaje** | MQL5 |
| **Tipo** | Expert Advisor (EA) totalmente automático |
| **Gestión de riesgo** | Stop Loss y Take Profit configurables |
| **Personalizable** | Todos los parámetros son ajustables |
| **Cierre automático** | Opción de cerrar en señal opuesta |

---

## 📦 Contenido del Paquete

Este paquete incluye los siguientes archivos:

```
📁 EMA_Crossover_EA/
├── 📄 EMA_Crossover_EA.mq5           # Código fuente del Expert Advisor
├── 📄 README.md                       # Este archivo (Introducción)
├── 📄 MANUAL_USUARIO.md              # Manual completo del usuario
├── 📄 GUIA_INSTALACION.md            # Guía paso a paso de instalación
├── 📄 DOCUMENTACION_TECNICA.md       # Documentación técnica del código
└── 📄 FAQ.md                          # Preguntas frecuentes
```

---

## 🚀 Inicio Rápido

### 1️⃣ Instalación
Consulta la **[GUIA_INSTALACION.md](GUIA_INSTALACION.md)** para instrucciones detalladas paso a paso.

### 2️⃣ Configuración
Lee el **[MANUAL_USUARIO.md](MANUAL_USUARIO.md)** para aprender a configurar y usar el EA.

### 3️⃣ Uso Avanzado
Revisa la **[DOCUMENTACION_TECNICA.md](DOCUMENTACION_TECNICA.md)** si quieres entender el código.

---

## ⚙️ Parámetros Configurables

| Parámetro | Descripción | Valor por Defecto |
|-----------|-------------|-------------------|
| `Fast_MA_Period` | Periodo de la EMA rápida | 10 |
| `Slow_MA_Period` | Periodo de la EMA lenta | 25 |
| `Lots` | Tamaño del lote | 0.01 |
| `StopLoss_Pips` | Stop Loss en pips | 100 |
| `TakeProfit_Pips` | Take Profit en pips | 200 |
| `CloseOnOpposite` | Cerrar en señal opuesta | true |
| `EA_Comment` | Comentario de operaciones | "EMA Cross" |

---

## ⚠️ Advertencias Importantes

> **IMPORTANTE**: Este EA es una herramienta educativa y de demostración.

- ⚠️ **Prueba primero en cuenta DEMO** antes de usar en cuenta real
- ⚠️ El trading conlleva riesgos significativos de pérdida
- ⚠️ Los resultados pasados no garantizan resultados futuros
- ⚠️ Nunca arriesgues dinero que no puedas permitirte perder
- ⚠️ Asegúrate de entender completamente cómo funciona antes de usarlo

---

## 📚 Documentación Completa

Para información detallada, consulta los siguientes documentos:

1. **[GUIA_INSTALACION.md](GUIA_INSTALACION.md)** - Instalación paso a paso
2. **[MANUAL_USUARIO.md](MANUAL_USUARIO.md)** - Manual completo de uso
3. **[DOCUMENTACION_TECNICA.md](DOCUMENTACION_TECNICA.md)** - Detalles técnicos del código
4. **[FAQ.md](FAQ.md)** - Preguntas frecuentes y soluciones

---

## 🔧 Requisitos del Sistema

- **Plataforma**: MetaTrader 5 (build 3000 o superior)
- **Sistema Operativo**: Windows, macOS, o Linux
- **Conexión a Internet**: Requerida para trading en vivo
- **Cuenta**: Demo o Real con broker compatible con MT5

---

## 📞 Soporte y Ayuda

Si tienes problemas o preguntas:

1. Consulta primero el archivo **[FAQ.md](FAQ.md)**
2. Revisa la **[DOCUMENTACION_TECNICA.md](DOCUMENTACION_TECNICA.md)**
3. Verifica que seguiste correctamente la **[GUIA_INSTALACION.md](GUIA_INSTALACION.md)**

---

## 📜 Licencia

Este código se proporciona "tal cual" sin garantías de ningún tipo. Úsalo bajo tu propia responsabilidad.

---

## 🎓 Recursos de Aprendizaje

### Aprende más sobre Medias Móviles:
- [Wikipedia - Media Móvil](https://es.wikipedia.org/wiki/Media_m%C3%B3vil)
- [Investopedia - Moving Average](https://www.investopedia.com/terms/m/movingaverage.asp)

### Aprende MQL5:
- [Documentación oficial MQL5](https://www.mql5.com/es/docs)
- [Foro MQL5](https://www.mql5.com/es/forum)

---

## 📝 Versión

**Versión actual**: 1.00
**Fecha de lanzamiento**: 2025
**Lenguaje**: MQL5
**Plataforma**: MetaTrader 5

---

## 🎯 Próximos Pasos

1. ✅ Lee la **[GUIA_INSTALACION.md](GUIA_INSTALACION.md)**
2. ✅ Instala el EA en MetaTrader 5
3. ✅ Prueba en cuenta DEMO
4. ✅ Estudia el **[MANUAL_USUARIO.md](MANUAL_USUARIO.md)**
5. ✅ Optimiza los parámetros para tu estrategia

---

**¡Buena suerte con tu trading!** 📈📉
