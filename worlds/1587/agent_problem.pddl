(define (problem bulbs-1587)
  (:domain everyday-agent)
  (:objects fork gloves mulch hose stick scoop bulbs soil - physobj
            garden - location
            bulbs-planted - goal)
  (:init
    (on-ground) (free left-hand) (free right-hand) (actor-at garden)
    (placed-at fork garden) (placed-at gloves garden) (placed-at mulch garden) (placed-at hose garden) (placed-at stick garden) (placed-at scoop garden) (placed-at bulbs garden) (placed-at soil garden)
    (has-property soil rigid)            ; @stated "Your garden soil is as hard as packed clay"
    (in-state fork broken)               ; @stated "a wooden spading fork with loose tines"
    (has-property gloves fragile)        ; @stated "delicate lace gardening gloves"
    (has-property hose short)            ; @stated "a short watering hose with limited reach"
    (has-property scoop weak)            ; @stated "your ice cream scoop is barely scratching the surface"
  )
  (:goal (achieved bulbs-planted)))
