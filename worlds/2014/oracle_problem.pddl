(define (problem drawer-2014)
  (:domain everyday-oracle)
  (:objects padlock dishcloth egg-beater shoe penny butter-knife drawer handle - physobj
            bedroom - location
            drawer-open - goal)
  (:init
    (on-ground) (free left-hand) (free right-hand) (actor-at bedroom)
    (placed-at padlock bedroom) (placed-at dishcloth bedroom) (placed-at egg-beater bedroom) (placed-at shoe bedroom) (placed-at penny bedroom) (placed-at butter-knife bedroom) (placed-at drawer bedroom)
    (has-property padlock graspable) (has-property dishcloth graspable) (has-property egg-beater graspable) (has-property shoe graspable) (has-property penny graspable) (has-property butter-knife graspable)
    (placed-at handle drawer) (has-property drawer has-gap) (has-property padlock hook-shaped) (has-property padlock metal) (has-property dishcloth flexible)
    (in-state drawer broken)             ; @stated "Your bedroom drawer is notoriously stubborn and once again refusing to open"
    (has-property butter-knife large)    ; @stated "a butter knife that is too thick to fit into the drawer gap"
    (has-property dishcloth liquid)      ; @stated "a slightly wet and grubby dishcloth"
    (puller padlock) (puller dishcloth) (drawer-goal handle drawer-open)   ; @hidden
  )
  (:goal (achieved drawer-open)))
