(define (problem gate-790)
  (:domain everyday-agent)
  (:objects noodle beach-chair water-jugs umbrella cooler yoga-mat towel bucket gate - physobj
            pool-area - location)
  (:init
    (on-ground) (free left-hand) (free right-hand) (actor-at pool-area)
    (placed-at noodle pool-area) (placed-at beach-chair pool-area) (placed-at water-jugs pool-area) (placed-at umbrella pool-area) (placed-at cooler pool-area) (placed-at yoga-mat pool-area) (placed-at towel pool-area) (placed-at bucket pool-area) (placed-at gate pool-area)
    (has-property noodle large)          ; @stated "a large pool noodle"
  )
  (:goal (and (in-state gate opened) (propped gate))))
