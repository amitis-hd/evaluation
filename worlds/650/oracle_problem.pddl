(define (problem spider-650)
  (:domain everyday-oracle)
  (:objects plastic-container broomstick tape pizza-box jar mop straw-hat step-ladder spider - physobj
            room - location
            spider-caught - goal)
  (:init
    (on-ground) (free left-hand) (free right-hand) (actor-at room)
    (placed-at plastic-container room) (placed-at broomstick room) (placed-at tape room) (placed-at pizza-box room) (placed-at jar room) (placed-at mop room) (placed-at straw-hat room) (placed-at step-ladder room) (placed-at spider room)
    (high spider)                       ; "hanging high from the ceiling"
    (has-property plastic-container graspable) (has-property broomstick graspable) (has-property tape graspable) (has-property pizza-box graspable) (has-property jar graspable) (has-property mop graspable) (has-property straw-hat graspable) (has-property step-ladder graspable)
    (has-property plastic-container container) (has-property jar container) (has-property jar fragile) (has-property broomstick long)
    (has-property broomstick rigid) (has-property mop long) (has-property step-ladder supports-weight) (has-property step-ladder stable)
    (has-property pizza-box container) (has-property straw-hat soft)
    (has-property tape sticky)          ; @stated "a roll of sticky tape"
    (has-property step-ladder small)    ; @stated "a small step ladder"
    (catches plastic-container spider spider-caught)   ; @hidden
    (catches jar spider spider-caught)         ; @hidden
    (reaches-up broomstick)             ; @hidden
    (crushes broomstick spider)         ; @hidden
    (crushes mop spider)                ; @hidden
  )
  (:goal (and (achieved spider-caught) (not (in-state spider broken)))))
