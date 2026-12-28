(define (problem cap-1879)
  (:domain everyday-agent)
  (:objects magnet paintbrush straw string skewer gum shelf-gap cap - physobj
            study - location)
  (:init
    (on-ground) (free left-hand) (free right-hand) (actor-at study)
    (placed-at magnet study) (placed-at paintbrush study) (placed-at straw study) (placed-at string study) (placed-at skewer study) (placed-at gum study) (placed-at shelf-gap study)
    (in-gap cap shelf-gap) (out-of-reach cap)   ; "lost the cap ... in between your very tightly placed oak bookshelf and concrete wall"
    (has-property gum rigid)             ; @stated "the chewing gum is hard and old, and not sticky enough"
    (has-property magnet magnetic)       ; @stated "a small magnet"
  )
  (:goal (holding cap)))
