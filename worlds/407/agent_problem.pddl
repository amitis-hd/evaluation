(define (problem shirt-407)
  (:domain everyday-agent)
  (:objects lotion pot pot-lid shoes towel toy-ball books shirt - physobj
            room - location
            wrinkle-gone - goal)
  (:init
    (on-ground) (free left-hand) (free right-hand) (actor-at room)
    (placed-at lotion room) (placed-at pot room) (placed-at pot-lid room) (placed-at shoes room) (placed-at towel room) (placed-at toy-ball room) (placed-at books room) (placed-at shirt room)
  )
  (:goal (achieved wrinkle-gone)))
