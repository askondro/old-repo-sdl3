MODULE SDLDemo;

FROM SDL2 IMPORT SDL_Init, SDL_CreateWindow, SDL_Delay, SDL_Quit,
                 SDL_INIT_VIDEO;

VAR window: ADDRESS;

BEGIN
  SDL_Init(SDL_INIT_VIDEO);
  
  window := SDL_CreateWindow("Modula-2 SDL", 100, 100, 640, 480, 0);
  
  SDL_Delay(3000);  (* Show for 3 seconds *)
  
  SDL_Quit();
END SDLDemo.
