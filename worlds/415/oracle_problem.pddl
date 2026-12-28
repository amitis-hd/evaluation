(define (problem plant-415)
  (:domain everyday-oracle)
  (:objects lunch-bag ruler basket storage-box ice-bucket old-pot plant - physobj
            garden - location
            plant-repotted - goal)
  (:init
    (on-ground) (free left-hand) (free right-hand) (actor-at garden)
    (placed-at lunch-bag garden) (placed-at ruler garden) (placed-at basket garden) (placed-at storage-box garden) (placed-at ice-bucket garden) (placed-at old-pot garden) (placed-at plant old-pot) (inside plant old-pot)
    (has-property lunch-bag graspable) (has-property ruler graspable) (has-property basket graspable) (has-property storage-box graspable) (has-property ice-bucket graspable) (has-property plant graspable)
    (has-property basket container) (has-property storage-box container) (has-property ice-bucket container) (has-property lunch-bag container) (has-property old-pot container) (has-property basket porous)
    (has-property storage-box waterproof) (has-property ice-bucket waterproof) (has-property lunch-bag flexible) (has-property ruler rigid)
    (has-property ruler blunt)            ; @stated "a wooden ruler that is too thick to pierce through plastic"
    (repots-into plant basket plant-repotted)   ; @hidden
  )
  (:goal (achieved plant-repotted)))
