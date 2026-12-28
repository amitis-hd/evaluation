(define (problem veg-1155)
  (:domain everyday-agent)
  (:objects knife whisk grater spoon masher rolling-pin peeler fork vegetables - physobj
            kitchen - location
            veg-prepared - goal)
  (:init
    (on-ground) (free left-hand) (free right-hand) (actor-at kitchen)
    (placed-at knife kitchen) (placed-at whisk kitchen) (placed-at grater kitchen) (placed-at spoon kitchen) (placed-at masher kitchen) (placed-at rolling-pin kitchen) (placed-at peeler kitchen) (placed-at fork kitchen) (placed-at vegetables kitchen)
    (has-property vegetables rigid)      ; @stated "hard and large vegetables"
    (has-property vegetables large)      ; @stated "hard and large vegetables"
    (has-property knife blunt)           ; @stated "your knife is blunt"
  )
  (:goal (achieved veg-prepared)))
