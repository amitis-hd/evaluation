(define (problem track-1831)
  (:domain everyday-agent)
  (:objects tire ladder plank barrel shears rope snow - physobj
            backyard - location
            track-made - goal)
  (:init
    (on-ground) (free left-hand) (free right-hand) (actor-at backyard)
    (placed-at tire backyard) (placed-at ladder backyard) (placed-at plank backyard) (placed-at barrel backyard) (placed-at shears backyard) (placed-at rope backyard) (placed-at snow backyard)
    (has-property snow granular)         ; @stated "the snow is vanishingly powdery"
    (in-state tire broken)               ; @stated "a rugged, dirt-ridden bicycle tire"
    (has-property ladder wobbly)         ; @stated "a wooden ladder with shaky rungs"
    (has-property plank weak)            ; @stated "narrow and slightly creaky"
    (has-property shears blunt)          ; @stated "garden shears with blunt blades"
  )
  (:goal (achieved track-made)))
