module sdl3
  use, intrinsic :: iso_c_binding
  implicit none

  integer(c_int32_t), parameter :: SDL_INIT_VIDEO       = int(Z'20', c_int32_t)
  integer(c_int32_t), parameter :: SDL_WINDOW_RESIZABLE = int(Z'20', c_int32_t)
  integer(c_int32_t), parameter :: SDL_EVENT_QUIT       = int(Z'100', c_int32_t)
  integer(c_int32_t), parameter :: SDL_EVENT_KEY_DOWN   = int(Z'300', c_int32_t)

  type, bind(c) :: SDL_Event
    integer(c_int32_t) :: event_type
    character(c_char)  :: padding(124)
  end type

  interface

    function SDL_Init(flags) bind(c, name='SDL_Init')
      import :: c_int32_t, c_bool
      integer(c_int32_t), value :: flags
      logical(c_bool) :: SDL_Init
    end function

    function SDL_CreateWindow(title, w, h, flags) bind(c, name='SDL_CreateWindow')
      import :: c_char, c_int, c_int32_t, c_ptr
      character(c_char), intent(in) :: title(*)
      integer(c_int), value :: w, h
      integer(c_int32_t), value :: flags
      type(c_ptr) :: SDL_CreateWindow
    end function

    function SDL_CreateRenderer(win, name) bind(c, name='SDL_CreateRenderer')
      import :: c_ptr
      type(c_ptr), value :: win
      type(c_ptr), value :: name
      type(c_ptr) :: SDL_CreateRenderer
    end function

    function SDL_SetRenderDrawColor(ren, r, g, b, a) bind(c, name='SDL_SetRenderDrawColor')
      import :: c_ptr, c_int8_t, c_bool
      type(c_ptr), value :: ren
      integer(c_int8_t), value :: r, g, b, a
      logical(c_bool) :: SDL_SetRenderDrawColor
    end function

    function SDL_RenderClear(ren) bind(c, name='SDL_RenderClear')
      import :: c_ptr, c_bool
      type(c_ptr), value :: ren
      logical(c_bool) :: SDL_RenderClear
    end function

    function SDL_RenderPresent(ren) bind(c, name='SDL_RenderPresent')
      import :: c_ptr, c_bool
      type(c_ptr), value :: ren
      logical(c_bool) :: SDL_RenderPresent
    end function

    function SDL_PollEvent(event) bind(c, name='SDL_PollEvent')
      import :: SDL_Event, c_bool
      type(SDL_Event) :: event
      logical(c_bool) :: SDL_PollEvent
    end function

    subroutine SDL_DestroyRenderer(ren) bind(c, name='SDL_DestroyRenderer')
      import :: c_ptr
      type(c_ptr), value :: ren
    end subroutine

    subroutine SDL_DestroyWindow(win) bind(c, name='SDL_DestroyWindow')
      import :: c_ptr
      type(c_ptr), value :: win
    end subroutine

    subroutine SDL_Quit() bind(c, name='SDL_Quit')
    end subroutine

    subroutine SDL_Delay(ms) bind(c, name='SDL_Delay')
      import :: c_int32_t
      integer(c_int32_t), value :: ms
    end subroutine

  end interface

end module sdl3
