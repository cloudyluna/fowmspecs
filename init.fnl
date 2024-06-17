(fn f-field-aux [xs separator]
  (let [result (accumulate [acc "" _ x (ipairs xs)]
                 (.. acc x separator))]
    (result:sub 1 -2)))

(macro f-field [[name separator] & rest]
  `(.. ,name "[" (f-field-aux ,rest ,separator) "]"))

(fn size [width height]
  (f-field ["size" ","] width height))

(fn label [x y text]
  (f-field ["label" ","] x y text))

(fn position [x y]
  (f-field ["position" ","] x y))

(fn anchor [x y]
  (f-field ["anchor" ","] x y))

(lambda get-version [?version]
  (let [default-version 4
        valid-versions [3 default-version]]
    (var res1 default-version)
    (each [_ vver (ipairs valid-versions)]
      (when (= vver (or ?version default-version))
          (set res1 vver)))
    res1))

(lambda formspec-version [?version]
  "Support only 3 or 4. Defaults to 4 if nil or invalid version."
  (.. "formspec_version[" (get-version ?version) "]"))

(macro def-app-frame [[formspec-version size position anchor] & body]
  `(let [tokens# (do ,(unpack body))]
     [,formspec-version ,size ,position ,anchor tokens#]))


(var f (def-app-frame [(formspec-version)
                       (size 6 4.2)
                       (position 2 1)
                       (anchor 2 2)]
         (label 4 2 "yes!")))

(print (dump f))
