(define (problem dips-1727)
  (:domain everyday-agent)
  (:objects broomstick rope shower-rod yoga-blocks table-a table-b - physobj
            room - location
            dips-done - goal)
  (:init
    (on-ground) (free left-hand) (free right-hand) (actor-at room)
    (placed-at broomstick room) (placed-at rope room) (placed-at shower-rod room) (placed-at yoga-blocks room) (placed-at table-a room) (placed-at table-b room)
    (has-property broomstick large)      ; @stated "a broomstick that is very thick across"
    (has-property table-a stable)        ; @stated "two sturdy yet uneven tables"
    (has-property yoga-blocks fragile)   ; @stated "brittle yoga blocks"
  )
  (:goal (achieved dips-done)))
