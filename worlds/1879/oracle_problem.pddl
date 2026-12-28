(define (problem cap-1879)
  (:domain everyday-oracle)
  (:objects magnet paintbrush straw string skewer gum shelf-gap cap - physobj
            study - location)
  (:init
    (on-ground) (free left-hand) (free right-hand) (actor-at study)
    (placed-at magnet study) (placed-at paintbrush study) (placed-at straw study) (placed-at string study) (placed-at skewer study) (placed-at gum study) (placed-at shelf-gap study)
    (has-property magnet graspable) (has-property paintbrush graspable) (has-property straw graspable) (has-property string graspable) (has-property skewer graspable) (has-property gum graspable)
    (in-gap cap shelf-gap) (out-of-reach cap)   ; "lost the cap ... in between your very tightly placed oak bookshelf and concrete wall"
    (has-property cap graspable) (has-property cap small) (has-property shelf-gap has-gap) (has-property skewer long) (has-property skewer thin) (has-property skewer sharp)
    (has-property string flexible) (has-property paintbrush soft) (has-property straw thin)
    (has-property gum rigid)             ; @stated "the chewing gum is hard and old, and not sticky enough"
    (has-property magnet magnetic)       ; @stated "a small magnet"
    (spears skewer)                      ; @hidden
  )
  (:goal (holding cap)))
