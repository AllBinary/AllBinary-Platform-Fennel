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
;; package org.allbinary.game.displayable.canvas
(var GameEventHandlerUtil {})
(tset package.loaded "org.allbinary.game.displayable.canvas.GameEventHandlerUtil" GameEventHandlerUtil)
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
(var GameInputMotionEventProcessorFactory (java_lazy "org.allbinary.android.input.motion.GameInputMotionEventProcessorFactory"))
(var GameKeyEventHandler (java_lazy "org.allbinary.game.input.event.GameKeyEventHandler"))
(var BasicMotionGesturesHandler (java_lazy "org.allbinary.input.motion.gesture.observer.BasicMotionGesturesHandler"))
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
(set GameEventHandlerUtil.__index GameEventHandlerUtil)
(set GameEventHandlerUtil.className "GameEventHandlerUtil")
(set GameEventHandlerUtil.javaClassName "org.allbinary.game.displayable.canvas.GameEventHandlerUtil")
(fn GameEventHandlerUtil._jinit [self]
  self)
(fn GameEventHandlerUtil.new []
  (GameEventHandlerUtil._jinit (setmetatable {} GameEventHandlerUtil)))
(fn GameEventHandlerUtil.removeAllListeners []
  (: (BasicMotionGesturesHandler.getInstance) "removeAllListeners")
  (: (GameKeyEventHandler.getInstance) "removeAllListeners")
  (: (GameInputMotionEventProcessorFactory.getInstance) "addListener")
  (values))
GameEventHandlerUtil

