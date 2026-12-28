(define (problem giraffe-1860)
  (:domain everyday-agent)
  (:objects rope bucket plank hoop bamboo ball vegetables ladder - physobj
            zoo - location
            giraffe-fed - goal)
  (:init
    (on-ground) (free left-hand) (free right-hand) (actor-at zoo)
    (placed-at rope zoo) (placed-at bucket zoo) (placed-at plank zoo) (placed-at hoop zoo) (placed-at bamboo zoo) (placed-at ball zoo) (placed-at vegetables zoo)
    (in-state ladder broken)             ; @stated "the sturdy ladder ... lay broken"
    (has-property bamboo weak)           ; @stated "an incredibly light bamboo stick that lacks robustness"
    (in-state ball broken)               ; @stated "a deflated soccer ball"
  )
  (:goal (achieved giraffe-fed)))
