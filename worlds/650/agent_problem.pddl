(define (problem spider-650)
  (:domain everyday-agent)
  (:objects plastic-container broomstick tape pizza-box jar mop straw-hat step-ladder spider - physobj
            room - location
            spider-caught - goal)
  (:init
    (on-ground) (free left-hand) (free right-hand) (actor-at room)
    (placed-at plastic-container room) (placed-at broomstick room) (placed-at tape room) (placed-at pizza-box room) (placed-at jar room) (placed-at mop room) (placed-at straw-hat room) (placed-at step-ladder room) (placed-at spider room)
    (high spider)                       ; "hanging high from the ceiling"
    (has-property tape sticky)          ; @stated "a roll of sticky tape"
    (has-property step-ladder small)    ; @stated "a small step ladder"
  )
  (:goal (and (achieved spider-caught) (not (in-state spider broken)))))
