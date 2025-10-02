//+---------------------------------------------------------------+
//|                          Doji.mq4                             |
//|                      Copyright MetaQuotes Software Corp.      |
//|                     (link unavailable)                        |
//+---------------------------------------------------------------+
#property copyright "MetaQuotes Software Corp."
#property link   "(link unavailable)" 
#property version "1.00"
#property indicator_chart_window
#property indicator_buffers 1
#property indicator_color1 Blue

double DojiSize;

int init()
  {
   DojiSize = 10;
   SetIndexBuffer(0, NULL, INDICATOR_DATA);
   SetIndexStyle(0, DRAW_ARROW);
   SetIndexArrow(0, SYMBOL_ARROWUP);
   SetIndexBuffer(0, NULL, INDICATOR_DATA);
   return(INIT_SUCCEEDED);
  }

int deinit()
  {
   return(0);
  }

int start()
  {
   int    i;
   double open, close, high, low;

   for(i = 0; i < Bars; i++)
     {
      open  = iOpen(Symbol(), PERIOD_CURRENT, i);
      close = iClose(Symbol(), PERIOD_CURRENT, i);
      high  = iHigh(Symbol(), PERIOD_CURRENT, i);
      low   = iLow(Symbol(), PERIOD_CURRENT, i);

      if(MathAbs(close - open) <= DojiSize && close != open)
        {
         PlotIndexArrow(0, i, low, SYMBOL_ARROWUP, Blue);
        }
     }

   return(0);
  }
