(define (problem butter-446)
  (:domain everyday-oracle)
  (:objects ice-block grater scale hot-water-bottle glass butter - physobj
            kitchen - location
            butter-soft - goal)
  (:init
    (on-ground) (free left-hand) (free right-hand) (actor-at kitchen)
    (placed-at ice-block kitchen) (placed-at grater kitchen) (placed-at scale kitchen) (placed-at hot-water-bottle kitchen) (placed-at glass kitchen) (placed-at butter kitchen)
    (has-property ice-block graspable) (has-property grater graspable) (has-property scale graspable) (has-property hot-water-bottle graspable) (has-property glass graspable) (has-property butter graspable)
    (has-property hot-water-bottle hot) (has-property hot-water-bottle flexible) (has-property ice-block heavy)
    (has-property glass container) (has-property glass fragile) (has-property grater sharp) (has-property grater metal)
    (in-state grater used)                ; @stated "the cheese grater is already in use"
    (has-property butter rigid)           ; @stated "the butter is frozen solid"
    (softens-on butter hot-water-bottle butter-soft)   ; @hidden
  )
  (:goal (achieved butter-soft)))
