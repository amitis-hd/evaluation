(define (problem phone-947)
  (:domain everyday-agent)
  (:objects safety-pin power-bank whistle journal string ziploc smartphone - physobj
            cave - location
            phone-dry - goal)
  (:init
    (on-ground) (free left-hand) (free right-hand) (actor-at cave)
    (placed-at safety-pin cave) (placed-at power-bank cave) (placed-at whistle cave) (placed-at journal cave) (placed-at string cave) (placed-at ziploc cave) (placed-at smartphone cave)
    (in-state ziploc broken)             ; @stated "The Ziploc bag has a small hole in it"
  )
  (:goal (achieved phone-dry)))
