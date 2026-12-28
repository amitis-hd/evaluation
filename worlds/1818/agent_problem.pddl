(define (problem anchor-1818)
  (:domain everyday-agent)
  (:objects cooler towel sunglasses rope pot stones - physobj
            boat - location
            anchored - goal)
  (:init
    (on-ground) (free left-hand) (free right-hand) (actor-at boat)
    (placed-at cooler boat) (placed-at towel boat) (placed-at sunglasses boat) (placed-at rope boat) (placed-at pot boat) (placed-at stones boat)
    (has-property rope short)            ; @stated "an 8ft nylon rope ... The distance from the boat to the water bed is about 12ft"
    (in-state pot broken)                ; @stated "a heavy iron pot with several small holes at the base"
  )
  (:goal (achieved anchored)))
