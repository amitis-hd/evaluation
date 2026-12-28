(define (problem egg-1140)
  (:domain everyday-oracle)
  (:objects egg seasoning oil beer sausages lettuce tent matches water-container skillet chair spatula solar-charger firewood - physobj
            campsite - location
            egg-fried - goal)
  (:init
    (on-ground) (free left-hand) (free right-hand) (actor-at campsite)
    (placed-at egg campsite) (placed-at seasoning campsite) (placed-at oil campsite) (placed-at beer campsite) (placed-at sausages campsite) (placed-at lettuce campsite) (placed-at tent campsite) (placed-at matches campsite) (placed-at water-container campsite) (placed-at skillet campsite) (placed-at chair campsite) (placed-at spatula campsite) (placed-at solar-charger campsite) (placed-at firewood campsite)
    (has-property egg graspable) (has-property seasoning graspable) (has-property oil graspable) (has-property beer graspable) (has-property sausages graspable) (has-property lettuce graspable) (has-property tent graspable) (has-property matches graspable) (has-property water-container graspable) (has-property skillet graspable) (has-property chair graspable) (has-property spatula graspable) (has-property solar-charger graspable)
    (has-property skillet metal) (has-property skillet container) (has-property spatula metal) (has-property egg fragile) (has-property oil liquid)
    (has-property firewood rigid) (has-property tent large) (has-property chair large) (has-property solar-charger electric)
    (in-state matches broken)            ; @stated "the matches can't stay lit long enough to start the fire"
    (windbreak chair) (windbreak tent)   ; @hidden
    (lights matches firewood)            ; @hidden
    (skillet-of skillet)                 ; @hidden
    (fry-goal egg egg-fried)             ; @hidden
  )
  (:goal (achieved egg-fried)))
