(fn f-field-aux [xs separator]
  (let [result (accumulate [acc "" _ x (ipairs xs)]
                 (.. acc x separator))]
    (result:sub 1 -2)))

(macro f-field [[name separator] & rest]
  `(.. ,name "[" (f-field-aux ,rest ,separator) "]"))

(fn size [width height]
  (f-field ["size" ","] width height))

(fn label-unesc [x y text]
  (.. "label[" x "," y ";" text "]"))

(fn label [x y text]
  (label-unesc x y (minetest.formspec_escape text)))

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

(lambda field [{:x x :y y :w w :h h :name name :label lbl :default default}]
  (.. "field[" x "," y ";" w "," h ";" name ";" lbl ";" default "]"))

(lambda button [{:x x :y y :w w :h h :name name :label lbl}]
  (.. "button[" x "," y ";" w "," h ";" name ";" lbl "]"))

(macro def-app-frame [{:name name
                       :version version
                       :size ?size
                       :position ?pos
                       :anchor ?anchor}
                      & fields]
  `(let [formspec#
          [(formspec-version ,version)
           (or ,?size (size 0 0))
           (or ,?pos (position 0 0))
           (or ,?anchor (anchor 0 0))

           ,(unpack fields)
           ]]
     formspec#))

(->> (def-app-frame {:name 'fowmspec
                     :size (size 6 3.476)}
       (label 4 2 "yes!")
       (label 2 2 "woohoo!")
       (field {:x 0.375 :y 1.25
               :w 5.25 :h 0.8
               :name "number" :label "Number"
               :default 0})
       (button {:x 1.5 :y 2.3
                :w 3 :h 0.8
                :name "guess" :label "Guess"}))
     
     (dump)
     (print))
