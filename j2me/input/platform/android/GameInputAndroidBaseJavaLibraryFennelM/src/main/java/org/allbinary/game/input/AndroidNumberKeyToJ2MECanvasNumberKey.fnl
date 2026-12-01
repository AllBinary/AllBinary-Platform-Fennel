;; Generated Code Do Not Modify
;; package org.allbinary.game.input
(var jf_ret_1 false)
(var jf_val_1 nil)
(var jf_pack_1 nil)
(var AndroidNumberKeyToJ2MECanvasNumberKey {})
(tset package.loaded "org.allbinary.game.input.AndroidNumberKeyToJ2MECanvasNumberKey" AndroidNumberKeyToJ2MECanvasNumberKey)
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
(var Canvas (java_lazy "javax.microedition.lcdui.Canvas"))
(var KeyEvent (java_lazy "android.view.KeyEvent"))
(fn java_new_array [default size ...]
  (var array {"n" size})
  (for [index 1 size]
    (if (> (select "#" ...) 0)
      (do
        (tset array index (java_new_array default ...)))
      (do
        (tset array index default))))
  array)
(fn java_typed_array [code array]
  (set array.jt code)
  array)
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
  (var jf_ret_14 false)
  (var jf_val_14 nil)
  (if (< key (or AndroidNumberKeyToJ2MECanvasNumberKey.androidtoJavaMicroEditionKeyMap.n (length AndroidNumberKeyToJ2MECanvasNumberKey.androidtoJavaMicroEditionKeyMap)))
    (do
      (var value (. AndroidNumberKeyToJ2MECanvasNumberKey.androidtoJavaMicroEditionKeyMap (+ key 1)))
      (if (not (rawequal value 0))
        (do
          (set jf_ret_14 true) (set jf_val_14 value)))))
  (if jf_ret_14 jf_val_14
    (do
    key)))
(set AndroidNumberKeyToJ2MECanvasNumberKey.androidtoJavaMicroEditionKeyMap (java_typed_array "I" (java_new_array 0 17)))
AndroidNumberKeyToJ2MECanvasNumberKey

