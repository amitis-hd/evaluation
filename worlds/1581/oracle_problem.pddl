(define (problem roses-1581)
  (:domain everyday-oracle)
  (:objects stakes knife straws gloves watering-can paperclip roses soil - physobj
            garden - location
            roses-supported - goal)
  (:init
    (on-ground) (free left-hand) (free right-hand) (actor-at garden)
    (placed-at stakes garden) (placed-at knife garden) (placed-at straws garden) (placed-at gloves garden) (placed-at watering-can garden) (placed-at paperclip garden) (placed-at roses garden) (placed-at soil garden)
    (has-property stakes graspable) (has-property knife graspable) (has-property straws graspable) (has-property gloves graspable) (has-property watering-can graspable) (has-property paperclip graspable)
    (has-property soil has-gap) (has-property stakes rigid) (has-property paperclip metal) (has-property watering-can container) (has-property roses fragile)
    (has-property stakes short)          ; @stated "bamboo stakes that are a foot long each"
    (has-property knife blunt)           ; @stated "a pocket knife with a somewhat dull blade"
    (has-property straws weak)           ; @stated "the straws are snap easily"
    (has-property gloves weak)           ; @stated "a pair of worn-out garden gloves"
    (in-state paperclip broken)          ; @stated "a rusty paperclip"
    (stake stakes) (soft-tie gloves) (cuts-stem paperclip)   ; @hidden
    (tie-goal roses roses-supported)     ; @hidden
  )
  (:goal (and (achieved roses-supported) (not (in-state roses broken)))))
