(define (problem float-735)
  (:domain everyday-agent)
  (:objects cooler yoga-mat bucket plastic-container duct-tape - physobj
            pool - location
            float-made - goal)
  (:init
    (on-ground) (free left-hand) (free right-hand) (actor-at pool)
    (placed-at cooler pool) (placed-at yoga-mat pool) (placed-at bucket pool) (placed-at plastic-container pool) (placed-at duct-tape pool)
    (has-property plastic-container large)   ; @stated "a large plastic container"
    (in-state plastic-container broken)      ; @stated "has a huge crack in it"
  )
  (:goal (achieved float-made)))
