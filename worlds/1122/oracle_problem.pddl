(define (problem pipette-1122)
  (:domain everyday-oracle)
  (:objects paper-clip scissors paper staple-remover pencil straw rubber-band glue-stick ruler eraser fork water-bottle cup water - physobj
            desk - location
            water-moved - goal)
  (:init
    (on-ground) (free left-hand) (free right-hand) (actor-at desk)
    (placed-at paper-clip desk) (placed-at scissors desk) (placed-at paper desk) (placed-at staple-remover desk) (placed-at pencil desk) (placed-at straw desk) (placed-at rubber-band desk) (placed-at glue-stick desk) (placed-at ruler desk) (placed-at eraser desk) (placed-at fork desk) (placed-at water-bottle desk) (placed-at cup desk)
    (has-property paper-clip graspable) (has-property scissors graspable) (has-property paper graspable) (has-property staple-remover graspable) (has-property pencil graspable) (has-property straw graspable) (has-property rubber-band graspable) (has-property glue-stick graspable) (has-property ruler graspable) (has-property eraser graspable) (has-property fork graspable) (has-property water-bottle graspable)
    (inside water water-bottle) (has-property water liquid) (has-property water-bottle container) (has-property water-bottle has-gap) (has-property cup container)
    (has-property straw thin) (has-property scissors sharp)
    (has-property rubber-band short)     ; @stated "a very short and tight rubber band"
    (fits-gap straw water-bottle)        ; @hidden
    (pipette straw)                      ; @hidden
    (target-cup cup water-moved)         ; @hidden
    (no-touch water-bottle)              ; @hidden
  )
  (:goal (achieved water-moved)))
