(define (problem cross-949)
  (:domain everyday-oracle)
  (:objects ski-pole bird-guide foil sleeping-bag lighter hammock - physobj
            near-bank pool far-bank - location)
  (:init
    (on-ground) (free left-hand) (free right-hand) (actor-at near-bank)
    (placed-at ski-pole near-bank) (placed-at bird-guide near-bank) (placed-at foil near-bank) (placed-at sleeping-bag near-bank) (placed-at lighter near-bank) (placed-at hammock near-bank)
    (has-property ski-pole graspable) (has-property bird-guide graspable) (has-property foil graspable) (has-property sleeping-bag graspable) (has-property lighter graspable) (has-property hammock graspable)
    (has-property ski-pole long) (has-property ski-pole rigid) (has-property foil thin) (has-property foil weak) (has-property sleeping-bag soft)
    (has-property hammock flexible) (has-property hammock long) (has-property lighter hot)
    (has-property sleeping-bag small)    ; @stated "does not spread out widely enough to cover the pool"
    (beyond far-bank)                    ; @hidden
    (path-pair sleeping-bag hammock pool) (path-pair hammock sleeping-bag pool)   ; @hidden
  )
  (:goal (actor-at far-bank)))
