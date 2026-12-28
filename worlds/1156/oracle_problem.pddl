(define (problem fire-1156)
  (:domain everyday-oracle)
  (:objects wooden-spoon fork tin-can newspaper glasses paper-bag char-cloth twigs - physobj
            camp - location
            fire-lit - goal)
  (:init
    (on-ground) (free left-hand) (free right-hand) (actor-at camp)
    (placed-at wooden-spoon camp) (placed-at fork camp) (placed-at tin-can camp) (placed-at newspaper camp) (placed-at glasses camp) (placed-at paper-bag camp) (placed-at char-cloth camp) (placed-at twigs camp)
    (has-property wooden-spoon graspable) (has-property fork graspable) (has-property tin-can graspable) (has-property newspaper graspable) (has-property glasses graspable) (has-property paper-bag graspable) (has-property char-cloth graspable)
    (has-property newspaper flexible) (has-property paper-bag flexible) (has-property glasses fragile) (has-property tin-can container) (has-property fork metal)
    (has-property wooden-spoon long) (has-property twigs rigid)
    (spindle wooden-spoon)               ; @hidden
    (catches-ember char-cloth)           ; @hidden
    (fire-board twigs fire-lit)          ; @hidden
  )
  (:goal (achieved fire-lit)))
