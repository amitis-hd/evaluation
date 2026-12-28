(define (problem labels-1762)
  (:domain everyday-agent)
  (:objects water-bottle scissors magazine candle pen duct-tape boxes - physobj
            garage - location
            boxes-labeled - goal)
  (:init
    (on-ground) (free left-hand) (free right-hand) (actor-at garage)
    (placed-at water-bottle garage) (placed-at scissors garage) (placed-at magazine garage) (placed-at candle garage) (placed-at pen garage) (placed-at duct-tape garage) (placed-at boxes garage)
    (in-state water-bottle broken)       ; @stated "an empty, cracked water bottle"
    (has-property scissors blunt)        ; @stated "dull scissors"
    (has-property magazine weak)         ; @stated "an old magazine with faded ink"
    (has-property pen weak)              ; @stated "a nearly-dried-up ballpoint pen"
    (has-property duct-tape weak)        ; @stated "The duct tape doesn't adhere well"
  )
  (:goal (achieved boxes-labeled)))
