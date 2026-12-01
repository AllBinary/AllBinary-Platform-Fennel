;; 
;; AllBinary Open License Version 1
;; Copyright (c) 2011 AllBinary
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
;; package org.allbinary.input
(var TouchJ2ME {})
(tset package.loaded "org.allbinary.input.TouchJ2ME" TouchJ2ME)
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
(var AllMotionRecognizer (java_lazy "org.allbinary.input.motion.AllMotionRecognizer"))
(var BasicMotionGesturesHandler (java_lazy "org.allbinary.input.motion.gesture.observer.BasicMotionGesturesHandler"))
(var GameMotionGestureListener (java_lazy "org.allbinary.input.motion.gesture.observer.GameMotionGestureListener"))
(var MotionGestureReceiveInterfaceFactory (java_lazy "org.allbinary.input.motion.gesture.observer.MotionGestureReceiveInterfaceFactory"))
(var LogUtil (java_lazy "org.allbinary.logic.communication.log.LogUtil"))
(var CommonStrings (java_lazy "org.allbinary.string.CommonStrings"))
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
(set TouchJ2ME.__index TouchJ2ME)
(set TouchJ2ME.className "TouchJ2ME")
(set TouchJ2ME.javaClassName "org.allbinary.input.TouchJ2ME")
(fn TouchJ2ME._init_fields [self]
  (set self.logUtil (LogUtil.getInstance))
  (set self.DEVICE_ID 0)
  (set self.motionRecognizer (AllMotionRecognizer.new)))
(fn TouchJ2ME._jinit [self]
  (TouchJ2ME._init_fields self)
  (var motionGesturesHandler (: (self.motionRecognizer:getMotionGestureRecognizer) "getMotionGesturesHandler"))
  (motionGesturesHandler:addListenerInterface (GameMotionGestureListener.new (MotionGestureReceiveInterfaceFactory.getInstance)))
  self)
(fn TouchJ2ME.new [...]
  (var self (setmetatable {} TouchJ2ME))
  (TouchJ2ME._jinit self ...)
  self)
(fn TouchJ2ME.pointerDragged [self x y]
  (var (try_ok try_error try_value) (pcall (fn []
      (self.motionRecognizer:processDraggedMotionEvent x y self.DEVICE_ID 0)
      (values))))
  (if (not try_ok)
    (do
      (var e try_error)
      (if (not= (type e) "table")
        (do
          (set e ((. (require "java.lang.RuntimeException") "new") (tostring e)))))
      (var commonStrings (CommonStrings.getInstance))
      (self.logUtil:put commonStrings.EXCEPTION self "pointerDragged" e))))
(fn TouchJ2ME.pointerPressed [self x y]
  (var (try_ok try_error try_value) (pcall (fn []
      (self.motionRecognizer:processStartMotionEvent x y self.DEVICE_ID 0)
      (values))))
  (if (not try_ok)
    (do
      (var e try_error)
      (if (not= (type e) "table")
        (do
          (set e ((. (require "java.lang.RuntimeException") "new") (tostring e)))))
      (var commonStrings (CommonStrings.getInstance))
      (self.logUtil:put commonStrings.EXCEPTION self "pointerPressed" e))))
(fn TouchJ2ME.pointerReleased [self x y]
  (var (try_ok try_error try_value) (pcall (fn []
      (self.motionRecognizer:processEndMotionEvent x y self.DEVICE_ID 0)
      (values))))
  (if (not try_ok)
    (do
      (var e try_error)
      (if (not= (type e) "table")
        (do
          (set e ((. (require "java.lang.RuntimeException") "new") (tostring e)))))
      (var commonStrings (CommonStrings.getInstance))
      (self.logUtil:put commonStrings.EXCEPTION self "pointerReleased" e))))
TouchJ2ME

