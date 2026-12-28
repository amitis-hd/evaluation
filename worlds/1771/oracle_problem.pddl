(define (problem facepaint-1771)
  (:domain everyday-oracle)
  (:objects straws cotton-buds sponge spoons feathers paint face - physobj
            party - location
            face-painted - goal)
  (:init
    (on-ground) (free left-hand) (free right-hand) (actor-at party)
    (placed-at straws party) (placed-at cotton-buds party) (placed-at sponge party) (placed-at spoons party) (placed-at feathers party) (placed-at paint party) (placed-at face party)
    (has-property straws graspable) (has-property cotton-buds graspable) (has-property sponge graspable) (has-property spoons graspable) (has-property feathers graspable)
    (has-property paint liquid) (has-property sponge absorbent) (has-property sponge porous) (has-property spoons rigid)
    (has-property cotton-buds small)     ; @stated "the cotton buds are too tiny to cover any significant area"
    (has-property feathers fragile)      ; @stated "the fragile feathers barely keep the paint"
    (has-property straws weak)           ; @stated "the straws prove unworkable"
    (applicator sponge) (paint-of paint) (face-goal face face-painted)   ; @hidden
  )
  (:goal (achieved face-painted)))
