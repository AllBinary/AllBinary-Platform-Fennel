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
;; package org.allbinary.input.motion.gesture.configuration
(var MotionGestureConfiguration {})
(tset package.loaded "org.allbinary.input.motion.gesture.configuration.MotionGestureConfiguration" MotionGestureConfiguration)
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
(var CompleteMotionGestureInputEvent (java_lazy "org.allbinary.game.input.CompleteMotionGestureInputEvent"))
(var BasicColor (java_lazy "org.allbinary.graphics.color.BasicColor"))
(var BasicColorFactory (java_lazy "org.allbinary.graphics.color.BasicColorFactory"))
(var MotionGestureToMotionGestureActionAssociation (java_lazy "org.allbinary.input.motion.gesture.MotionGestureToMotionGestureActionAssociation"))
(var StringUtil (java_lazy "org.allbinary.logic.string.StringUtil"))
(var BasicArrayList (java_lazy "org.allbinary.util.BasicArrayList"))
(var BasicArrayListD (java_lazy "org.allbinary.util.BasicArrayListD"))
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
(set MotionGestureConfiguration.__index MotionGestureConfiguration)
(set MotionGestureConfiguration.className "MotionGestureConfiguration")
(set MotionGestureConfiguration.javaClassName "org.allbinary.input.motion.gesture.configuration.MotionGestureConfiguration")
(fn MotionGestureConfiguration._init_fields [self]
  (set self.diagonalMotionGestureAllowed true)
  (set self.diagonalTolerance 7)
  (set self.minimumMotionGesture 9)
  (set self.button (. (StringUtil.getInstance) "EMPTY_STRING"))
  (set self.color (. (BasicColorFactory.getInstance) "BLUE"))
  (set self.executingActions true)
  (set self.mouseButtonMask 0)
  (set self.activeCommands (BasicArrayListD.new)))
(fn MotionGestureConfiguration._jinit [self]
  (MotionGestureConfiguration._init_fields self)
  self)
(fn MotionGestureConfiguration.new [...]
  (var self (setmetatable {} MotionGestureConfiguration))
  (MotionGestureConfiguration._jinit self ...)
  self)
(fn MotionGestureConfiguration.addMotionGestureAction [self list_jf commandAction]
  (self.activeCommands:add (MotionGestureToMotionGestureActionAssociation.new list_jf commandAction))
  (values))
(fn MotionGestureConfiguration.clearMotionGestureAction [self]
  (self.activeCommands:clear)
  (values))
(fn MotionGestureConfiguration.getAssociateCommandActionsList [self]
  self.activeCommands)
(fn MotionGestureConfiguration.isDiagonalMotionGestureAllowed [self]
  self.diagonalMotionGestureAllowed)
(fn MotionGestureConfiguration.isExecutingActionsAllowed [self]
  self.executingActions)
(fn MotionGestureConfiguration.setExecutingActionsAllowed [self executingActionAllowed]
  (set self.executingActions executingActionAllowed))
(fn MotionGestureConfiguration.setDiagonalMotionGestureAllowed [self diagonalMotionGestureAllowed]
  (set self.diagonalMotionGestureAllowed diagonalMotionGestureAllowed))
(fn MotionGestureConfiguration.getDiagonalTolerance [self]
  self.diagonalTolerance)
(fn MotionGestureConfiguration.setDiagonalTolerance [self diagonalTolerance]
  (set self.diagonalTolerance diagonalTolerance))
(fn MotionGestureConfiguration.getMinimumMotionGesture [self]
  self.minimumMotionGesture)
(fn MotionGestureConfiguration.setMinimumMotionGesture [self minimumMotionGesture]
  (set self.minimumMotionGesture minimumMotionGesture))
(fn MotionGestureConfiguration.getButton [self]
  self.button)
(fn MotionGestureConfiguration.setButton [self button]
  (set self.button button))
(fn MotionGestureConfiguration.getColor [self]
  self.color)
(fn MotionGestureConfiguration.setColor [self color]
  (set self.color color))
(fn MotionGestureConfiguration.getMouseButtonMask [self]
  self.mouseButtonMask)
(fn MotionGestureConfiguration.setMouseButtonMask [self mouseButtonMask]
  (set self.mouseButtonMask mouseButtonMask))
MotionGestureConfiguration

