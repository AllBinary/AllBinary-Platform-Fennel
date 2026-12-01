;; 
;; AllBinary Open License Version 1
;; Copyright (c) 2022 AllBinary
;; 
;; By agreeing to this license you and any business entity you represent are
;; legally bound to the AllBinary Open License Version 1 legal agreement.
;; 
;; You may obtain the AllBinary Open License Version 1 legal agreement from
;; AllBinary or the root directory of AllBinary's AllBinary Platform repository.
;; 
;; Created By: Travis Berthelot
;; 
;; Generated Code Do Not Modify
;; package javax.microedition.lcdui
(var ChoiceGroupImageFactory {})
(tset package.loaded "javax.microedition.lcdui.ChoiceGroupImageFactory" ChoiceGroupImageFactory)
(require "java.lang.String")
(fn java_lazy [name]
  (setmetatable {} {"__jmodule" name "__index" (fn [_ key]
      (. (require name) key)) "__newindex" (fn [_ key value]
      (tset (require name) key value))}))
(fn java_real [class]
  (var metatable (and (= (type class) "table") (getmetatable class)))
  (if (and metatable (rawget metatable "__jmodule"))
    (do
      (require metatable.__jmodule))
    (do
      class)))
(var MIDPUtil (java_lazy "org.allbinary.MIDPUtil"))
(var Image (java_lazy "javax.microedition.lcdui.Image"))
(fn java_idiv [a b]
  (var q (/ a b))
  (if (< q 0)
    (do
      (math.ceil q))
    (do
      (math.floor q))))
(fn java_int [value]
  (if (= (type value) "string")
    (do
      (var (ok code) (pcall utf8.codepoint value))
      (if (and ok (not= code nil))
        (do
          code)
        (do
          (or (string.byte value) 0))))
    (do
      (if (< value 0)
        (do
          (math.tointeger (math.ceil value)))
        (do
          (math.tointeger (math.floor value)))))))
(set ChoiceGroupImageFactory.__index ChoiceGroupImageFactory)
(set ChoiceGroupImageFactory.className "ChoiceGroupImageFactory")
(set ChoiceGroupImageFactory.javaClassName "javax.microedition.lcdui.ChoiceGroupImageFactory")
(fn ChoiceGroupImageFactory._init_fields [self]
  (set self.multiOff {"jt" "B" 1 (- 119) 2 80 3 78 4 71 5 13 6 10 7 26 8 10 9 0 10 0 11 0 12 13 13 73 14 72 15 68 16 82 17 0 18 0 19 0 20 10 21 0 22 0 23 0 24 11 25 2 26 3 27 0 28 0 29 0 30 59 31 0 32 (- 12) 33 (- 117) 34 0 35 0 36 0 37 6 38 80 39 76 40 84 41 69 42 (- 1) 43 (- 1) 44 (- 1) 45 (- 69) 46 (- 69) 47 (- 69) 48 (- 57) 49 75 50 (- 33) 51 (- 8) 52 0 53 0 54 0 55 30 56 73 57 68 58 65 59 84 60 120 61 (- 38) 62 99 63 96 64 96 65 96 66 96 67 12 68 101 69 (- 8) 70 (- 51) 71 (- 32) 72 (- 64) 73 32 74 (- 64) 75 (- 60) 76 (- 64) 77 (- 64) 78 (- 128) 79 11 80 51 81 (- 122) 82 50 83 (- 4) 84 6 85 0 86 63 87 116 88 3 89 1 90 53 91 (- 108) 92 39 93 (- 26) 94 0 95 0 96 0 97 0 98 73 99 69 100 78 101 68 102 (- 82) 103 66 104 96 105 (- 126)})
  (set self.multiOn {"jt" "B" 1 (- 119) 2 80 3 78 4 71 5 13 6 10 7 26 8 10 9 0 10 0 11 0 12 13 13 73 14 72 15 68 16 82 17 0 18 0 19 0 20 10 21 0 22 0 23 0 24 11 25 2 26 3 27 0 28 0 29 0 30 59 31 0 32 (- 12) 33 (- 117) 34 0 35 0 36 0 37 12 38 80 39 76 40 84 41 69 42 (- 1) 43 (- 1) 44 (- 1) 45 (- 69) 46 (- 69) 47 (- 69) 48 106 49 106 50 106 51 2 52 2 53 2 54 106 55 (- 103) 56 14 57 (- 47) 58 0 59 0 60 0 61 53 62 73 63 68 64 65 65 84 66 120 67 (- 38) 68 99 69 96 70 96 71 124 72 (- 64) 73 (- 16) 74 (- 1) 75 (- 77) 76 3 77 (- 45) 78 65 79 (- 111) 80 15 81 76 82 12 83 108 84 12 85 76 86 12 87 (- 4) 88 12 89 76 90 12 91 18 92 12 93 76 94 (- 68) 95 127 96 24 97 (- 104) 98 126 99 45 100 96 101 96 102 (- 7) 103 (- 11) 104 (- 109) 105 (- 127) 106 (- 23) 107 (- 65) 108 3 109 3 110 (- 29) 111 127 112 (- 122) 113 (- 113) 114 0 115 5 116 37 117 12 118 (- 34) 119 1 120 (- 99) 121 (- 83) 122 100 123 0 124 0 125 0 126 0 127 73 128 69 129 78 130 68 131 (- 82) 132 66 133 96 134 (- 126)})
  (set self.radioOff {"jt" "B" 1 (- 119) 2 80 3 78 4 71 5 13 6 10 7 26 8 10 9 0 10 0 11 0 12 13 13 73 14 72 15 68 16 82 17 0 18 0 19 0 20 11 21 0 22 0 23 0 24 11 25 2 26 3 27 0 28 0 29 0 30 (- 44) 31 (- 62) 32 (- 97) 33 (- 75) 34 0 35 0 36 0 37 9 38 80 39 76 40 84 41 69 42 (- 1) 43 (- 1) 44 (- 1) 45 (- 69) 46 (- 69) 47 (- 69) 48 106 49 106 50 106 51 (- 44) 52 13 53 (- 1) 54 (- 24) 55 0 56 0 57 0 58 42 59 73 60 68 61 65 62 84 63 120 64 (- 38) 65 99 66 96 67 90 68 (- 59) 69 (- 64) 70 32 71 (- 63) 72 48 73 (- 127) 74 65 75 (- 127) 76 65 77 (- 127) 78 41 79 (- 127) 80 (- 31) 81 5 82 19 83 3 84 3 85 3 86 50 87 102 88 80 89 96 90 80 91 96 92 (- 6) 93 (- 63) 94 80 95 (- 64) 96 (- 64) 97 (- 76) 98 (- 118) 99 1 100 0 101 113 102 24 103 5 104 61 105 73 106 (- 68) 107 (- 100) 108 98 109 0 110 0 111 0 112 0 113 73 114 69 115 78 116 68 117 (- 82) 118 66 119 96 120 (- 126)})
  (set self.radioOn {"jt" "B" 1 (- 119) 2 80 3 78 4 71 5 13 6 10 7 26 8 10 9 0 10 0 11 0 12 13 13 73 14 72 15 68 16 82 17 0 18 0 19 0 20 11 21 0 22 0 23 0 24 11 25 2 26 3 27 0 28 0 29 0 30 (- 44) 31 (- 62) 32 (- 97) 33 (- 75) 34 0 35 0 36 0 37 12 38 80 39 76 40 84 41 69 42 (- 1) 43 (- 1) 44 (- 1) 45 (- 69) 46 (- 69) 47 (- 69) 48 106 49 106 50 106 51 2 52 2 53 2 54 106 55 (- 103) 56 14 57 (- 47) 58 0 59 0 60 0 61 50 62 73 63 68 64 65 65 84 66 120 67 (- 38) 68 5 69 (- 63) 70 65 71 13 72 0 73 32 74 12 75 4 76 (- 63) 77 (- 19) 78 (- 11) 79 (- 117) 80 1 81 18 82 68 83 (- 100) 84 10 85 52 86 19 87 94 88 72 89 64 90 17 91 101 92 (- 122) 93 44 94 (- 44) 95 (- 29) 96 98 97 (- 52) 98 89 99 77 100 (- 102) 101 40 102 2 103 85 104 (- 95) 105 (- 73) 106 (- 63) 107 (- 104) 108 (- 63) 109 37 110 (- 117) 111 15 112 (- 40) 113 119 114 10 115 41 116 78 117 26 118 (- 79) 119 59 120 0 121 0 122 0 123 0 124 73 125 69 126 78 127 68 128 (- 82) 129 66 130 96 131 (- 126)})
  (set self.midpUtil (MIDPUtil.getInstance))
  (set self.imgMultiOffO (self.midpUtil:createImageFromByteArray self.multiOff 0 (or self.multiOff.n (length self.multiOff))))
  (set self.imgMultiOnO (self.midpUtil:createImageFromByteArray self.multiOn 0 (or self.multiOn.n (length self.multiOn))))
  (set self.imgRadioOffO (self.midpUtil:createImageFromByteArray self.radioOff 0 (or self.radioOff.n (length self.radioOff))))
  (set self.imgRadioOnO (self.midpUtil:createImageFromByteArray self.radioOn 0 (or self.radioOn.n (length self.radioOn))))
  (set self.imgMultiOff self.imgMultiOffO)
  (set self.imgMultiOn self.imgMultiOnO)
  (set self.imgRadioOff self.imgRadioOffO)
  (set self.imgRadioOn self.imgRadioOnO)
  (set self.imageArray [self.imgMultiOff self.imgMultiOn self.imgRadioOff self.imgRadioOn]))
(fn ChoiceGroupImageFactory._jinit [self]
  (ChoiceGroupImageFactory._init_fields self)
  self)
(fn ChoiceGroupImageFactory.new []
  (ChoiceGroupImageFactory._jinit (setmetatable {} ChoiceGroupImageFactory)))
(fn ChoiceGroupImageFactory.getInstance []
  ChoiceGroupImageFactory.instance_f)
(fn ChoiceGroupImageFactory.getImageArray [self]
  self.imageArray)
(fn ChoiceGroupImageFactory.init [self imageArray]
  (set self.imgMultiOff (. imageArray 1))
  (tset self.imageArray 1 self.imgMultiOff)
  (set self.imgMultiOn (. imageArray 2))
  (tset self.imageArray 2 self.imgMultiOn)
  (set self.imgRadioOff (. imageArray 3))
  (tset self.imageArray 3 self.imgRadioOff)
  (set self.imgRadioOn (. imageArray 4))
  (tset self.imageArray 4 self.imgRadioOn))
(set ChoiceGroupImageFactory.instance_f (ChoiceGroupImageFactory.new))
ChoiceGroupImageFactory

