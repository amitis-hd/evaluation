(define (problem fire-1156)
  (:domain everyday-agent)
  (:objects wooden-spoon fork tin-can newspaper glasses paper-bag char-cloth twigs - physobj
            camp - location
            fire-lit - goal)
  (:init
    (on-ground) (free left-hand) (free right-hand) (actor-at camp)
    (placed-at wooden-spoon camp) (placed-at fork camp) (placed-at tin-can camp) (placed-at newspaper camp) (placed-at glasses camp) (placed-at paper-bag camp) (placed-at char-cloth camp) (placed-at twigs camp)
  )
  (:goal (achieved fire-lit)))
