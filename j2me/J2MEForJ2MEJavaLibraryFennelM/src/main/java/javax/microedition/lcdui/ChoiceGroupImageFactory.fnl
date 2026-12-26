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
  (var module nil)
  (setmetatable {} {"__jmodule" name "__index" (fn [_ key]
      (set module (or module (require name)))
      (. module key)) "__newindex" (fn [_ key value]
      (set module (or module (require name)))
      (tset module key value))}))
(fn java_real [class]
  (var metatable (and (= (type class) "table") (getmetatable class)))
  (if (and metatable (rawget metatable "__jmodule"))
    (do
      (require metatable.__jmodule))
    (do
      class)))
(var MIDPUtil (java_lazy "org.allbinary.MIDPUtil"))
(var Image (java_lazy "javax.microedition.lcdui.Image"))
(var java_fmod math.fmod)
(fn java_div_zero []
  (error ((. (require "java.lang.ArithmeticException") "new") "/ by zero") 0)
  (values))
(fn java_idiv [a b]
  (if (= b 0)
    (do
      (java_div_zero)))
  (var q (// a b))
  (if (and (< q 0) (not= (* q b) a))
    (do
      (set q (+ q 1))))
  (if (= q 0x80000000)
    (do
      (- 0x80000000))
    (do
      (bor q 0))))
(fn java_ldiv [a b]
  (if (= b 0)
    (do
      (java_div_zero)))
  (var q (// a b))
  (if (and (< q 0) (not= (* q b) a))
    (do
      (set q (+ q 1))))
  (bor q 0))
(fn java_irem [a b]
  (if (= b 0)
    (do
      (java_div_zero)))
  (java_fmod a b))
(fn java_div [a b]
  (if (and (= (math.type a) "integer") (= (math.type b) "integer"))
    (do
      (if (= b 0)
        (do
          (java_div_zero)))
      (var q (// a b))
      (if (and (< q 0) (not= (* q b) a))
        (do
          (set q (+ q 1))))
      q)
    (do
      (/ a b))))
(fn java_rem [a b]
  (if (and (and (= b 0) (= (math.type a) "integer")) (= (math.type b) "integer"))
    (do
      (java_div_zero)))
  (java_fmod a b))
(fn java_lsar [a n]
  (var n n)
  (set n (band n 63))
  (if (= n 63)
    (do
      (if (< a 0)
        (do
          (- 1))
        (do
          0)))
    (do
      (// a (lshift 1 n)))))
(fn java_int [value]
  (if (= (math.type value) "integer")
    (do
      (- (band (+ value 0x80000000) 0xFFFFFFFF) 0x80000000))
    (do
      (if (= (type value) "string")
        (do
          (var (ok code) (pcall utf8.codepoint value))
          (if (and ok (not= code nil))
            (do
              code)
            (do
              (or (string.byte value) 0))))
        (do
          (if (not= value value)
            (do
              0)
            (do
              (if (>= value 2147483647)
                (do
                  2147483647)
                (do
                  (if (<= value (- 2147483648))
                    (do
                      (- 2147483648))
                    (do
                      (if (< value 0)
                        (do
                          (bor (- (// (- value) 1)) 0))
                        (do
                          (bor (// value 1) 0))))))))))))))
(fn java_long [value]
  (if (= (math.type value) "integer")
    (do
      value)
    (do
      (if (= (type value) "string")
        (do
          (java_int value))
        (do
          (if (not= value value)
            (do
              0)
            (do
              (if (>= value (lua nil "9.2233720368547758e18"))
                (do
                  math.maxinteger)
                (do
                  (if (<= value (- (lua nil "9.2233720368547758e18")))
                    (do
                      math.mininteger)
                    (do
                      (if (< value 0)
                        (do
                          (bor (- (// (- value) 1)) 0))
                        (do
                          (bor (// value 1) 0))))))))))))))
(set ChoiceGroupImageFactory.__index ChoiceGroupImageFactory)
(set ChoiceGroupImageFactory.className "ChoiceGroupImageFactory")
(set ChoiceGroupImageFactory.javaClassName "javax.microedition.lcdui.ChoiceGroupImageFactory")
(fn ChoiceGroupImageFactory._init_fields [self]
  (set self.multiOff {"jt" "B" 1 (- (band (+ (- 119) 0x80) 0xFF) 0x80) 2 80 3 78 4 71 5 13 6 10 7 26 8 10 9 0 10 0 11 0 12 13 13 73 14 72 15 68 16 82 17 0 18 0 19 0 20 10 21 0 22 0 23 0 24 11 25 2 26 3 27 0 28 0 29 0 30 59 31 0 32 (- (band (+ (- 12) 0x80) 0xFF) 0x80) 33 (- (band (+ (- 117) 0x80) 0xFF) 0x80) 34 0 35 0 36 0 37 6 38 80 39 76 40 84 41 69 42 (- (band (+ (- 1) 0x80) 0xFF) 0x80) 43 (- (band (+ (- 1) 0x80) 0xFF) 0x80) 44 (- (band (+ (- 1) 0x80) 0xFF) 0x80) 45 (- (band (+ (- 69) 0x80) 0xFF) 0x80) 46 (- (band (+ (- 69) 0x80) 0xFF) 0x80) 47 (- (band (+ (- 69) 0x80) 0xFF) 0x80) 48 (- (band (+ (- 57) 0x80) 0xFF) 0x80) 49 75 50 (- (band (+ (- 33) 0x80) 0xFF) 0x80) 51 (- (band (+ (- 8) 0x80) 0xFF) 0x80) 52 0 53 0 54 0 55 30 56 73 57 68 58 65 59 84 60 120 61 (- (band (+ (- 38) 0x80) 0xFF) 0x80) 62 99 63 96 64 96 65 96 66 96 67 12 68 101 69 (- (band (+ (- 8) 0x80) 0xFF) 0x80) 70 (- (band (+ (- 51) 0x80) 0xFF) 0x80) 71 (- (band (+ (- 32) 0x80) 0xFF) 0x80) 72 (- (band (+ (- 64) 0x80) 0xFF) 0x80) 73 32 74 (- (band (+ (- 64) 0x80) 0xFF) 0x80) 75 (- (band (+ (- 60) 0x80) 0xFF) 0x80) 76 (- (band (+ (- 64) 0x80) 0xFF) 0x80) 77 (- (band (+ (- 64) 0x80) 0xFF) 0x80) 78 (- (band (+ (- 128) 0x80) 0xFF) 0x80) 79 11 80 51 81 (- (band (+ (- 122) 0x80) 0xFF) 0x80) 82 50 83 (- (band (+ (- 4) 0x80) 0xFF) 0x80) 84 6 85 0 86 63 87 116 88 3 89 1 90 53 91 (- (band (+ (- 108) 0x80) 0xFF) 0x80) 92 39 93 (- (band (+ (- 26) 0x80) 0xFF) 0x80) 94 0 95 0 96 0 97 0 98 73 99 69 100 78 101 68 102 (- (band (+ (- 82) 0x80) 0xFF) 0x80) 103 66 104 96 105 (- (band (+ (- 126) 0x80) 0xFF) 0x80)})
  (set self.multiOn {"jt" "B" 1 (- (band (+ (- 119) 0x80) 0xFF) 0x80) 2 80 3 78 4 71 5 13 6 10 7 26 8 10 9 0 10 0 11 0 12 13 13 73 14 72 15 68 16 82 17 0 18 0 19 0 20 10 21 0 22 0 23 0 24 11 25 2 26 3 27 0 28 0 29 0 30 59 31 0 32 (- (band (+ (- 12) 0x80) 0xFF) 0x80) 33 (- (band (+ (- 117) 0x80) 0xFF) 0x80) 34 0 35 0 36 0 37 12 38 80 39 76 40 84 41 69 42 (- (band (+ (- 1) 0x80) 0xFF) 0x80) 43 (- (band (+ (- 1) 0x80) 0xFF) 0x80) 44 (- (band (+ (- 1) 0x80) 0xFF) 0x80) 45 (- (band (+ (- 69) 0x80) 0xFF) 0x80) 46 (- (band (+ (- 69) 0x80) 0xFF) 0x80) 47 (- (band (+ (- 69) 0x80) 0xFF) 0x80) 48 106 49 106 50 106 51 2 52 2 53 2 54 106 55 (- (band (+ (- 103) 0x80) 0xFF) 0x80) 56 14 57 (- (band (+ (- 47) 0x80) 0xFF) 0x80) 58 0 59 0 60 0 61 53 62 73 63 68 64 65 65 84 66 120 67 (- (band (+ (- 38) 0x80) 0xFF) 0x80) 68 99 69 96 70 96 71 124 72 (- (band (+ (- 64) 0x80) 0xFF) 0x80) 73 (- (band (+ (- 16) 0x80) 0xFF) 0x80) 74 (- (band (+ (- 1) 0x80) 0xFF) 0x80) 75 (- (band (+ (- 77) 0x80) 0xFF) 0x80) 76 3 77 (- (band (+ (- 45) 0x80) 0xFF) 0x80) 78 65 79 (- (band (+ (- 111) 0x80) 0xFF) 0x80) 80 15 81 76 82 12 83 108 84 12 85 76 86 12 87 (- (band (+ (- 4) 0x80) 0xFF) 0x80) 88 12 89 76 90 12 91 18 92 12 93 76 94 (- (band (+ (- 68) 0x80) 0xFF) 0x80) 95 127 96 24 97 (- (band (+ (- 104) 0x80) 0xFF) 0x80) 98 126 99 45 100 96 101 96 102 (- (band (+ (- 7) 0x80) 0xFF) 0x80) 103 (- (band (+ (- 11) 0x80) 0xFF) 0x80) 104 (- (band (+ (- 109) 0x80) 0xFF) 0x80) 105 (- (band (+ (- 127) 0x80) 0xFF) 0x80) 106 (- (band (+ (- 23) 0x80) 0xFF) 0x80) 107 (- (band (+ (- 65) 0x80) 0xFF) 0x80) 108 3 109 3 110 (- (band (+ (- 29) 0x80) 0xFF) 0x80) 111 127 112 (- (band (+ (- 122) 0x80) 0xFF) 0x80) 113 (- (band (+ (- 113) 0x80) 0xFF) 0x80) 114 0 115 5 116 37 117 12 118 (- (band (+ (- 34) 0x80) 0xFF) 0x80) 119 1 120 (- (band (+ (- 99) 0x80) 0xFF) 0x80) 121 (- (band (+ (- 83) 0x80) 0xFF) 0x80) 122 100 123 0 124 0 125 0 126 0 127 73 128 69 129 78 130 68 131 (- (band (+ (- 82) 0x80) 0xFF) 0x80) 132 66 133 96 134 (- (band (+ (- 126) 0x80) 0xFF) 0x80)})
  (set self.radioOff {"jt" "B" 1 (- (band (+ (- 119) 0x80) 0xFF) 0x80) 2 80 3 78 4 71 5 13 6 10 7 26 8 10 9 0 10 0 11 0 12 13 13 73 14 72 15 68 16 82 17 0 18 0 19 0 20 11 21 0 22 0 23 0 24 11 25 2 26 3 27 0 28 0 29 0 30 (- (band (+ (- 44) 0x80) 0xFF) 0x80) 31 (- (band (+ (- 62) 0x80) 0xFF) 0x80) 32 (- (band (+ (- 97) 0x80) 0xFF) 0x80) 33 (- (band (+ (- 75) 0x80) 0xFF) 0x80) 34 0 35 0 36 0 37 9 38 80 39 76 40 84 41 69 42 (- (band (+ (- 1) 0x80) 0xFF) 0x80) 43 (- (band (+ (- 1) 0x80) 0xFF) 0x80) 44 (- (band (+ (- 1) 0x80) 0xFF) 0x80) 45 (- (band (+ (- 69) 0x80) 0xFF) 0x80) 46 (- (band (+ (- 69) 0x80) 0xFF) 0x80) 47 (- (band (+ (- 69) 0x80) 0xFF) 0x80) 48 106 49 106 50 106 51 (- (band (+ (- 44) 0x80) 0xFF) 0x80) 52 13 53 (- (band (+ (- 1) 0x80) 0xFF) 0x80) 54 (- (band (+ (- 24) 0x80) 0xFF) 0x80) 55 0 56 0 57 0 58 42 59 73 60 68 61 65 62 84 63 120 64 (- (band (+ (- 38) 0x80) 0xFF) 0x80) 65 99 66 96 67 90 68 (- (band (+ (- 59) 0x80) 0xFF) 0x80) 69 (- (band (+ (- 64) 0x80) 0xFF) 0x80) 70 32 71 (- (band (+ (- 63) 0x80) 0xFF) 0x80) 72 48 73 (- (band (+ (- 127) 0x80) 0xFF) 0x80) 74 65 75 (- (band (+ (- 127) 0x80) 0xFF) 0x80) 76 65 77 (- (band (+ (- 127) 0x80) 0xFF) 0x80) 78 41 79 (- (band (+ (- 127) 0x80) 0xFF) 0x80) 80 (- (band (+ (- 31) 0x80) 0xFF) 0x80) 81 5 82 19 83 3 84 3 85 3 86 50 87 102 88 80 89 96 90 80 91 96 92 (- (band (+ (- 6) 0x80) 0xFF) 0x80) 93 (- (band (+ (- 63) 0x80) 0xFF) 0x80) 94 80 95 (- (band (+ (- 64) 0x80) 0xFF) 0x80) 96 (- (band (+ (- 64) 0x80) 0xFF) 0x80) 97 (- (band (+ (- 76) 0x80) 0xFF) 0x80) 98 (- (band (+ (- 118) 0x80) 0xFF) 0x80) 99 1 100 0 101 113 102 24 103 5 104 61 105 73 106 (- (band (+ (- 68) 0x80) 0xFF) 0x80) 107 (- (band (+ (- 100) 0x80) 0xFF) 0x80) 108 98 109 0 110 0 111 0 112 0 113 73 114 69 115 78 116 68 117 (- (band (+ (- 82) 0x80) 0xFF) 0x80) 118 66 119 96 120 (- (band (+ (- 126) 0x80) 0xFF) 0x80)})
  (set self.radioOn {"jt" "B" 1 (- (band (+ (- 119) 0x80) 0xFF) 0x80) 2 80 3 78 4 71 5 13 6 10 7 26 8 10 9 0 10 0 11 0 12 13 13 73 14 72 15 68 16 82 17 0 18 0 19 0 20 11 21 0 22 0 23 0 24 11 25 2 26 3 27 0 28 0 29 0 30 (- (band (+ (- 44) 0x80) 0xFF) 0x80) 31 (- (band (+ (- 62) 0x80) 0xFF) 0x80) 32 (- (band (+ (- 97) 0x80) 0xFF) 0x80) 33 (- (band (+ (- 75) 0x80) 0xFF) 0x80) 34 0 35 0 36 0 37 12 38 80 39 76 40 84 41 69 42 (- (band (+ (- 1) 0x80) 0xFF) 0x80) 43 (- (band (+ (- 1) 0x80) 0xFF) 0x80) 44 (- (band (+ (- 1) 0x80) 0xFF) 0x80) 45 (- (band (+ (- 69) 0x80) 0xFF) 0x80) 46 (- (band (+ (- 69) 0x80) 0xFF) 0x80) 47 (- (band (+ (- 69) 0x80) 0xFF) 0x80) 48 106 49 106 50 106 51 2 52 2 53 2 54 106 55 (- (band (+ (- 103) 0x80) 0xFF) 0x80) 56 14 57 (- (band (+ (- 47) 0x80) 0xFF) 0x80) 58 0 59 0 60 0 61 50 62 73 63 68 64 65 65 84 66 120 67 (- (band (+ (- 38) 0x80) 0xFF) 0x80) 68 5 69 (- (band (+ (- 63) 0x80) 0xFF) 0x80) 70 65 71 13 72 0 73 32 74 12 75 4 76 (- (band (+ (- 63) 0x80) 0xFF) 0x80) 77 (- (band (+ (- 19) 0x80) 0xFF) 0x80) 78 (- (band (+ (- 11) 0x80) 0xFF) 0x80) 79 (- (band (+ (- 117) 0x80) 0xFF) 0x80) 80 1 81 18 82 68 83 (- (band (+ (- 100) 0x80) 0xFF) 0x80) 84 10 85 52 86 19 87 94 88 72 89 64 90 17 91 101 92 (- (band (+ (- 122) 0x80) 0xFF) 0x80) 93 44 94 (- (band (+ (- 44) 0x80) 0xFF) 0x80) 95 (- (band (+ (- 29) 0x80) 0xFF) 0x80) 96 98 97 (- (band (+ (- 52) 0x80) 0xFF) 0x80) 98 89 99 77 100 (- (band (+ (- 102) 0x80) 0xFF) 0x80) 101 40 102 2 103 85 104 (- (band (+ (- 95) 0x80) 0xFF) 0x80) 105 (- (band (+ (- 73) 0x80) 0xFF) 0x80) 106 (- (band (+ (- 63) 0x80) 0xFF) 0x80) 107 (- (band (+ (- 104) 0x80) 0xFF) 0x80) 108 (- (band (+ (- 63) 0x80) 0xFF) 0x80) 109 37 110 (- (band (+ (- 117) 0x80) 0xFF) 0x80) 111 15 112 (- (band (+ (- 40) 0x80) 0xFF) 0x80) 113 119 114 10 115 41 116 78 117 26 118 (- (band (+ (- 79) 0x80) 0xFF) 0x80) 119 59 120 0 121 0 122 0 123 0 124 73 125 69 126 78 127 68 128 (- (band (+ (- 82) 0x80) 0xFF) 0x80) 129 66 130 96 131 (- (band (+ (- 126) 0x80) 0xFF) 0x80)})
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

