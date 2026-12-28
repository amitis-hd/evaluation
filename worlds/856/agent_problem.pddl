(define (problem pole-856)
  (:domain everyday-agent)
  (:objects cutlery gloves cling-film masking-tape shoes usb-cable broomstick-a broomstick-b fishing-pole - physobj
            room - location
            pole-packed - goal)
  (:init
    (on-ground) (free left-hand) (free right-hand) (actor-at room)
    (placed-at cutlery room) (placed-at gloves room) (placed-at cling-film room) (placed-at masking-tape room) (placed-at shoes room) (placed-at usb-cable room) (placed-at broomstick-a room) (placed-at broomstick-b room) (placed-at fishing-pole room)
    (has-property broomstick-a short)    ; @stated "the broomsticks are too short to adequately support the fishing pole"
    (has-property broomstick-b short)    ; @stated "the broomsticks are too short to adequately support the fishing pole"
    (in-state fishing-pole broken)       ; @stated "Your fishing pole has broken"
  )
  (:goal (achieved pole-packed)))
