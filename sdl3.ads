with System;
with Interfaces.C; use Interfaces.C;

package SDL3 is

   SDL_INIT_VIDEO     : constant unsigned := 16#20#;
   SDL_WINDOW_RESIZABLE : constant unsigned := 16#20#;
   SDL_EVENT_QUIT     : constant unsigned := 16#100#;
   SDL_EVENT_KEY_DOWN : constant unsigned := 16#300#;

   type Window   is new System.Address;
   type Renderer is new System.Address;

   Null_Window   : constant Window   := Window (System.Null_Address);
   Null_Renderer : constant Renderer := Renderer (System.Null_Address);

   type Event is record
      Event_Type : unsigned;
      Padding    : String (1 .. 124);
   end record;
   pragma Convention (C, Event);

   function Init (Flags : unsigned) return C_bool;
   pragma Import (C, Init, "SDL_Init");

   function Create_Window (Title : char_array;
                           W, H  : int;
                           Flags : unsigned) return Window;
   pragma Import (C, Create_Window, "SDL_CreateWindow");

   function Create_Renderer (Win  : Window;
                             Name : System.Address) return Renderer;
   pragma Import (C, Create_Renderer, "SDL_CreateRenderer");

   function Set_Render_Draw_Color (Ren        : Renderer;
                                   R, G, B, A : unsigned_char) return C_bool;
   pragma Import (C, Set_Render_Draw_Color, "SDL_SetRenderDrawColor");

   function Render_Clear (Ren : Renderer) return C_bool;
   pragma Import (C, Render_Clear, "SDL_RenderClear");

   function Render_Present (Ren : Renderer) return C_bool;
   pragma Import (C, Render_Present, "SDL_RenderPresent");

   function Poll_Event (E : access Event) return C_bool;
   pragma Import (C, Poll_Event, "SDL_PollEvent");

   procedure Destroy_Renderer (Ren : Renderer);
   pragma Import (C, Destroy_Renderer, "SDL_DestroyRenderer");

   procedure Destroy_Window (Win : Window);
   pragma Import (C, Destroy_Window, "SDL_DestroyWindow");

   procedure Quit;
   pragma Import (C, Quit, "SDL_Quit");

   procedure Wait (Ms : unsigned);
   pragma Import (C, Wait, "SDL_Delay");

end SDL3;
