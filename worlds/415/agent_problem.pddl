(define (problem plant-415)
  (:domain everyday-agent)
  (:objects lunch-bag ruler basket storage-box ice-bucket old-pot plant - physobj
            garden - location
            plant-repotted - goal)
  (:init
    (on-ground) (free left-hand) (free right-hand) (actor-at garden)
    (placed-at lunch-bag garden) (placed-at ruler garden) (placed-at basket garden) (placed-at storage-box garden) (placed-at ice-bucket garden) (placed-at old-pot garden) (placed-at plant old-pot) (inside plant old-pot)
    (has-property ruler blunt)            ; @stated "a wooden ruler that is too thick to pierce through plastic"
  )
  (:goal (achieved plant-repotted)))
