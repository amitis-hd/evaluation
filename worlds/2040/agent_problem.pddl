(define (problem fire-2040)
  (:domain everyday-agent)
  (:objects screwdriver chips can-opener water-bottle magnifier newspaper lighter - physobj
            camp - location
            fire-lit - goal)
  (:init
    (on-ground) (free left-hand) (free right-hand) (actor-at camp)
    (placed-at screwdriver camp) (placed-at chips camp) (placed-at can-opener camp) (placed-at water-bottle camp) (placed-at magnifier camp) (placed-at newspaper camp)
    (in-state lighter broken)            ; @stated "your lighter chooses this time to refuse to spark"
    (in-state magnifier broken)          ; @stated "it has a crack running down its middle"
  )
  (:goal (achieved fire-lit)))
