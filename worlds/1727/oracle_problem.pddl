(define (problem dips-1727)
  (:domain everyday-oracle)
  (:objects broomstick rope shower-rod yoga-blocks table-a table-b - physobj
            room - location
            dips-done - goal)
  (:init
    (on-ground) (free left-hand) (free right-hand) (actor-at room)
    (placed-at broomstick room) (placed-at rope room) (placed-at shower-rod room) (placed-at yoga-blocks room) (placed-at table-a room) (placed-at table-b room)
    (has-property broomstick graspable) (has-property rope graspable) (has-property shower-rod graspable) (has-property yoga-blocks graspable)
    (has-property table-a supports-weight) (has-property table-b supports-weight) (has-property shower-rod rigid) (has-property rope soft)
    (has-property broomstick large)      ; @stated "a broomstick that is very thick across"
    (has-property table-a stable)        ; @stated "two sturdy yet uneven tables"
    (has-property yoga-blocks fragile)   ; @stated "brittle yoga blocks"
    (bench table-a dips-done) (bench table-b dips-done)   ; @hidden
  )
  (:goal (achieved dips-done)))
