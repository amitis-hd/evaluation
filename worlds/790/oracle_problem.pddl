(define (problem gate-790)
  (:domain everyday-oracle)
  (:objects noodle beach-chair water-jugs umbrella cooler yoga-mat towel bucket gate - physobj
            pool-area - location)
  (:init
    (on-ground) (free left-hand) (free right-hand) (actor-at pool-area)
    (placed-at noodle pool-area) (placed-at beach-chair pool-area) (placed-at water-jugs pool-area) (placed-at umbrella pool-area) (placed-at cooler pool-area) (placed-at yoga-mat pool-area) (placed-at towel pool-area) (placed-at bucket pool-area) (placed-at gate pool-area)
    (has-property noodle graspable) (has-property beach-chair graspable) (has-property water-jugs graspable) (has-property umbrella graspable) (has-property cooler graspable) (has-property yoga-mat graspable) (has-property towel graspable) (has-property bucket graspable)
    (has-property water-jugs heavy) (has-property water-jugs container) (has-property noodle soft) (has-property beach-chair flexible)
    (has-property cooler container) (has-property yoga-mat flexible) (has-property towel soft) (has-property bucket metal) (has-property bucket container)
    (has-property noodle large)          ; @stated "a large pool noodle"
    (has-property gate openable)         ; "the gate to the pool area"
    (has-property gate rigid)            ; "spring-loaded high-tension gate"
    (props-open water-jugs gate)         ; @hidden
  )
  (:goal (and (in-state gate opened) (propped gate))))
