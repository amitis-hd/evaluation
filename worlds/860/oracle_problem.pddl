(define (problem toolbox-860)
  (:domain everyday-oracle)
  (:objects blanket duct-tape bat-a bat-b leash bungee-cords umbrella wet-wipes toolbox - physobj
            garage workbench - location)
  (:init
    (on-ground) (free left-hand) (free right-hand) (actor-at garage)
    (placed-at blanket garage) (placed-at duct-tape garage) (placed-at bat-a garage) (placed-at bat-b garage) (placed-at leash garage) (placed-at bungee-cords garage) (placed-at umbrella garage) (placed-at wet-wipes garage) (placed-at toolbox garage)
    (has-property blanket graspable) (has-property duct-tape graspable) (has-property bat-a graspable) (has-property bat-b graspable) (has-property leash graspable) (has-property bungee-cords graspable) (has-property umbrella graspable) (has-property wet-wipes graspable)
    (has-property blanket flexible) (has-property blanket large) (has-property duct-tape sticky) (has-property bat-a rigid) (has-property bat-b rigid)
    (has-property leash flexible) (has-property leash long) (has-property bungee-cords flexible) (has-property bungee-cords long) (has-property umbrella long)
    (has-property toolbox heavy)         ; @stated "a heavy toolbox"
    (in-state toolbox broken)            ; @stated "the handle is broken"
    (drags blanket toolbox)              ; @hidden
    (drags bungee-cords toolbox)         ; @hidden
  )
  (:goal (placed-at toolbox workbench)))
