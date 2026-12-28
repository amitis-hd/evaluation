(define (problem steam-1693)
  (:domain everyday-agent)
  (:objects pot-b foil grater lid colander whisk pot-a - physobj
            kitchen - location
            steam-ready - goal)
  (:init
    (on-ground) (free left-hand) (free right-hand) (actor-at kitchen)
    (placed-at pot-b kitchen) (placed-at foil kitchen) (placed-at grater kitchen) (placed-at lid kitchen) (placed-at colander kitchen) (placed-at whisk kitchen) (placed-at pot-a kitchen)
    (has-property colander wobbly)       ; @stated "a circular colander with irregular large holes making it unstable"
  )
  (:goal (achieved steam-ready)))
