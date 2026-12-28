(define (problem comforter-851)
  (:domain everyday-oracle)
  (:objects yoga-blocks gel-pens scissors vacuum hair-tie garbage-bag foil comforter suitcase - physobj
            bedroom - location
            comforter-packed - goal)
  (:init
    (on-ground) (free left-hand) (free right-hand) (actor-at bedroom)
    (placed-at yoga-blocks bedroom) (placed-at gel-pens bedroom) (placed-at scissors bedroom) (placed-at vacuum bedroom) (placed-at hair-tie bedroom) (placed-at garbage-bag bedroom) (placed-at foil bedroom) (placed-at comforter bedroom) (placed-at suitcase bedroom)
    (has-property yoga-blocks graspable) (has-property gel-pens graspable) (has-property scissors graspable) (has-property vacuum graspable) (has-property hair-tie graspable) (has-property garbage-bag graspable) (has-property foil graspable) (has-property comforter graspable) (has-property suitcase graspable)
    (has-property vacuum electric) (has-property garbage-bag flexible) (has-property garbage-bag container) (has-property foil flexible)
    (has-property foil metal) (has-property scissors sharp) (has-property hair-tie flexible) (has-property comforter soft) (has-property suitcase container)
    (has-property comforter large)       ; @stated "a large comforter"
    (has-property suitcase small)        ; @stated "a small suitcase"
    (has-property garbage-bag weak)      ; @stated "the garbage bag is weak and gets torn easily"
    (vacuum-bag garbage-bag)             ; @hidden
    (reinforces foil garbage-bag)        ; @hidden
    (sucks vacuum)                       ; @hidden
    (packs-into comforter suitcase comforter-packed)   ; @hidden
  )
  (:goal (achieved comforter-packed)))
