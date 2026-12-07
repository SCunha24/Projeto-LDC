String names[] = {
  //originais
  "planta",                    // 0
  "arbusto",                   // 1
  "floco de Koch",             // 2
  "árvore",                    // 3
  "ramo",                      // 4
  "erva",                      // 5
  "coral",                     // 6
  "dragão",                    // 7
  "quadrado de Koch",          // 8
  "cruz",                      // 9
  //recombinações
  "arbusto + Koch (v1)",       // 10
  "arbusto + Koch (v2)",       // 11
  "arbusto + Koch (v3)",       // 12
  "arbusto + Koch (v4)",       // 13
  "planta + arbusto",          // 14
  "ramo + Koch",               // 15
  "Koch + ramo",               // 16
  "erva + quadrado de Koch",   // 17
  "coral + cruz",              // 18
  "árvore + dragão",           // 19
  "ramo + Koch + ramo"         // 20
};

String axiom[] = {
  "X", "F", "F--F--F", "X", "F", "F", "F", "FX", "F-F-F-F", "F-F-F-F",
  "F", "F", "F", "F", "X", "F", "F--F--F", "F", "F", "X", "F"
};

String rules[][][] = {
  //originais
  {{"X", "F+[[X]-X]-F[-FX]+X"}, {"F", "FF"}},              
  {{"F", "FF-[-F+F+F]+[+F-F-F]"}},                        
  {{"F", "F+F--F+F"}},                                     
  {{"X", "F-[[X]+X]+F[+FX]-X"}, {"F", "FF"}},               
  {{"F", "F[+F]F[-F]F"}},                                  
  {{"F", "F[+F]F[-F][F]"}},                               
  {{"F", "F[+F[+F]][-F[-F]]F"}},                          
  {{"X", "X+YF+"}, {"Y", "-FX-Y"}},                      
  {{"F", "FF-F-F-F-F-F+F"}},                              
  {{"F", "F-F+F+F-F"}},                                      

  //recombinações
  {{"F", "FF-[-F+F+F]+[+F-F-F]" + "F+F--F+F"}},           
  {{"F", "FF-[-F+F+F]+[+F-F-F]" + "+F--F+F"}},            
  {{"F", "FF-[-F+F+F]+[+F-F-F]" + "F+F--F+F"}},          
  {{"F", "FF-[-F+F+F]+" + "F+F--F+F"}},                 
  {{"X", "F+[[X]-X]-F" + "[-F+F+F]+[+F-F-F]"}, {"F", "FF"}}, 
  {{"F", "F[+F]F[-F]" + "F+F--F+F"}},                    
  {{"F", "F+F--F+F" + "[+F]F[-F]F"}},                   
  {{"F", "F[+F]F" + "-F-F-F-F+F"}},                        
  {{"F", "F[+F[+F]]" + "-F+F+F-F"}},                      
  {{"X", "F-[[X]+X]+F" + "X+YF+"}, {"Y", "-FX-Y"}, {"F", "FF"}},
  {{"F", "F[+F]" + "F+F--F+F" + "[-F]F"}}                  
};


String origins[][] = {
  //originais
  {"AAAAAAAAAAAAAAAAAA", "AA"},                         
  {"AAAAAAAAAAAAAAAAAAAA"},                                  
  {"AAAAAAAA"},                                                
  {"AAAAAAAAAAAAAAAAAA", "AA"},                              
  {"AAAAAAAAAAA"},                                           
  {"AAAAAAAAAAAAA"},                                       
  {"AAAAAAAAAAAAAAAAAA"},                                   
  {"AAAAA", "AAAAA"},                                     
  {"AAAAAAAAAAAAAA"},                                     
  {"AAAAAAAAA"},                                             

  //recombinações
  {"AAAAAAAAAAAAAAAAAAAA" + "BBBBBBBB"},                     
  {"AAAAAAAAAAAAAAAAAAAA" + "BBBBBBB"},                   
  {"AAAAAAAAAAAAAAAAAAAA" + "BBBBBBBB"},                    
  {"AAAAAAAAAAAA" + "BBBBBBBB"},                              
  {"AAAAAAAAAAA" + "BBBBBBBBBBBBBBBBB", "AA"},               
  {"AAAAAAAAAA" + "BBBBBBBB"},                           
  {"AAAAAAAA" + "BBBBBBBBBB"},                               
  {"AAAAAA" + "BBBBBBBBBB"},                                  
  {"AAAAAAAAA" + "BBBBBBBB"},                                 
  {"AAAAAAAAAAA" + "BBBBB", "BBBBB", "AA"},                   
  {"AAAAA" + "BBBBBBBB" + "AAAAA"}                          
};

float angles[] = {
  25, 22.5, 60, 22.5, 25.7, 20, 30, 90, 90, 90,
  60, 60, 22.5, 60, 25, 25.7, 60, 20, 30, 22.5, 25.7
};

int iterations[] = {
  5, 3, 3, 5, 4, 5, 4, 10, 3, 4,
  3, 3, 3, 3, 4, 4, 3, 4, 4, 6, 4
};

float directions[] = {
  -90, -90, 0, -90, -90, -90, -90, 0, 0, 0,
  -90, -90, -90, -90, -90, -90, 0, -90, -90, -90, -90
};

//paletas
color[][] palettes = {
  {#F2EFE6, #1D1D1B, #D7261E},   
  {#FFFFFF, #1F4FA3, #E0501F},  
  {#10131F, #E8ECF5, #FFB27F},   
  {#DDEBDD, #1E5B3A, #C8401C}, 
  {#F2C230, #1D1D1B, #1F4FA3},   
  {#F4B8AE, #4A1626, #1D1D1B},   
  {#DCD3F0, #3B2A7A, #D7261E},  
  {#1D1D1B, #F2EFE6, #F2C230},   
  {#0F3B40, #9FE3C9, #F2EFE6},   
  {#C8231B, #F7E9D7, #1D1D1B},  
  {#2A1B4A, #FF8A3D, #F4B8AE}, 
  {#CFE3F2, #0E2A4D, #E0501F} 
};
