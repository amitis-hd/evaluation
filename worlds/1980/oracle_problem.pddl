(define (problem closet-1980)
  (:domain everyday-oracle)
  (:objects bandana tie string box binder-clips tubes accessories closet - physobj
            bedroom - location
            accessories-stored - goal)
  (:init
    (on-ground) (free left-hand) (free right-hand) (actor-at bedroom)
    (placed-at bandana bedroom) (placed-at tie bedroom) (placed-at string bedroom) (placed-at box bedroom) (placed-at binder-clips bedroom) (placed-at tubes bedroom) (placed-at accessories bedroom) (placed-at closet bedroom)
    (has-property bandana graspable) (has-property tie graspable) (has-property string graspable) (has-property box graspable) (has-property binder-clips graspable) (has-property tubes graspable) (has-property accessories graspable)
    (has-property string flexible) (has-property string long) (has-property binder-clips metal) (has-property box container) (has-property accessories soft)
    (has-property box small)             ; @stated "a small cardboard box"
    (has-property tubes thin)            ; @stated "the postal mailing tubes are too narrow in diameter to fit the winter hats"
    (line string) (clip binder-clips) (store-goal closet accessories-stored) (stores accessories)   ; @hidden
  )
  (:goal (achieved accessories-stored)))
