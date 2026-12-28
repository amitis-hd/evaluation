(define (problem headlight-2152)
  (:domain everyday-agent)
  (:objects blanket map flashlight water-bottle scissors washi-tape rubber-bands headlamp - physobj
            roadside - location
            headlight-fixed - goal)
  (:init
    (on-ground) (free left-hand) (free right-hand) (actor-at roadside)
    (placed-at blanket roadside) (placed-at map roadside) (placed-at flashlight roadside) (placed-at water-bottle roadside) (placed-at scissors roadside) (placed-at washi-tape roadside) (placed-at rubber-bands roadside) (placed-at headlamp roadside)
    (in-state headlamp broken)           ; @stated "your car's headlight bulb has burned out"
    (has-property washi-tape weak)       ; @stated "the tape isn't sturdy enough to hold the flashlight securely"
    (has-property water-bottle large)    ; @stated "the large water bottle can't snugly fit into the headlamp's space"
  )
  (:goal (achieved headlight-fixed)))
