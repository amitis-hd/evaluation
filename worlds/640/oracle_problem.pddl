(define (problem ladle-640)
  (:domain everyday-oracle)
  (:objects can stick duct-tape spatula foil pot - physobj
            camp - location
            ladle-made - goal)
  (:init
    (on-ground) (free left-hand) (free right-hand) (actor-at camp)
    (placed-at can camp) (placed-at stick camp) (placed-at duct-tape camp) (placed-at spatula camp) (placed-at foil camp) (placed-at pot camp)
    (has-property can graspable) (has-property stick graspable) (has-property duct-tape graspable) (has-property spatula graspable) (has-property foil graspable)
    (has-property can container) (has-property can metal) (has-property spatula metal) (has-property spatula rigid) (has-property spatula long)
    (has-property foil flexible) (has-property foil long) (has-property stick long) (has-property pot container)
    (has-property can small)              ; @stated "an empty can"
    (has-property stick thin)             ; @stated "the stick is thin and not sturdy"
    (has-property stick weak)             ; @stated "the stick is thin and not sturdy"
    (has-property foil thin)              ; @stated "the aluminum foil is very thin and easily torn"
    (ladle-pair can spatula ladle-made)   ; @hidden
    (strong-wrap foil)                    ; @hidden
  )
  (:goal (achieved ladle-made)))
