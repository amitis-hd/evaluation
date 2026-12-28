(define (problem drawer-2014)
  (:domain everyday-agent)
  (:objects padlock dishcloth egg-beater shoe penny butter-knife drawer handle - physobj
            bedroom - location
            drawer-open - goal)
  (:init
    (on-ground) (free left-hand) (free right-hand) (actor-at bedroom)
    (placed-at padlock bedroom) (placed-at dishcloth bedroom) (placed-at egg-beater bedroom) (placed-at shoe bedroom) (placed-at penny bedroom) (placed-at butter-knife bedroom) (placed-at drawer bedroom)
    (placed-at handle drawer)
    (in-state drawer broken)             ; @stated "Your bedroom drawer is notoriously stubborn and once again refusing to open"
    (has-property butter-knife large)    ; @stated "a butter knife that is too thick to fit into the drawer gap"
    (has-property dishcloth liquid)      ; @stated "a slightly wet and grubby dishcloth"
  )
  (:goal (achieved drawer-open)))
