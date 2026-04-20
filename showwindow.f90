program showwindow
  use, intrinsic :: iso_c_binding
  use sdl3
  implicit none

  type(c_ptr)    :: win, ren
  type(SDL_Event) :: ev
  logical(c_bool) :: ignore
  logical         :: running
  character(len=22, kind=c_char) :: title

  title = 'Hello from Fortran!' // c_null_char

  if (.not. SDL_Init(SDL_INIT_VIDEO)) stop 'SDL_Init failed'

  win = SDL_CreateWindow(title, 800_c_int, 600_c_int, SDL_WINDOW_RESIZABLE)
  if (.not. c_associated(win)) stop 'CreateWindow failed'

  ren = SDL_CreateRenderer(win, c_null_ptr)
  if (.not. c_associated(ren)) stop 'CreateRenderer failed'

  running = .true.
  do while (running)
    do while (SDL_PollEvent(ev))
      if (ev%event_type == SDL_EVENT_QUIT .or. &
          ev%event_type == SDL_EVENT_KEY_DOWN) then
        running = .false.
      end if
    end do

    ! cornflower blue
    ignore = SDL_SetRenderDrawColor(ren, 100_c_int8_t, int(-107,c_int8_t), &
                                    int(-19,c_int8_t), int(-1,c_int8_t))
    ignore = SDL_RenderClear(ren)
    ignore = SDL_RenderPresent(ren)
    call SDL_Delay(16_c_int32_t)
  end do

  call SDL_DestroyRenderer(ren)
  call SDL_DestroyWindow(win)
  call SDL_Quit()

end program showwindow
