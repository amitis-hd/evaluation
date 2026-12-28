(define (problem toolbox-860)
  (:domain everyday-agent)
  (:objects blanket duct-tape bat-a bat-b leash bungee-cords umbrella wet-wipes toolbox - physobj
            garage workbench - location)
  (:init
    (on-ground) (free left-hand) (free right-hand) (actor-at garage)
    (placed-at blanket garage) (placed-at duct-tape garage) (placed-at bat-a garage) (placed-at bat-b garage) (placed-at leash garage) (placed-at bungee-cords garage) (placed-at umbrella garage) (placed-at wet-wipes garage) (placed-at toolbox garage)
    (has-property toolbox heavy)         ; @stated "a heavy toolbox"
    (in-state toolbox broken)            ; @stated "the handle is broken"
  )
  (:goal (placed-at toolbox workbench)))
