(macro f-field [[name separator] & rest]
  `(let [tokens# (do ,(unpack rest))]
     (.. ,name "[" tokens# "]")))

(fn size [width height]
  (.. "size[" width "," height "]"))

(fn label [x y text]
  (.. "label[" x "," y ";" text "]"))

(fn position [x y]
  (.. "position[" x "," y "]"))

(fn anchor [x y]
  (f-field ["anchor" ","]
           x "," y))


(macro def-app-frame [[size position anchor] & body]
  `(let [tokens# (do ,(unpack body))]
     ["formspec_version[4]" ,size ,position ,anchor tokens#]))


(def-app-frame [(size 6 4.2) "4" "2" "1"]
  (label 4 2 ""))
