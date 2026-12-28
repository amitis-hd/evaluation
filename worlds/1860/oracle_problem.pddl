(define (problem giraffe-1860)
  (:domain everyday-oracle)
  (:objects rope bucket plank hoop bamboo ball vegetables ladder - physobj
            zoo - location
            giraffe-fed - goal)
  (:init
    (on-ground) (free left-hand) (free right-hand) (actor-at zoo)
    (placed-at rope zoo) (placed-at bucket zoo) (placed-at plank zoo) (placed-at hoop zoo) (placed-at bamboo zoo) (placed-at ball zoo) (placed-at vegetables zoo)
    (has-property rope graspable) (has-property bucket graspable) (has-property plank graspable) (has-property hoop graspable) (has-property bamboo graspable) (has-property ball graspable) (has-property vegetables graspable)
    (has-property rope flexible) (has-property rope long) (has-property bucket container) (has-property bucket metal) (has-property plank long) (has-property plank rigid)
    (in-state ladder broken)             ; @stated "the sturdy ladder ... lay broken"
    (has-property bamboo weak)           ; @stated "an incredibly light bamboo stick that lacks robustness"
    (in-state ball broken)               ; @stated "a deflated soccer ball"
    (feeder-pole plank) (feeder bucket) (fodder vegetables) (feed-goal giraffe-fed)   ; @hidden
  )
  (:goal (achieved giraffe-fed)))
