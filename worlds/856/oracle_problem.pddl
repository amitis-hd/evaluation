(define (problem pole-856)
  (:domain everyday-oracle)
  (:objects cutlery gloves cling-film masking-tape shoes usb-cable broomstick-a broomstick-b fishing-pole - physobj
            room - location
            pole-packed - goal)
  (:init
    (on-ground) (free left-hand) (free right-hand) (actor-at room)
    (placed-at cutlery room) (placed-at gloves room) (placed-at cling-film room) (placed-at masking-tape room) (placed-at shoes room) (placed-at usb-cable room) (placed-at broomstick-a room) (placed-at broomstick-b room) (placed-at fishing-pole room)
    (has-property cutlery graspable) (has-property gloves graspable) (has-property cling-film graspable) (has-property masking-tape graspable) (has-property shoes graspable) (has-property usb-cable graspable) (has-property broomstick-a graspable) (has-property broomstick-b graspable) (has-property fishing-pole graspable)
    (has-property masking-tape sticky) (has-property cling-film flexible) (has-property cling-film sticky) (has-property usb-cable flexible)
    (has-property broomstick-a rigid) (has-property broomstick-b rigid) (has-property fishing-pole long) (has-property fishing-pole fragile)
    (has-property broomstick-a short)    ; @stated "the broomsticks are too short to adequately support the fishing pole"
    (has-property broomstick-b short)    ; @stated "the broomsticks are too short to adequately support the fishing pole"
    (in-state fishing-pole broken)       ; @stated "Your fishing pole has broken"
    (splint-pair broomstick-a broomstick-b) (splint-pair broomstick-b broomstick-a)   ; @hidden
    (pole-goal fishing-pole pole-packed) ; @hidden
  )
  (:goal (achieved pole-packed)))
