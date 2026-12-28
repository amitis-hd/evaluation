(define (problem comforter-851)
  (:domain everyday-agent)
  (:objects yoga-blocks gel-pens scissors vacuum hair-tie garbage-bag foil comforter suitcase - physobj
            bedroom - location
            comforter-packed - goal)
  (:init
    (on-ground) (free left-hand) (free right-hand) (actor-at bedroom)
    (placed-at yoga-blocks bedroom) (placed-at gel-pens bedroom) (placed-at scissors bedroom) (placed-at vacuum bedroom) (placed-at hair-tie bedroom) (placed-at garbage-bag bedroom) (placed-at foil bedroom) (placed-at comforter bedroom) (placed-at suitcase bedroom)
    (has-property comforter large)       ; @stated "a large comforter"
    (has-property suitcase small)        ; @stated "a small suitcase"
    (has-property garbage-bag weak)      ; @stated "the garbage bag is weak and gets torn easily"
  )
  (:goal (achieved comforter-packed)))
