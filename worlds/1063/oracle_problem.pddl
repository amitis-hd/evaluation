(define (problem seedlings-1063)
  (:domain everyday-oracle)
  (:objects cup spoon marker plastic-wrap knife scissors egg-carton plate water-bottle seeds - physobj
            kitchen - location
            seedlings-planted - goal)
  (:init
    (on-ground) (free left-hand) (free right-hand) (actor-at kitchen)
    (placed-at cup kitchen) (placed-at spoon kitchen) (placed-at marker kitchen) (placed-at plastic-wrap kitchen) (placed-at knife kitchen) (placed-at scissors kitchen) (placed-at egg-carton kitchen) (placed-at plate kitchen) (placed-at water-bottle kitchen) (placed-at seeds kitchen)
    (has-property cup graspable) (has-property spoon graspable) (has-property marker graspable) (has-property plastic-wrap graspable) (has-property knife graspable) (has-property scissors graspable) (has-property egg-carton graspable) (has-property plate graspable) (has-property water-bottle graspable) (has-property seeds graspable)
    (has-property cup container) (has-property egg-carton container) (has-property plate rigid) (has-property knife sharp) (has-property scissors sharp)
    (has-property water-bottle container) (has-property seeds small) (has-property plastic-wrap flexible)
    (has-property egg-carton short)      ; @stated "deeper than the wells in an egg carton"
    (deep-pot cup seeds seedlings-planted)   ; @hidden
    (pierces knife) (pierces scissors)   ; @hidden
  )
  (:goal (achieved seedlings-planted)))
