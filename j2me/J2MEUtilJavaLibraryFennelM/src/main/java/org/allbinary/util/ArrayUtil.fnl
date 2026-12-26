;; Generated Code Do Not Modify
;; package org.allbinary.util
(var ArrayUtil {})
(tset package.loaded "org.allbinary.util.ArrayUtil" ArrayUtil)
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
(var JsType (java_lazy "jsinterop.annotations.JsType"))
(var MathUtil (java_lazy "org.allbinary.logic.math.MathUtil"))
(var StringMaker (java_lazy "org.allbinary.logic.string.StringMaker"))
(var StringUtil (java_lazy "org.allbinary.logic.string.StringUtil"))
(var CommonSeps (java_lazy "org.allbinary.string.CommonSeps"))
(var JsMethod (java_lazy "jsinterop.annotations.JsMethod"))
(fn java_new_array [default size ...]
  (var array {"n" size})
  (if (> (select "#" ...) 0)
    (do
      (for [index 1 size]
        (tset array index (java_new_array default ...))))
    (do
      (for [index 1 size]
        (tset array index default))))
  array)
(fn java_typed_array [code array]
  (set array.jt code)
  array)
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
(set ArrayUtil.__index ArrayUtil)
(set ArrayUtil.className "ArrayUtil")
(set ArrayUtil.javaClassName "org.allbinary.util.ArrayUtil")
(fn ArrayUtil._init_fields [self]
  (set self.mathUtil_pArrayUtil (MathUtil.getInstance)))
(fn ArrayUtil._jinit [self]
  (ArrayUtil._init_fields self)
  self)
(fn ArrayUtil.new []
  (ArrayUtil._jinit (setmetatable {} ArrayUtil)))
(fn ArrayUtil.getInstance []
  ArrayUtil.instance_f)
(fn ArrayUtil.copyOf [self original newLength]
  (self:copyOfType original newLength ((. (require "allbinary_java") "get_class") original)))
(fn ArrayUtil.copyOfType [self original newLength newType]
  (var copy (java_new_array nil newLength))
  (table.move original (+ 0 1) (+ 0 (pick-values 1 (self.mathUtil_pArrayUtil:min (or original.n (length original)) newLength))) (+ 0 1) copy)
  copy)
(fn ArrayUtil.copyOfbyte [self original newLength]
  (var copy (java_typed_array "B" (java_new_array 0 newLength)))
  (table.move original (+ 0 1) (+ 0 (pick-values 1 (self.mathUtil_pArrayUtil:min (or original.n (length original)) newLength))) (+ 0 1) copy)
  copy)
(fn ArrayUtil.copyOfshort [self original newLength]
  (var copy (java_typed_array "S" (java_new_array 0 newLength)))
  (table.move original (+ 0 1) (+ 0 (pick-values 1 (self.mathUtil_pArrayUtil:min (or original.n (length original)) newLength))) (+ 0 1) copy)
  copy)
(fn ArrayUtil.copyOfint [self original newLength]
  (var copy (java_typed_array "I" (java_new_array 0 newLength)))
  (table.move original (+ 0 1) (+ 0 (pick-values 1 (self.mathUtil_pArrayUtil:min (or original.n (length original)) newLength))) (+ 0 1) copy)
  copy)
(fn ArrayUtil.copyOflong [self original newLength]
  (var copy (java_typed_array "J" (java_new_array 0 newLength)))
  (table.move original (+ 0 1) (+ 0 (pick-values 1 (self.mathUtil_pArrayUtil:min (or original.n (length original)) newLength))) (+ 0 1) copy)
  copy)
(fn ArrayUtil.copyOfchar [self original newLength]
  (var copy (java_new_array "\0" newLength))
  (table.move original (+ 0 1) (+ 0 (pick-values 1 (self.mathUtil_pArrayUtil:min (or original.n (length original)) newLength))) (+ 0 1) copy)
  copy)
(fn ArrayUtil.copyOffloat [self original newLength]
  (var copy (java_typed_array "F" (java_new_array 0.0 newLength)))
  (table.move original (+ 0 1) (+ 0 (pick-values 1 (self.mathUtil_pArrayUtil:min (or original.n (length original)) newLength))) (+ 0 1) copy)
  copy)
(fn ArrayUtil.copyOfdouble [self original newLength]
  (var copy (java_typed_array "D" (java_new_array 0.0 newLength)))
  (table.move original (+ 0 1) (+ 0 (pick-values 1 (self.mathUtil_pArrayUtil:min (or original.n (length original)) newLength))) (+ 0 1) copy)
  copy)
(fn ArrayUtil.copyOfboolean [self original newLength]
  (var copy (java_new_array false newLength))
  (table.move original (+ 0 1) (+ 0 (pick-values 1 (self.mathUtil_pArrayUtil:min (or original.n (length original)) newLength))) (+ 0 1) copy)
  copy)
(fn ArrayUtil.reverse [self intArray]
  (var length_jf (- (or intArray.n (length intArray)) 1))
  (var temp 0)
  (var size (java_idiv length_jf 2))
  (for [index 0 size]
    (set temp (. intArray (+ index 1)))
    (tset intArray (+ index 1) (. intArray (+ (- length_jf index) 1)))
    (tset intArray (+ (- length_jf index) 1) temp)))
(fn ArrayUtil.flip [self intArray width height]
  (var length_jf (- (band (+ (- height 1) 0x80000000) 0xFFFFFFFF) 0x80000000))
  (var temp 0)
  (var index 0)
  (var rowIndex 0)
  (for [y 0 (java_idiv length_jf 2)]
    (for [x 0 (- width 1)]
      (set rowIndex (- (band (+ (* (- length_jf y) width) 0x80000000) 0xFFFFFFFF) 0x80000000))
      (set index (- (band (+ (+ x (* y width)) 0x80000000) 0xFFFFFFFF) 0x80000000))
      (set temp (. intArray (+ index 1)))
      (tset intArray (+ index 1) (. intArray (+ (+ rowIndex x) 1)))
      (tset intArray (+ (+ rowIndex x) 1) temp))))
(fn ArrayUtil.toStringFromTwoDimensionaArray [self twoDimensionalIntArray]
  (var stringBuffer (StringMaker.new))
  (var commonSeps (CommonSeps.getInstance))
  (var endIndex (or twoDimensionalIntArray.n (length twoDimensionalIntArray)))
  (var endIndex2 (or (. (. twoDimensionalIntArray 1) "n") (length (. twoDimensionalIntArray 1))))
  (for [index 0 (- endIndex 1)]
    (stringBuffer:append commonSeps.BRACE_OPEN)
    (for [index2 0 (- endIndex2 1)]
      (stringBuffer:appendint (. (. twoDimensionalIntArray (+ index 1)) (+ index2 1)))
      (stringBuffer:append commonSeps.COMMA_SEP))
    (stringBuffer:append commonSeps.BRACE_CLOSE)
    (stringBuffer:append commonSeps.NEW_LINE))
  ((. (require "allbinary_java") "to_string") stringBuffer))
(fn ArrayUtil.toStringFromObjectArray [self objectArray]
  (var stringBuffer (StringMaker.new))
  (var commonSeps (CommonSeps.getInstance))
  (for [index 0 (- (or objectArray.n (length objectArray)) 1)]
    (stringBuffer:append (: (StringUtil.getInstance) "toString" (. objectArray (+ index 1))))
    (stringBuffer:append commonSeps.COMMA_SEP))
  ((. (require "allbinary_java") "to_string") stringBuffer))
(fn ArrayUtil.toStringFromByteArray [self byteArray]
  (var stringBuffer (StringMaker.new))
  (var commonSeps (CommonSeps.getInstance))
  (for [index 0 (- (or byteArray.n (length byteArray)) 1)]
    (stringBuffer:appendbyte (. byteArray (+ index 1)))
    (stringBuffer:append commonSeps.COMMA_SEP))
  ((. (require "allbinary_java") "to_string") stringBuffer))
(set ArrayUtil.instance_f (ArrayUtil.new))
ArrayUtil

