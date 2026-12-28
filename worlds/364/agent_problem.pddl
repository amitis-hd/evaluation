(define (problem toy-364)
  (:domain everyday-agent)
  (:objects toothbrush spatula skateboard bucket-lid hose broom skipping-rope rubber-band water-bucket paddle house toy - physobj
            yard - location)
  (:init
    (on-ground) (free left-hand) (free right-hand) (actor-at yard)
    (placed-at toothbrush yard) (placed-at spatula yard) (placed-at skateboard yard) (placed-at bucket-lid yard)
    (placed-at hose yard) (placed-at broom yard) (placed-at skipping-rope yard) (placed-at rubber-band yard)
    (placed-at water-bucket yard) (placed-at paddle yard) (placed-at house yard) (placed-at toy house)
    (high toy)                            ; "stuck on the roof of your house"
    (in-state broom broken)               ; @stated "a broom with a broken handle"
  )
  (:goal (holding toy)))
