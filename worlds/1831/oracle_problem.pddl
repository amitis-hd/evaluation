(define (problem track-1831)
  (:domain everyday-oracle)
  (:objects tire ladder plank barrel shears rope snow - physobj
            backyard - location
            track-made - goal)
  (:init
    (on-ground) (free left-hand) (free right-hand) (actor-at backyard)
    (placed-at tire backyard) (placed-at ladder backyard) (placed-at plank backyard) (placed-at barrel backyard) (placed-at shears backyard) (placed-at rope backyard) (placed-at snow backyard)
    (has-property tire graspable) (has-property ladder graspable) (has-property plank graspable) (has-property barrel graspable) (has-property shears graspable) (has-property rope graspable)
    (has-property barrel heavy) (has-property barrel metal) (has-property plank long) (has-property snow soft)
    (has-property snow granular)         ; @stated "the snow is vanishingly powdery"
    (in-state tire broken)               ; @stated "a rugged, dirt-ridden bicycle tire"
    (has-property ladder wobbly)         ; @stated "a wooden ladder with shaky rungs"
    (has-property plank weak)            ; @stated "narrow and slightly creaky"
    (has-property shears blunt)          ; @stated "garden shears with blunt blades"
    (compactor barrel) (compactor plank) (track-goal snow track-made)   ; @hidden
  )
  (:goal (achieved track-made)))
