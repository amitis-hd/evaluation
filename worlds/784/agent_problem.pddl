(define (problem key-784)
  (:domain everyday-agent)
  (:objects beach-ball shovel blanket ice-cream-scoop umbrella key - physobj
            sandbox swings slide - location)
  (:init
    (on-ground) (free left-hand) (free right-hand) (actor-at sandbox)
    (out-of-reach key)                   ; "You've lost your key in a sandy playground"
    (placed-at beach-ball sandbox) (placed-at shovel sandbox) (placed-at blanket sandbox) (placed-at ice-cream-scoop sandbox) (placed-at umbrella sandbox)
    (has-property shovel small)          ; @stated "a children's plastic shovel that is quite small and has a crack"
    (in-state shovel broken)             ; @stated "a children's plastic shovel that is quite small and has a crack"
  )
  (:goal (holding key)))
