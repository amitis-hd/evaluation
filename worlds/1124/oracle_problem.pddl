(define (problem coin-1124)
  (:domain everyday-oracle)
  (:objects eraser magnet paper-clip ruler paper can-opener sharpener string pen highlighter scissors glue-stick coin - physobj
            desk - location
            coin-tested - goal)
  (:init
    (on-ground) (free left-hand) (free right-hand) (actor-at desk)
    (placed-at eraser desk) (placed-at magnet desk) (placed-at paper-clip desk) (placed-at ruler desk) (placed-at paper desk) (placed-at can-opener desk) (placed-at sharpener desk) (placed-at string desk) (placed-at pen desk) (placed-at highlighter desk) (placed-at scissors desk) (placed-at glue-stick desk) (placed-at coin desk)
    (has-property eraser graspable) (has-property magnet graspable) (has-property paper-clip graspable) (has-property ruler graspable) (has-property paper graspable) (has-property can-opener graspable) (has-property sharpener graspable) (has-property string graspable) (has-property pen graspable) (has-property highlighter graspable) (has-property scissors graspable) (has-property glue-stick graspable) (has-property coin graspable)
    (has-property magnet magnetic)       ; @stated "a magnet"
    (has-property paper thin) (has-property paper flexible) (has-property coin small) (has-property coin metal) (has-property paper-clip metal) (has-property can-opener metal) (has-property scissors metal)
    (test-goal coin coin-tested)         ; @hidden
    (magnet-of magnet)                   ; @hidden
  )
  (:goal (achieved coin-tested)))
