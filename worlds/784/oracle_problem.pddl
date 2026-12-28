(define (problem key-784)
  (:domain everyday-oracle)
  (:objects beach-ball shovel blanket ice-cream-scoop umbrella key - physobj
            sandbox swings slide - location)
  (:init
    (on-ground) (free left-hand) (free right-hand) (actor-at sandbox)
    (out-of-reach key)                   ; "You've lost your key in a sandy playground"
    (placed-at beach-ball sandbox) (placed-at shovel sandbox) (placed-at blanket sandbox) (placed-at ice-cream-scoop sandbox) (placed-at umbrella sandbox)
    (has-property beach-ball graspable) (has-property shovel graspable) (has-property blanket graspable) (has-property ice-cream-scoop graspable) (has-property umbrella graspable) (has-property key graspable)
    (has-property ice-cream-scoop metal) (has-property ice-cream-scoop rigid) (has-property beach-ball soft) (has-property umbrella long)
    (has-property blanket large) (has-property key small) (has-property key metal)
    (has-property shovel small)          ; @stated "a children's plastic shovel that is quite small and has a crack"
    (in-state shovel broken)             ; @stated "a children's plastic shovel that is quite small and has a crack"
    (buried key slide)                   ; @hidden
    (digs-sand ice-cream-scoop)          ; @hidden
  )
  (:goal (holding key)))
