(define (problem key-1188)
  (:domain everyday-agent)
  (:objects pencil credit-card blu-tack earplug toothpick ruler laptop key - physobj
            desk - location
            key-fixed - goal)
  (:init
    (on-ground) (free left-hand) (free right-hand) (actor-at desk)
    (placed-at pencil desk) (placed-at credit-card desk) (placed-at blu-tack desk) (placed-at earplug desk) (placed-at toothpick desk) (placed-at ruler desk) (placed-at laptop desk)
    (placed-at key laptop)
    (in-state key broken)                ; @stated "A key on your laptop's keyboard is loose"
    (has-property pencil blunt)          ; @stated "a blunt pencil"
    (has-property credit-card large)     ; @stated "a credit card that is too thick to slide under the key"
    (has-property blu-tack weak)         ; @stated "expired Blu Tack that's not very sticky"
    (has-property toothpick fragile)     ; @stated "a fragile toothpick"
  )
  (:goal (achieved key-fixed)))
