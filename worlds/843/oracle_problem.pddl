(define (problem desk-843)
  (:domain everyday-oracle)
  (:objects magazines yoga-mat packing-tape screws desk leg-gap - physobj
            library - location)
  (:init
    (on-ground) (free left-hand) (free right-hand) (actor-at library)
    (placed-at magazines library) (placed-at yoga-mat library) (placed-at packing-tape library) (placed-at screws library) (placed-at desk library) (placed-at leg-gap desk)
    (has-property magazines graspable) (has-property yoga-mat graspable) (has-property packing-tape graspable) (has-property screws graspable)
    (has-property yoga-mat soft) (has-property yoga-mat flexible) (has-property packing-tape sticky) (has-property screws small)
    (has-property screws metal) (has-property leg-gap has-gap)
    (has-property desk wobbly)           ; @stated "your desk at the library has begun to wobble"
    (has-property magazines thin)        ; @stated "the stack of old magazines is not thick enough"
    (shims-when-folded yoga-mat leg-gap desk)   ; @hidden
  )
  (:goal (in-state desk steadied)))
