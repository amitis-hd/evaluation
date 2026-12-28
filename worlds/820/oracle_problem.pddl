(define (problem spoon-820)
  (:domain everyday-oracle)
  (:objects knife tin-can wire duct-tape soup - physobj
            camp - location
            spoon-made - goal)
  (:init
    (on-ground) (free left-hand) (free right-hand) (actor-at camp)
    (placed-at knife camp) (placed-at tin-can camp) (placed-at wire camp) (placed-at duct-tape camp) (placed-at soup camp)
    (has-property knife graspable) (has-property tin-can graspable) (has-property wire graspable) (has-property duct-tape graspable)
    (has-property tin-can container) (has-property tin-can metal) (has-property wire flexible) (has-property wire long) (has-property wire metal)
    (has-property duct-tape sticky) (has-property soup liquid) (has-property soup hot)
    (has-property knife blunt)           ; @stated "The Swiss army knife is blunt"
    (forms-spoon duct-tape wire spoon-made)   ; @hidden
  )
  (:goal (achieved spoon-made)))
