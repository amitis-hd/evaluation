(define (problem facepaint-1771)
  (:domain everyday-agent)
  (:objects straws cotton-buds sponge spoons feathers paint face - physobj
            party - location
            face-painted - goal)
  (:init
    (on-ground) (free left-hand) (free right-hand) (actor-at party)
    (placed-at straws party) (placed-at cotton-buds party) (placed-at sponge party) (placed-at spoons party) (placed-at feathers party) (placed-at paint party) (placed-at face party)
    (has-property cotton-buds small)     ; @stated "the cotton buds are too tiny to cover any significant area"
    (has-property feathers fragile)      ; @stated "the fragile feathers barely keep the paint"
    (has-property straws weak)           ; @stated "the straws prove unworkable"
  )
  (:goal (achieved face-painted)))
