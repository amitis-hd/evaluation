(define (problem cage-573)
  (:domain everyday-oracle)
  (:objects cereal-box magazine packing-tape spatula cage waste - physobj
            room - location
            cage-clean - goal)
  (:init
    (on-ground) (free left-hand) (free right-hand) (actor-at room)
    (placed-at cereal-box room) (placed-at magazine room) (placed-at packing-tape room) (placed-at spatula room) (placed-at cage room) (placed-at waste cage)
    (has-property cereal-box graspable) (has-property magazine graspable) (has-property packing-tape graspable) (has-property spatula graspable)
    (has-property cereal-box container) (has-property magazine flexible) (has-property magazine thin) (has-property packing-tape sticky)
    (has-property spatula flexible) (has-property cage container)
    (has-property waste granular)        ; @stated "densely packed with waste"
    (scrapes spatula waste cage-clean)   ; @hidden
    (pan-when-modified cereal-box)       ; @hidden
  )
  (:goal (achieved cage-clean)))
