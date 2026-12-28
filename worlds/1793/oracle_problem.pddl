(define (problem irrigate-1793)
  (:domain everyday-oracle)
  (:objects yoga-mat hose lunch-box wheels bin broom garden-bed - physobj
            terrace - location
            plants-watered - goal)
  (:init
    (on-ground) (free left-hand) (free right-hand) (actor-at terrace)
    (placed-at yoga-mat terrace) (placed-at hose terrace) (placed-at lunch-box terrace) (placed-at wheels terrace) (placed-at bin terrace) (placed-at broom terrace)
    (has-property yoga-mat graspable) (has-property hose graspable) (has-property lunch-box graspable) (has-property wheels graspable) (has-property bin graspable) (has-property broom graspable)
    (placed-at garden-bed terrace) (has-property hose flexible) (has-property hose long) (has-property lunch-box container) (has-property bin container)
    (in-state hose broken)               ; @stated "the water pressure from your home is low"
    (in-state bin broken)                ; @stated "a large rectangular plastic bin with cracks along the bottom"
    (drip-line hose) (bed-site garden-bed plants-watered)   ; @hidden
  )
  (:goal (achieved plants-watered)))
