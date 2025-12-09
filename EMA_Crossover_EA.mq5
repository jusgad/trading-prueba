//+------------------------------------------------------------------+
//|                                            EMA_Crossover_EA.mq5 |
//|                                       Expert MQL5 Programmer    |
//|                                                                  |
//+------------------------------------------------------------------+
#property copyright "Expert MQL5 Programmer"
#property link      ""
#property version   "1.00"
#property strict
#property description "Estrategia de Cruce de Medias Móviles Exponenciales (EMA)"
#property description "Abre posiciones cuando la EMA rápida cruza la EMA lenta"
#property description "Cierra automáticamente en cruces inversos"

// Incluir la librería de trading
#include <Trade\Trade.mqh>

//+------------------------------------------------------------------+
//| PARÁMETROS DE ENTRADA                                            |
//+------------------------------------------------------------------+
input group "=== Configuración de Medias Móviles ==="
input int      Fast_MA_Period = 10;        // Periodo de la EMA Rápida
input int      Slow_MA_Period = 25;        // Periodo de la EMA Lenta

input group "=== Gestión de Dinero ==="
input double   Lots = 0.01;                // Tamaño del lote

input group "=== Gestión de Riesgo ==="
input int      StopLoss_Pips = 100;        // Stop Loss en pips
input int      TakeProfit_Pips = 200;      // Take Profit en pips

input group "=== Opciones Adicionales ==="
input bool     CloseOnOpposite = true;     // Cerrar posición en señal opuesta
input string   EA_Comment = "EMA Cross";   // Comentario de las operaciones

//+------------------------------------------------------------------+
//| VARIABLES GLOBALES                                                |
//+------------------------------------------------------------------+
CTrade trade;                              // Objeto para gestionar las operaciones
int fast_ma_handle;                        // Handle de la EMA rápida
int slow_ma_handle;                        // Handle de la EMA lenta
double fast_ma[];                          // Array para valores de EMA rápida
double slow_ma[];                          // Array para valores de EMA lenta

//+------------------------------------------------------------------+
//| Función de inicialización del Expert Advisor                     |
//+------------------------------------------------------------------+
int OnInit()
{
   //--- Validar parámetros de entrada
   if(Fast_MA_Period <= 0 || Slow_MA_Period <= 0)
   {
      Print("ERROR: Los periodos de las EMAs deben ser mayores a 0");
      return(INIT_PARAMETERS_INCORRECT);
   }

   if(Fast_MA_Period >= Slow_MA_Period)
   {
      Print("ERROR: El periodo de la EMA rápida debe ser menor que la EMA lenta");
      return(INIT_PARAMETERS_INCORRECT);
   }

   if(Lots <= 0)
   {
      Print("ERROR: El tamaño del lote debe ser mayor a 0");
      return(INIT_PARAMETERS_INCORRECT);
   }

   //--- Crear indicadores de EMA
   fast_ma_handle = iMA(_Symbol, PERIOD_CURRENT, Fast_MA_Period, 0, MODE_EMA, PRICE_CLOSE);
   slow_ma_handle = iMA(_Symbol, PERIOD_CURRENT, Slow_MA_Period, 0, MODE_EMA, PRICE_CLOSE);

   //--- Verificar si los indicadores se crearon correctamente
   if(fast_ma_handle == INVALID_HANDLE || slow_ma_handle == INVALID_HANDLE)
   {
      Print("ERROR: No se pudieron crear los indicadores");
      return(INIT_FAILED);
   }

   //--- Configurar arrays como series (índice 0 = más reciente)
   ArraySetAsSeries(fast_ma, true);
   ArraySetAsSeries(slow_ma, true);

   //--- Configurar el magic number (opcional, para identificar órdenes del EA)
   trade.SetExpertMagicNumber(123456);

   //--- Mensaje de confirmación
   Print("╔════════════════════════════════════════════════════════╗");
   Print("║    EA EMA CROSSOVER INICIALIZADO CORRECTAMENTE        ║");
   Print("╚════════════════════════════════════════════════════════╝");
   Print("Símbolo: ", _Symbol);
   Print("Timeframe: ", EnumToString(PERIOD_CURRENT));
   Print("EMA Rápida: ", Fast_MA_Period, " periodos");
   Print("EMA Lenta: ", Slow_MA_Period, " periodos");
   Print("Tamaño de lote: ", Lots);
   Print("Stop Loss: ", StopLoss_Pips, " pips");
   Print("Take Profit: ", TakeProfit_Pips, " pips");
   Print("Cierre automático: ", CloseOnOpposite ? "Activado" : "Desactivado");
   Print("════════════════════════════════════════════════════════");

   return(INIT_SUCCEEDED);
}

//+------------------------------------------------------------------+
//| Función de desinicialización del Expert Advisor                  |
//+------------------------------------------------------------------+
void OnDeinit(const int reason)
{
   //--- Liberar los handles de los indicadores
   if(fast_ma_handle != INVALID_HANDLE)
      IndicatorRelease(fast_ma_handle);
   if(slow_ma_handle != INVALID_HANDLE)
      IndicatorRelease(slow_ma_handle);

   //--- Mensaje de finalización
   Print("════════════════════════════════════════════════════════");
   Print("EA EMA Crossover detenido");
   Print("Razón: ", GetDeinitReasonText(reason));
   Print("════════════════════════════════════════════════════════");
}

//+------------------------------------------------------------------+
//| Función principal que se ejecuta en cada tick                    |
//+------------------------------------------------------------------+
void OnTick()
{
   //--- Verificar que es una nueva barra (optimización)
   static datetime last_bar_time = 0;
   datetime current_bar_time = iTime(_Symbol, PERIOD_CURRENT, 0);

   if(current_bar_time == last_bar_time)
      return; // No es una nueva barra, salir

   last_bar_time = current_bar_time;

   //--- Copiar los valores de las EMAs (índices 0, 1, 2)
   if(CopyBuffer(fast_ma_handle, 0, 0, 3, fast_ma) < 0)
   {
      Print("ERROR: No se pudieron copiar datos de la EMA rápida. Código: ", GetLastError());
      return;
   }

   if(CopyBuffer(slow_ma_handle, 0, 0, 3, slow_ma) < 0)
   {
      Print("ERROR: No se pudieron copiar datos de la EMA lenta. Código: ", GetLastError());
      return;
   }

   //--- Verificar si hay posiciones abiertas en el símbolo actual
   bool hasPosition = PositionSelect(_Symbol);

   //--- Detectar señales de cruce
   bool bullish_cross = DetectBullishCross();  // Señal de COMPRA
   bool bearish_cross = DetectBearishCross();  // Señal de VENTA

   //--- Si hay una posición abierta
   if(hasPosition)
   {
      if(CloseOnOpposite)
      {
         long positionType = PositionGetInteger(POSITION_TYPE);

         // Cerrar posición BUY si hay cruce bajista
         if(positionType == POSITION_TYPE_BUY && bearish_cross)
         {
            ClosePosition("Cruce bajista detectado");
         }

         // Cerrar posición SELL si hay cruce alcista
         if(positionType == POSITION_TYPE_SELL && bullish_cross)
         {
            ClosePosition("Cruce alcista detectado");
         }
      }
   }
   //--- Si no hay posiciones abiertas, buscar señales de entrada
   else
   {
      // Señal de COMPRA
      if(bullish_cross)
      {
         OpenBuy();
      }

      // Señal de VENTA
      if(bearish_cross)
      {
         OpenSell();
      }
   }
}

//+------------------------------------------------------------------+
//| Detectar cruce alcista (señal de COMPRA)                         |
//+------------------------------------------------------------------+
bool DetectBullishCross()
{
   // EMA rápida cruza POR ENCIMA de la EMA lenta
   // Condición: En la barra anterior estaba por debajo o igual, y ahora está por encima
   return (fast_ma[1] <= slow_ma[1]) && (fast_ma[0] > slow_ma[0]);
}

//+------------------------------------------------------------------+
//| Detectar cruce bajista (señal de VENTA)                          |
//+------------------------------------------------------------------+
bool DetectBearishCross()
{
   // EMA rápida cruza POR DEBAJO de la EMA lenta
   // Condición: En la barra anterior estaba por encima o igual, y ahora está por debajo
   return (fast_ma[1] >= slow_ma[1]) && (fast_ma[0] < slow_ma[0]);
}

//+------------------------------------------------------------------+
//| Función auxiliar para convertir pips a precio                    |
//+------------------------------------------------------------------+
double PipsToPrice(int pips)
{
   double point = SymbolInfoDouble(_Symbol, SYMBOL_POINT);
   int digits = (int)SymbolInfoInteger(_Symbol, SYMBOL_DIGITS);

   // Para símbolos de 3 o 5 dígitos (mayoría de pares Forex)
   if(digits == 3 || digits == 5)
      return pips * point * 10;
   // Para otros símbolos (2 o 4 dígitos)
   else
      return pips * point;
}

//+------------------------------------------------------------------+
//| Función para abrir una posición de COMPRA                        |
//+------------------------------------------------------------------+
void OpenBuy()
{
   double ask = SymbolInfoDouble(_Symbol, SYMBOL_ASK);
   int digits = (int)SymbolInfoInteger(_Symbol, SYMBOL_DIGITS);

   // Calcular Stop Loss y Take Profit
   double sl = 0;
   double tp = 0;

   if(StopLoss_Pips > 0)
      sl = NormalizeDouble(ask - PipsToPrice(StopLoss_Pips), digits);

   if(TakeProfit_Pips > 0)
      tp = NormalizeDouble(ask + PipsToPrice(TakeProfit_Pips), digits);

   // Abrir posición de COMPRA
   if(trade.Buy(Lots, _Symbol, ask, sl, tp, EA_Comment))
   {
      Print("╔════════════════════════════════════════════════════════╗");
      Print("║           POSICIÓN BUY ABIERTA EXITOSAMENTE           ║");
      Print("╚════════════════════════════════════════════════════════╝");
      Print("Ticket: ", trade.ResultOrder());
      Print("Precio de entrada: ", ask);
      Print("Stop Loss: ", sl, " (", StopLoss_Pips, " pips)");
      Print("Take Profit: ", tp, " (", TakeProfit_Pips, " pips)");
      Print("Lote: ", Lots);
      Print("EMA Rápida[0]: ", NormalizeDouble(fast_ma[0], digits));
      Print("EMA Lenta[0]: ", NormalizeDouble(slow_ma[0], digits));
      Print("════════════════════════════════════════════════════════");
   }
   else
   {
      Print("ERROR al abrir posición BUY. Código: ", GetLastError());
      Print("Razón: ", trade.ResultRetcodeDescription());
   }
}

//+------------------------------------------------------------------+
//| Función para abrir una posición de VENTA                         |
//+------------------------------------------------------------------+
void OpenSell()
{
   double bid = SymbolInfoDouble(_Symbol, SYMBOL_BID);
   int digits = (int)SymbolInfoInteger(_Symbol, SYMBOL_DIGITS);

   // Calcular Stop Loss y Take Profit
   double sl = 0;
   double tp = 0;

   if(StopLoss_Pips > 0)
      sl = NormalizeDouble(bid + PipsToPrice(StopLoss_Pips), digits);

   if(TakeProfit_Pips > 0)
      tp = NormalizeDouble(bid - PipsToPrice(TakeProfit_Pips), digits);

   // Abrir posición de VENTA
   if(trade.Sell(Lots, _Symbol, bid, sl, tp, EA_Comment))
   {
      Print("╔════════════════════════════════════════════════════════╗");
      Print("║          POSICIÓN SELL ABIERTA EXITOSAMENTE           ║");
      Print("╚════════════════════════════════════════════════════════╝");
      Print("Ticket: ", trade.ResultOrder());
      Print("Precio de entrada: ", bid);
      Print("Stop Loss: ", sl, " (", StopLoss_Pips, " pips)");
      Print("Take Profit: ", tp, " (", TakeProfit_Pips, " pips)");
      Print("Lote: ", Lots);
      Print("EMA Rápida[0]: ", NormalizeDouble(fast_ma[0], digits));
      Print("EMA Lenta[0]: ", NormalizeDouble(slow_ma[0], digits));
      Print("════════════════════════════════════════════════════════");
   }
   else
   {
      Print("ERROR al abrir posición SELL. Código: ", GetLastError());
      Print("Razón: ", trade.ResultRetcodeDescription());
   }
}

//+------------------------------------------------------------------+
//| Función para cerrar la posición actual                           |
//+------------------------------------------------------------------+
void ClosePosition(string reason)
{
   if(trade.PositionClose(_Symbol))
   {
      Print("════════════════════════════════════════════════════════");
      Print("POSICIÓN CERRADA");
      Print("Razón: ", reason);
      Print("════════════════════════════════════════════════════════");
   }
   else
   {
      Print("ERROR al cerrar posición. Código: ", GetLastError());
   }
}

//+------------------------------------------------------------------+
//| Obtener texto descriptivo del motivo de desinicialización        |
//+------------------------------------------------------------------+
string GetDeinitReasonText(int reason)
{
   switch(reason)
   {
      case REASON_PROGRAM:     return "El programa fue terminado por el usuario";
      case REASON_REMOVE:      return "El programa fue eliminado del gráfico";
      case REASON_RECOMPILE:   return "El programa fue recompilado";
      case REASON_CHARTCHANGE: return "Cambio de símbolo o periodo";
      case REASON_CHARTCLOSE:  return "El gráfico fue cerrado";
      case REASON_PARAMETERS:  return "Los parámetros de entrada fueron modificados";
      case REASON_ACCOUNT:     return "La cuenta fue cambiada";
      case REASON_TEMPLATE:    return "Se aplicó una nueva plantilla";
      case REASON_INITFAILED:  return "La inicialización falló";
      case REASON_CLOSE:       return "El terminal fue cerrado";
      default:                 return "Razón desconocida";
   }
}
//+------------------------------------------------------------------+
