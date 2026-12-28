(define (problem stream-2171)
  (:domain everyday-oracle)
  (:objects trash-bag tent rope matches stick clothes - physobj
            near-bank far-bank - location)
  (:init
    (on-ground) (free left-hand) (free right-hand) (actor-at near-bank)
    (placed-at trash-bag near-bank) (placed-at tent near-bank) (placed-at rope near-bank) (placed-at matches near-bank) (placed-at stick near-bank) (placed-at clothes near-bank)
    (has-property trash-bag graspable) (has-property tent graspable) (has-property rope graspable) (has-property matches graspable) (has-property stick graspable) (has-property clothes graspable)
    (has-property trash-bag waterproof) (has-property trash-bag large) (has-property rope flexible) (has-property rope long) (has-property stick long) (has-property stick sharp)
    (has-property trash-bag short)       ; @stated "wider than the length of the large industrial-sized trash bag"
    (has-property tent small)            ; @stated "a dome-shaped tent which packs into a small carry case"
    (waders trash-bag) (belt rope) (dry-wear clothes) (far far-bank)   ; @hidden
  )
  (:goal (and (actor-at far-bank) (not (in-state clothes broken)))))
