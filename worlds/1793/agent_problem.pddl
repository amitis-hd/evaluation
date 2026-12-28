(define (problem irrigate-1793)
  (:domain everyday-agent)
  (:objects yoga-mat hose lunch-box wheels bin broom garden-bed - physobj
            terrace - location
            plants-watered - goal)
  (:init
    (on-ground) (free left-hand) (free right-hand) (actor-at terrace)
    (placed-at yoga-mat terrace) (placed-at hose terrace) (placed-at lunch-box terrace) (placed-at wheels terrace) (placed-at bin terrace) (placed-at broom terrace)
    (placed-at garden-bed terrace)
    (in-state hose broken)               ; @stated "the water pressure from your home is low"
    (in-state bin broken)                ; @stated "a large rectangular plastic bin with cracks along the bottom"
  )
  (:goal (achieved plants-watered)))
