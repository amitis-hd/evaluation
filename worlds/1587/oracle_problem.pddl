(define (problem bulbs-1587)
  (:domain everyday-oracle)
  (:objects fork gloves mulch hose stick scoop bulbs soil - physobj
            garden - location
            bulbs-planted - goal)
  (:init
    (on-ground) (free left-hand) (free right-hand) (actor-at garden)
    (placed-at fork garden) (placed-at gloves garden) (placed-at mulch garden) (placed-at hose garden) (placed-at stick garden) (placed-at scoop garden) (placed-at bulbs garden) (placed-at soil garden)
    (has-property fork graspable) (has-property gloves graspable) (has-property mulch graspable) (has-property hose graspable) (has-property stick graspable) (has-property scoop graspable) (has-property bulbs graspable)
    (has-property stick rigid) (has-property bulbs small) (has-property bulbs fragile) (has-property mulch granular) (has-property hose flexible)
    (has-property soil rigid)            ; @stated "Your garden soil is as hard as packed clay"
    (in-state fork broken)               ; @stated "a wooden spading fork with loose tines"
    (has-property gloves fragile)        ; @stated "delicate lace gardening gloves"
    (has-property hose short)            ; @stated "a short watering hose with limited reach"
    (has-property scoop weak)            ; @stated "your ice cream scoop is barely scratching the surface"
    (dibber stick)                       ; @hidden
    (plant-goal soil bulbs-planted)      ; @hidden
  )
  (:goal (achieved bulbs-planted)))
