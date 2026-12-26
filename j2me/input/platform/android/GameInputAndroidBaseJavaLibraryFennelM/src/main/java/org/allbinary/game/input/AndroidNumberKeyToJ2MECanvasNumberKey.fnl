;; Generated Code Do Not Modify
;; package org.allbinary.game.input
(var AndroidNumberKeyToJ2MECanvasNumberKey {})
(tset package.loaded "org.allbinary.game.input.AndroidNumberKeyToJ2MECanvasNumberKey" AndroidNumberKeyToJ2MECanvasNumberKey)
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
(var Canvas (java_lazy "javax.microedition.lcdui.Canvas"))
(var KeyEvent (java_lazy "android.view.KeyEvent"))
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
(set AndroidNumberKeyToJ2MECanvasNumberKey.__index AndroidNumberKeyToJ2MECanvasNumberKey)
(set AndroidNumberKeyToJ2MECanvasNumberKey.className "AndroidNumberKeyToJ2MECanvasNumberKey")
(set AndroidNumberKeyToJ2MECanvasNumberKey.javaClassName "org.allbinary.game.input.AndroidNumberKeyToJ2MECanvasNumberKey")
(fn AndroidNumberKeyToJ2MECanvasNumberKey.init []
  (tset AndroidNumberKeyToJ2MECanvasNumberKey.androidtoJavaMicroEditionKeyMap (+ KeyEvent.KEYCODE_0 1) Canvas.KEY_NUM0)
  (tset AndroidNumberKeyToJ2MECanvasNumberKey.androidtoJavaMicroEditionKeyMap (+ KeyEvent.KEYCODE_1 1) Canvas.KEY_NUM1)
  (tset AndroidNumberKeyToJ2MECanvasNumberKey.androidtoJavaMicroEditionKeyMap (+ KeyEvent.KEYCODE_2 1) Canvas.KEY_NUM2)
  (tset AndroidNumberKeyToJ2MECanvasNumberKey.androidtoJavaMicroEditionKeyMap (+ KeyEvent.KEYCODE_3 1) Canvas.KEY_NUM3)
  (tset AndroidNumberKeyToJ2MECanvasNumberKey.androidtoJavaMicroEditionKeyMap (+ KeyEvent.KEYCODE_4 1) Canvas.KEY_NUM4)
  (tset AndroidNumberKeyToJ2MECanvasNumberKey.androidtoJavaMicroEditionKeyMap (+ KeyEvent.KEYCODE_5 1) Canvas.KEY_NUM5)
  (tset AndroidNumberKeyToJ2MECanvasNumberKey.androidtoJavaMicroEditionKeyMap (+ KeyEvent.KEYCODE_6 1) Canvas.KEY_NUM6)
  (tset AndroidNumberKeyToJ2MECanvasNumberKey.androidtoJavaMicroEditionKeyMap (+ KeyEvent.KEYCODE_7 1) Canvas.KEY_NUM7)
  (tset AndroidNumberKeyToJ2MECanvasNumberKey.androidtoJavaMicroEditionKeyMap (+ KeyEvent.KEYCODE_8 1) Canvas.KEY_NUM8)
  (tset AndroidNumberKeyToJ2MECanvasNumberKey.androidtoJavaMicroEditionKeyMap (+ KeyEvent.KEYCODE_9 1) Canvas.KEY_NUM9))
(fn AndroidNumberKeyToJ2MECanvasNumberKey._jinit [self]
  self)
(fn AndroidNumberKeyToJ2MECanvasNumberKey.new [...]
  (var self (setmetatable {} AndroidNumberKeyToJ2MECanvasNumberKey))
  (AndroidNumberKeyToJ2MECanvasNumberKey._jinit self ...)
  self)
(fn AndroidNumberKeyToJ2MECanvasNumberKey.getKey [key]
  (var jf_ret_22 false)
  (var jf_val_22 nil)
  (if (< key (or AndroidNumberKeyToJ2MECanvasNumberKey.androidtoJavaMicroEditionKeyMap.n (length AndroidNumberKeyToJ2MECanvasNumberKey.androidtoJavaMicroEditionKeyMap)))
    (do
      (var value (. AndroidNumberKeyToJ2MECanvasNumberKey.androidtoJavaMicroEditionKeyMap (+ key 1)))
      (if (not (rawequal value 0))
        (do
          (set jf_ret_22 true) (set jf_val_22 value)))))
  (if jf_ret_22 jf_val_22
    (do
    key)))
(set AndroidNumberKeyToJ2MECanvasNumberKey.androidtoJavaMicroEditionKeyMap (java_typed_array "I" (java_new_array 0 17)))
AndroidNumberKeyToJ2MECanvasNumberKey

