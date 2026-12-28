(define (problem coin-1124)
  (:domain everyday-agent)
  (:objects eraser magnet paper-clip ruler paper can-opener sharpener string pen highlighter scissors glue-stick coin - physobj
            desk - location
            coin-tested - goal)
  (:init
    (on-ground) (free left-hand) (free right-hand) (actor-at desk)
    (placed-at eraser desk) (placed-at magnet desk) (placed-at paper-clip desk) (placed-at ruler desk) (placed-at paper desk) (placed-at can-opener desk) (placed-at sharpener desk) (placed-at string desk) (placed-at pen desk) (placed-at highlighter desk) (placed-at scissors desk) (placed-at glue-stick desk) (placed-at coin desk)
    (has-property magnet magnetic)       ; @stated "a magnet"
  )
  (:goal (achieved coin-tested)))
