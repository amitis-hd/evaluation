(define (problem cross-949)
  (:domain everyday-agent)
  (:objects ski-pole bird-guide foil sleeping-bag lighter hammock - physobj
            near-bank pool far-bank - location)
  (:init
    (on-ground) (free left-hand) (free right-hand) (actor-at near-bank)
    (placed-at ski-pole near-bank) (placed-at bird-guide near-bank) (placed-at foil near-bank) (placed-at sleeping-bag near-bank) (placed-at lighter near-bank) (placed-at hammock near-bank)
    (has-property sleeping-bag small)    ; @stated "does not spread out widely enough to cover the pool"
  )
  (:goal (actor-at far-bank)))
