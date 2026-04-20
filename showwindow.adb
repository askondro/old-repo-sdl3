with SDL3; use SDL3;
with System;
with Interfaces.C; use Interfaces.C;

procedure ShowWindow is
   Win     : SDL3.Window;
   Ren     : SDL3.Renderer;
   Ev      : aliased SDL3.Event;
   Running : Boolean := True;
   Ignore  : C_bool;
   Title   : aliased char_array := To_C ("Hello from Ada!");
begin
   if SDL3.Init (SDL3.SDL_INIT_VIDEO) = C_bool'First then
      return;
   end if;

   Win := SDL3.Create_Window (Title, 800, 600, SDL3.SDL_WINDOW_RESIZABLE);
   if Win = SDL3.Null_Window then
      return;
   end if;

   Ren := SDL3.Create_Renderer (Win, System.Null_Address);
   if Ren = SDL3.Null_Renderer then
      return;
   end if;

   while Running loop
      while SDL3.Poll_Event (Ev'Access) /= C_bool'First loop
         if Ev.Event_Type = SDL3.SDL_EVENT_QUIT or
            Ev.Event_Type = SDL3.SDL_EVENT_KEY_DOWN then
            Running := False;
         end if;
      end loop;

      Ignore := SDL3.Set_Render_Draw_Color (Ren, 100, 149, 237, 255);
      Ignore := SDL3.Render_Clear (Ren);
      Ignore := SDL3.Render_Present (Ren);
      SDL3.Wait (16);
   end loop;

   SDL3.Destroy_Renderer (Ren);
   SDL3.Destroy_Window (Win);
   SDL3.Quit;
end ShowWindow;
