# 📥 Guía de Instalación - EMA Crossover EA

## Tabla de Contenidos
1. [Requisitos Previos](#requisitos-previos)
2. [Paso 1: Descargar MetaTrader 5](#paso-1-descargar-metatrader-5)
3. [Paso 2: Ubicar la Carpeta de Datos](#paso-2-ubicar-la-carpeta-de-datos)
4. [Paso 3: Copiar el Archivo del EA](#paso-3-copiar-el-archivo-del-ea)
5. [Paso 4: Compilar el EA](#paso-4-compilar-el-ea)
6. [Paso 5: Activar el EA en un Gráfico](#paso-5-activar-el-ea-en-un-gráfico)
7. [Verificación de la Instalación](#verificación-de-la-instalación)
8. [Solución de Problemas](#solución-de-problemas)

---

## Requisitos Previos

Antes de comenzar, asegúrate de tener:

✅ **MetaTrader 5 instalado** (versión actualizada)
✅ **Cuenta de trading** (Demo o Real)
✅ **El archivo** `EMA_Crossover_EA.mq5`
✅ **Permisos de administrador** en tu computadora (para copiar archivos)

---

## Paso 1: Descargar MetaTrader 5

### Si aún no tienes MetaTrader 5:

1. **Visita la página oficial**: [https://www.metatrader5.com/](https://www.metatrader5.com/)
2. **Descarga la versión** para tu sistema operativo:
   - Windows
   - macOS
   - Linux

3. **Instala el programa** siguiendo las instrucciones del instalador

### Si ya tienes MetaTrader 5:

1. Abre MetaTrader 5
2. Ve a **Ayuda → Acerca de**
3. Verifica que tu versión sea **build 3000 o superior**
4. Si es necesario, actualiza desde **Ayuda → Buscar actualizaciones**

---

## Paso 2: Ubicar la Carpeta de Datos

### Opción A: Método Rápido (Recomendado)

1. **Abre MetaTrader 5**
2. En el menú superior, haz clic en **Archivo**
3. Selecciona **Abrir carpeta de datos**

   ![Abrir Carpeta de Datos](https://i.imgur.com/ejemplo.png)

4. Se abrirá el explorador de archivos en la carpeta correcta

### Opción B: Método Manual

La carpeta de datos generalmente se encuentra en:

**Windows:**
```
C:\Users\[TuUsuario]\AppData\Roaming\MetaQuotes\Terminal\[ID_Instalación]\
```

**macOS:**
```
~/Library/Application Support/MetaQuotes/Terminal/[ID_Instalación]/
```

**Linux:**
```
~/.wine/drive_c/users/[TuUsuario]/Application Data/MetaQuotes/Terminal/[ID_Instalación]/
```

---

## Paso 3: Copiar el Archivo del EA

1. **Dentro de la carpeta de datos**, navega a:
   ```
   MQL5 → Experts
   ```

2. **Copia el archivo** `EMA_Crossover_EA.mq5` en esta carpeta

   La ruta completa debería ser:
   ```
   [Carpeta de Datos]/MQL5/Experts/EMA_Crossover_EA.mq5
   ```

3. **Verifica** que el archivo se copió correctamente

---

## Paso 4: Compilar el EA

### Método A: Usando MetaEditor (Recomendado)

1. **Abre MetaEditor** desde MetaTrader 5:
   - Método 1: Presiona **F4**
   - Método 2: Ve a **Herramientas → Editor de MetaQuotes Language**

2. En MetaEditor, en el panel izquierdo (**Navegador**):
   - Expande **Experts**
   - Busca `EMA_Crossover_EA.mq5`
   - Haz **doble clic** para abrirlo

3. **Compila el archivo**:
   - Método 1: Presiona **F7**
   - Método 2: Haz clic en el botón **Compilar** (ícono de herramienta)
   - Método 3: Ve a **Archivo → Compilar**

4. **Verifica la compilación**:
   - En la pestaña **Errores** (parte inferior), deberías ver:
     ```
     0 error(s), 0 warning(s)
     ```
   - Si ves este mensaje, ¡la compilación fue exitosa! ✅

### Método B: Compilación Automática desde MT5

1. En MetaTrader 5, ve a **Vista → Navegador** (o presiona **Ctrl + N**)
2. En el panel Navegador, expande **Expert Advisors**
3. Haz clic derecho en `EMA_Crossover_EA`
4. Selecciona **Modificar**
5. Cuando se abra MetaEditor, presiona **F7** para compilar

---

## Paso 5: Activar el EA en un Gráfico

### 5.1 Abrir un Gráfico

1. En MetaTrader 5, selecciona un par de divisas (ej: EURUSD)
2. Haz clic derecho en el símbolo
3. Selecciona **Ventana de gráfico**

### 5.2 Configurar el Timeframe

1. Con el gráfico abierto, selecciona el timeframe deseado:
   - **H1** (1 hora) - Recomendado para principiantes
   - **M15** (15 minutos) - Para trading más activo
   - **H4** (4 horas) - Para swing trading

### 5.3 Arrastrar el EA al Gráfico

1. Ve a **Vista → Navegador** (o presiona **Ctrl + N**)
2. En el Navegador, expande **Expert Advisors**
3. Busca `EMA_Crossover_EA`
4. **Arrastra** el EA al gráfico

   ![Arrastrar EA](https://i.imgur.com/ejemplo2.png)

### 5.4 Configurar el EA

Aparecerá una ventana con las siguientes pestañas:

#### Pestaña "Común":
- ✅ **Marcar**: "Permitir trading algorítmico/automático"
- ✅ **Marcar**: "Permitir importación de DLL" (si es necesario)

#### Pestaña "Parámetros de entrada":

Aquí puedes configurar los parámetros del EA:

| Parámetro | Descripción | Valor Recomendado |
|-----------|-------------|-------------------|
| `Fast_MA_Period` | Periodo EMA rápida | 10 (predeterminado) |
| `Slow_MA_Period` | Periodo EMA lenta | 25 (predeterminado) |
| `Lots` | Tamaño del lote | 0.01 (para demo) |
| `StopLoss_Pips` | Stop Loss en pips | 100 |
| `TakeProfit_Pips` | Take Profit en pips | 200 |
| `CloseOnOpposite` | Cerrar en señal opuesta | true |
| `EA_Comment` | Comentario | "EMA Cross" |

**Para cuenta DEMO**: Usa los valores predeterminados o lotes pequeños (0.01)
**Para cuenta REAL**: ¡Sé muy cauteloso! Usa lotes muy pequeños al principio

### 5.5 Habilitar Trading Automático

1. En la barra superior de MetaTrader 5, busca el botón **"AlgoTrading"** o **"AutoTrading"**
2. **Haz clic** para activarlo (debe ponerse verde ✅)
3. Si está rojo ❌, el EA no podrá operar

---

## Verificación de la Instalación

### ✅ Checklist de Verificación:

1. **En el gráfico**, en la esquina superior derecha, deberías ver:
   ```
   EMA_Crossover_EA
   😊 (una cara sonriente)
   ```

2. **En la pestaña "Expertos"** (parte inferior de MT5):
   - Ve a **Vista → Caja de herramientas → Expertos**
   - Deberías ver mensajes como:
     ```
     ╔════════════════════════════════════════════════════════╗
     ║    EA EMA CROSSOVER INICIALIZADO CORRECTAMENTE        ║
     ╚════════════════════════════════════════════════════════╝
     ```

3. **En el gráfico**, deberías ver las dos EMAs (líneas):
   - Una línea (EMA rápida - 10 periodos)
   - Otra línea (EMA lenta - 25 periodos)

### 🎨 Visualizar las EMAs en el Gráfico (Opcional pero Recomendado):

Para ver las EMAs visualmente en el gráfico:

1. Ve a **Insertar → Indicadores → Tendencia → Moving Average**
2. Configura la primera EMA:
   - Periodo: **10**
   - Método MA: **Exponencial**
   - Color: **Azul** (o el que prefieras)
3. Haz clic en **OK**
4. Repite para la segunda EMA:
   - Periodo: **25**
   - Método MA: **Exponencial**
   - Color: **Rojo** (o el que prefieras)

Ahora podrás ver visualmente los cruces de las EMAs.

---

## Solución de Problemas

### ❌ Problema: "El EA no aparece en el Navegador"

**Solución**:
1. Verifica que copiaste el archivo en la carpeta correcta: `MQL5/Experts/`
2. Cierra y vuelve a abrir MetaTrader 5
3. En el Navegador, haz clic derecho → **Actualizar**

---

### ❌ Problema: "Error de compilación"

**Solución**:
1. Abre el archivo en MetaEditor (F4)
2. Ve a la pestaña **Errores** en la parte inferior
3. Lee el mensaje de error
4. Verifica que copiaste todo el código correctamente
5. Asegúrate de que MetaTrader 5 esté actualizado

---

### ❌ Problema: "Cara triste 😞 en el gráfico"

**Solución**:
1. Haz clic derecho en el EA en el gráfico
2. Selecciona **Expert Advisors → Propiedades**
3. En la pestaña **Común**, verifica:
   - ✅ **"Permitir trading algorítmico/automático"** esté marcado
4. Verifica que el botón **AlgoTrading** esté verde ✅ en la barra superior

---

### ❌ Problema: "El EA no abre operaciones"

**Solución**:
1. Verifica que **AlgoTrading** esté activado (botón verde)
2. Abre la pestaña **Expertos** y busca mensajes de error
3. Asegúrate de que:
   - Hay suficiente margen en tu cuenta
   - El símbolo permite trading automático
   - Los parámetros son válidos (Fast_MA_Period < Slow_MA_Period)
4. Espera un cruce de las EMAs (puede tardar horas o días)

---

### ❌ Problema: "Trading algorítmico prohibido"

**Solución**:
1. Ve a **Herramientas → Opciones**
2. Pestaña **Expert Advisors**
3. ✅ Marca **"Permitir trading algorítmico/automático"**
4. Haz clic en **OK**
5. Reactiva el botón **AlgoTrading** en la barra superior

---

## 📞 ¿Necesitas Más Ayuda?

Si sigues teniendo problemas:

1. Consulta el archivo **FAQ.md** para preguntas frecuentes
2. Revisa la **DOCUMENTACION_TECNICA.md** para detalles del código
3. Verifica los logs en la pestaña **Expertos** de MT5
4. Asegúrate de que seguiste todos los pasos correctamente

---

## 🎉 ¡Instalación Completa!

Si llegaste hasta aquí y todo funcionó correctamente, ¡felicitaciones! 🎊

**Próximos pasos**:
1. Lee el **MANUAL_USUARIO.md** para aprender a usar el EA
2. Optimiza los parámetros según tu estrategia
3. Realiza pruebas en cuenta DEMO antes de usar en cuenta REAL

---

## ⚠️ Recordatorio Importante

> **NUNCA** uses el EA en cuenta real sin haberlo probado exhaustivamente en cuenta DEMO primero.

> El trading conlleva **riesgos significativos**. Solo arriesga dinero que puedas permitirte perder.

---

**¡Buena suerte con tu trading!** 📈🚀
