(define (problem snake-1808)
  (:domain everyday-oracle)
  (:objects compass foil stick knife glasses snake fire - physobj
            camp - location
            snake-cooked - goal)
  (:init
    (on-ground) (free left-hand) (free right-hand) (actor-at camp)
    (placed-at compass camp) (placed-at foil camp) (placed-at stick camp) (placed-at knife camp) (placed-at glasses camp) (placed-at snake camp) (placed-at fire camp)
    (has-property compass graspable) (has-property foil graspable) (has-property stick graspable) (has-property knife graspable) (has-property glasses graspable) (has-property snake graspable)
    (has-property foil flexible) (has-property foil metal) (has-property fire hot)
    (in-state compass broken)            ; @stated "a slightly rusted compass with a cracked glass"
    (has-property foil weak)             ; @stated "delicate aluminum foil that is very thin and tears easily"
    (has-property stick weak)            ; @stated "a thin, weak stick that can easily snap"
    (has-property knife blunt)           ; @stated "a blunted knife"
    (has-property snake long)            ; @stated "The aluminum foil is not enough to wrap up the entire snake"
    (cutter knife) (needs-cutting snake) (wraps foil snake) (cook-site fire snake snake-cooked)   ; @hidden
  )
  (:goal (achieved snake-cooked)))
