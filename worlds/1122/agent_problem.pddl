(define (problem pipette-1122)
  (:domain everyday-agent)
  (:objects paper-clip scissors paper staple-remover pencil straw rubber-band glue-stick ruler eraser fork water-bottle cup water - physobj
            desk - location
            water-moved - goal)
  (:init
    (on-ground) (free left-hand) (free right-hand) (actor-at desk)
    (placed-at paper-clip desk) (placed-at scissors desk) (placed-at paper desk) (placed-at staple-remover desk) (placed-at pencil desk) (placed-at straw desk) (placed-at rubber-band desk) (placed-at glue-stick desk) (placed-at ruler desk) (placed-at eraser desk) (placed-at fork desk) (placed-at water-bottle desk) (placed-at cup desk)
    (inside water water-bottle)
    (has-property rubber-band short)     ; @stated "a very short and tight rubber band"
  )
  (:goal (achieved water-moved)))
