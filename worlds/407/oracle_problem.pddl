(define (problem shirt-407)
  (:domain everyday-oracle)
  (:objects lotion pot pot-lid shoes towel toy-ball books shirt - physobj
            room - location
            wrinkle-gone - goal)
  (:init
    (on-ground) (free left-hand) (free right-hand) (actor-at room)
    (placed-at lotion room) (placed-at pot room) (placed-at pot-lid room) (placed-at shoes room) (placed-at towel room) (placed-at toy-ball room) (placed-at books room) (placed-at shirt room)
    (has-property lotion graspable) (has-property pot graspable) (has-property pot-lid graspable) (has-property shoes graspable) (has-property towel graspable) (has-property toy-ball graspable) (has-property books graspable) (has-property shirt graspable)
    (has-property books heavy) (has-property shirt flexible) (has-property towel absorbent) (has-property towel soft)
    (has-property pot container) (has-property lotion liquid) (has-property toy-ball soft)
    (flattens books shirt wrinkle-gone)   ; @hidden
  )
  (:goal (achieved wrinkle-gone)))
