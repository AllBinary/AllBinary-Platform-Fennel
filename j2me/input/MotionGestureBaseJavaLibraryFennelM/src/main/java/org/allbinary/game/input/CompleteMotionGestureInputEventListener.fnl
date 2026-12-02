;; Generated Code Do Not Modify
;; package org.allbinary.game.input
(var CompleteMotionGestureInputEventListener {})
(tset package.loaded "org.allbinary.game.input.CompleteMotionGestureInputEventListener" CompleteMotionGestureInputEventListener)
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
(var AllBinaryEventObject (java_lazy "org.allbinary.logic.util.event.AllBinaryEventObject"))
(var CompleteMotionGestureInputEventListenerInterface (require "org.allbinary.game.input.CompleteMotionGestureInputEventListenerInterface"))
(var CompleteMotionGestureInputEvent (java_lazy "org.allbinary.game.input.CompleteMotionGestureInputEvent"))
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
(set CompleteMotionGestureInputEventListener.__index CompleteMotionGestureInputEventListener)
(set CompleteMotionGestureInputEventListener.className "CompleteMotionGestureInputEventListener")
(set CompleteMotionGestureInputEventListener.javaClassName "org.allbinary.game.input.CompleteMotionGestureInputEventListener")
(set CompleteMotionGestureInputEventListener.java_implements " CompleteMotionGestureInputEventListenerInterface ")
(do
  (set CompleteMotionGestureInputEventListener.java_interfaces (fn []
      [CompleteMotionGestureInputEventListenerInterface])))
(fn CompleteMotionGestureInputEventListener._jinit [self]
  self)
(fn CompleteMotionGestureInputEventListener.new []
  (CompleteMotionGestureInputEventListener._jinit (setmetatable {} CompleteMotionGestureInputEventListener)))
(fn CompleteMotionGestureInputEventListener.onEvent [self eventObject] nil)
(fn CompleteMotionGestureInputEventListener.onCompleteMotionGestureInputEvent [self completeMotionGestureInputEvent] nil)
CompleteMotionGestureInputEventListener

