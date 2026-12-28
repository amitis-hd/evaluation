(define (problem veg-1155)
  (:domain everyday-oracle)
  (:objects knife whisk grater spoon masher rolling-pin peeler fork vegetables - physobj
            kitchen - location
            veg-prepared - goal)
  (:init
    (on-ground) (free left-hand) (free right-hand) (actor-at kitchen)
    (placed-at knife kitchen) (placed-at whisk kitchen) (placed-at grater kitchen) (placed-at spoon kitchen) (placed-at masher kitchen) (placed-at rolling-pin kitchen) (placed-at peeler kitchen) (placed-at fork kitchen) (placed-at vegetables kitchen)
    (has-property knife graspable) (has-property whisk graspable) (has-property grater graspable) (has-property spoon graspable) (has-property masher graspable) (has-property rolling-pin graspable) (has-property peeler graspable) (has-property fork graspable) (has-property vegetables graspable)
    (has-property grater sharp) (has-property grater metal) (has-property peeler sharp) (has-property rolling-pin rigid) (has-property fork metal)
    (has-property vegetables rigid)      ; @stated "hard and large vegetables"
    (has-property vegetables large)      ; @stated "hard and large vegetables"
    (has-property knife blunt)           ; @stated "your knife is blunt"
    (cuts-up vegetables grater veg-prepared)   ; @hidden
    (cuts-up peeler vegetables veg-prepared)   ; @hidden
  )
  (:goal (achieved veg-prepared)))
