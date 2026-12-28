(define (problem egg-1140)
  (:domain everyday-agent)
  (:objects egg seasoning oil beer sausages lettuce tent matches water-container skillet chair spatula solar-charger firewood - physobj
            campsite - location
            egg-fried - goal)
  (:init
    (on-ground) (free left-hand) (free right-hand) (actor-at campsite)
    (placed-at egg campsite) (placed-at seasoning campsite) (placed-at oil campsite) (placed-at beer campsite) (placed-at sausages campsite) (placed-at lettuce campsite) (placed-at tent campsite) (placed-at matches campsite) (placed-at water-container campsite) (placed-at skillet campsite) (placed-at chair campsite) (placed-at spatula campsite) (placed-at solar-charger campsite) (placed-at firewood campsite)
    (in-state matches broken)            ; @stated "the matches can't stay lit long enough to start the fire"
  )
  (:goal (achieved egg-fried)))
