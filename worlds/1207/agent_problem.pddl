(define (problem umbrella-1207)
  (:domain everyday-agent)
  (:objects hanger straw toolbox chalk duct-tape string umbrella-pole - physobj
            patio - location
            umbrella-fixed - goal)
  (:init
    (on-ground) (free left-hand) (free right-hand) (actor-at patio)
    (placed-at hanger patio) (placed-at straw patio) (placed-at toolbox patio) (placed-at chalk patio) (placed-at duct-tape patio) (placed-at string patio) (placed-at umbrella-pole patio)
    (in-state umbrella-pole broken)      ; @stated "Your picnic umbrella is bent, making it unstable"
  )
  (:goal (achieved umbrella-fixed)))
