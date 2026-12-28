(define (problem headlight-2152)
  (:domain everyday-oracle)
  (:objects blanket map flashlight water-bottle scissors washi-tape rubber-bands headlamp - physobj
            roadside - location
            headlight-fixed - goal)
  (:init
    (on-ground) (free left-hand) (free right-hand) (actor-at roadside)
    (placed-at blanket roadside) (placed-at map roadside) (placed-at flashlight roadside) (placed-at water-bottle roadside) (placed-at scissors roadside) (placed-at washi-tape roadside) (placed-at rubber-bands roadside) (placed-at headlamp roadside)
    (has-property blanket graspable) (has-property map graspable) (has-property flashlight graspable) (has-property water-bottle graspable) (has-property scissors graspable) (has-property washi-tape graspable) (has-property rubber-bands graspable)
    (has-property headlamp has-gap) (has-property flashlight electric) (has-property rubber-bands flexible) (has-property blanket metal) (has-property scissors sharp)
    (in-state headlamp broken)           ; @stated "your car's headlight bulb has burned out"
    (has-property washi-tape weak)       ; @stated "the tape isn't sturdy enough to hold the flashlight securely"
    (has-property water-bottle large)    ; @stated "the large water bottle can't snugly fit into the headlamp's space"
    (lamp flashlight) (strap rubber-bands) (light-goal headlamp headlight-fixed)   ; @hidden
  )
  (:goal (achieved headlight-fixed)))
