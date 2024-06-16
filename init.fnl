(fn aux-f [xs separator]
  (let [result (accumulate [acc "" _ x (ipairs xs)]
                 (.. acc x separator))]
    (result:sub 1 -2)))

(macro f-field [[name separator] & rest]
  `(.. ,name "[" (aux-f ,rest ,separator) "]"))

(fn size [width height]
  (f-field ["size" ","] width height))

(fn label [x y text]
  (.. "label[" x "," y ";" text "]"))

(fn position [x y]
  (f-field ["position" ","] x y))

(fn anchor [x y]
  (f-field ["anchor" ","] x y))


(macro def-app-frame [[size position anchor] & body]
  `(let [tokens# (do ,(unpack body))]
     ["formspec_version[4]" ,size ,position ,anchor tokens#]))


(var f (def-app-frame [(size 6 4.2) (position 2 1) (anchor 2 2)]
  (label 4 2 "yes!")))
