(define (problem toy-364)
  (:domain everyday-oracle)
  (:objects toothbrush spatula skateboard bucket-lid hose broom skipping-rope rubber-band water-bucket paddle house toy - physobj
            yard - location)
  (:init
    (on-ground) (free left-hand) (free right-hand) (actor-at yard)
    (placed-at toothbrush yard) (placed-at spatula yard) (placed-at skateboard yard) (placed-at bucket-lid yard)
    (placed-at hose yard) (placed-at broom yard) (placed-at skipping-rope yard) (placed-at rubber-band yard)
    (placed-at water-bucket yard) (placed-at paddle yard) (placed-at house yard) (placed-at toy house)
    (high toy)                            ; "stuck on the roof of your house"
    (has-property toothbrush graspable) (has-property spatula graspable) (has-property skateboard graspable)
    (has-property bucket-lid graspable) (has-property hose graspable) (has-property broom graspable)
    (has-property skipping-rope graspable) (has-property rubber-band graspable) (has-property water-bucket graspable)
    (has-property paddle graspable) (has-property toy graspable)
    (has-property paddle long) (has-property paddle rigid) (has-property hose long) (has-property hose flexible)
    (has-property skipping-rope long) (has-property skipping-rope flexible) (has-property broom short)
    (has-property water-bucket container) (has-property house tall)
    (in-state broom broken)               ; @stated "a broom with a broken handle"
    (long-enough paddle toy)              ; @hidden
  )
  (:goal (holding toy)))
