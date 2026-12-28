(define (problem umbrella-1207)
  (:domain everyday-oracle)
  (:objects hanger straw toolbox chalk duct-tape string umbrella-pole - physobj
            patio - location
            umbrella-fixed - goal)
  (:init
    (on-ground) (free left-hand) (free right-hand) (actor-at patio)
    (placed-at hanger patio) (placed-at straw patio) (placed-at toolbox patio) (placed-at chalk patio) (placed-at duct-tape patio) (placed-at string patio) (placed-at umbrella-pole patio)
    (has-property hanger graspable) (has-property straw graspable) (has-property toolbox graspable) (has-property chalk graspable) (has-property duct-tape graspable) (has-property string graspable)
    (has-property hanger metal) (has-property duct-tape sticky) (has-property string flexible) (has-property string long) (has-property toolbox container)
    (has-property straw thin)
    (in-state umbrella-pole broken)      ; @stated "Your picnic umbrella is bent, making it unstable"
    (splints hanger umbrella-pole umbrella-fixed)   ; @hidden
  )
  (:goal (achieved umbrella-fixed)))
