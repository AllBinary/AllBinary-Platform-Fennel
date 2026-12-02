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
(var PopupMenuInputProcessor {})
(tset package.loaded "org.allbinary.game.displayable.canvas.PopupMenuInputProcessor" PopupMenuInputProcessor)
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
(var GameInputStrings (java_lazy "org.allbinary.game.input.GameInputStrings"))
(var GameKeyEvent (java_lazy "org.allbinary.game.input.event.GameKeyEvent"))
(var GPoint (java_lazy "org.allbinary.graphics.GPoint"))
(var Rectangle (java_lazy "org.allbinary.graphics.Rectangle"))
(var MyCanvas (java_lazy "org.allbinary.graphics.displayable.MyCanvas"))
(var MotionGestureInput (java_lazy "org.allbinary.input.motion.gesture.MotionGestureInput"))
(var TouchMotionGestureFactory (java_lazy "org.allbinary.input.motion.gesture.TouchMotionGestureFactory"))
(var MotionGestureEvent (java_lazy "org.allbinary.input.motion.gesture.observer.MotionGestureEvent"))
(var PreLogUtil (java_lazy "org.allbinary.logic.communication.log.PreLogUtil"))
(var StringMaker (java_lazy "org.allbinary.logic.string.StringMaker"))
(var RectangleCollisionUtil (java_lazy "org.allbinary.math.RectangleCollisionUtil"))
(var CommonSeps (java_lazy "org.allbinary.string.CommonSeps"))
(var TimeDelayHelper (java_lazy "org.allbinary.time.TimeDelayHelper"))
(var BasicArrayList (java_lazy "org.allbinary.util.BasicArrayList"))
(var BasicMenuInputProcessor (require "org.allbinary.game.displayable.canvas.BasicMenuInputProcessor"))
(var AllBinaryGameCanvas (java_lazy "org.allbinary.game.displayable.canvas.AllBinaryGameCanvas"))
(fn java_is_interface [interface name depth]
  (var jf_ret_6 false)
  (var jf_val_6 nil)
  (var interface interface)
  (set interface (java_real interface))
  (if (or (not= (type interface) "table") (> depth 32))
    (do
      false)
    (do
      (if (= (rawget interface "className") name)
        (do
          true)
        (do
          (var interfaces (rawget interface "java_interfaces"))
          (if (not= interfaces nil)
            (do
              (each [_ each_jf (pairs (interfaces)) &until jf_ret_6]
                (if (java_is_interface each_jf name (+ depth 1))
                  (do
                    (set jf_ret_6 true) (set jf_val_6 true))))))
          (if jf_ret_6 jf_val_6
            (do
            (var parent (getmetatable interface))
            (and (and (not= parent nil) (not= parent.__index interface)) (java_is_interface parent.__index name (+ depth 1))))))))))
(fn java_class_matches [class name]
  (var jf_ret_8 false)
  (var jf_val_8 nil)
  (var class class)
  (while (and (not jf_ret_8) (= (type class) "table"))
    (set class (java_real class))
    (if (= (rawget class "className") name)
      (do
        (set jf_ret_8 true) (set jf_val_8 true)))
    (when (not jf_ret_8)
      (var implements (rawget class "java_implements"))
      (if (and (not= implements nil) (string.find implements (.. " " (.. name " ")) 1 true))
        (do
          (set jf_ret_8 true) (set jf_val_8 true)))
      (when (not jf_ret_8)
        (var interfaces (rawget class "java_interfaces"))
        (if (not= interfaces nil)
          (do
            (each [_ each_jf (pairs (interfaces)) &until jf_ret_8]
              (if (java_is_interface each_jf name 0)
                (do
                  (set jf_ret_8 true) (set jf_val_8 true))))))
        (when (not jf_ret_8)
          (var parent (getmetatable class))
          (if (not= parent nil)
            (do
              (set class parent.__index))
            (do
              (var index (rawget class "__index"))
              (if (not= index class)
                (do
                  (set class index))
                (do
                  (set class nil)))))))))
  (if jf_ret_8 jf_val_8
    (do
    false)))
(var java_type_matches (setmetatable {} {"__mode" "k"}))
(fn java_is [object name]
  (if (not= (type object) "table")
    (do
      false)
    (do
      (var class (getmetatable object))
      (if (not= (type class) "table")
        (do
          false)
        (do
          (var matches (. java_type_matches class))
          (if (and matches (. matches name))
            (do
              true)
            (do
              (if (not (java_class_matches class name))
                (do
                  false)
                (do
                  (if (not matches)
                    (do
                      (set matches {})
                      (tset java_type_matches class matches)))
                  (tset matches name true)
                  true)))))))))
(fn java_super_init [base self ...]
  (var init (rawget base "_jinit"))
  (if (not= init nil)
    (do
      (init self ...))
    (do
      (if (not= base.new nil)
        (do
          (var object (base.new ...))
          (if (= (type object) "table")
            (do
              (each [key value (pairs object)]
                (if (= (rawget self key) nil)
                  (do
                    (tset self key value)))))))))))
(fn java_overload [class name count test]
  (var parent (getmetatable class))
  (var base (and parent parent.__index))
  (if (or (not= (type base) "table") (= base class))
    (do
      (values))
    (do
      (var override (rawget class name))
      (var mangled (.. name (.. "_j" count)))
      (var typed (fn [self ...]
      (if (or (= test nil) (test ...))
        (do
          (override self ...))
        (do
          (var inherited (. base mangled))
          (if (= inherited nil)
            (do
              (var plain (. base name))
              (if (and (not= plain nil) (not= plain (. base (.. name "__jdispatcher"))))
                (do
                  (set inherited plain)))))
          (if (or (= inherited nil) (= inherited override))
            (do
              (override self ...))
            (do
              (inherited self ...)))))))
      (tset class mangled typed)
      (var dispatcher (fn [self ...]
      (if (= (select "#" ...) count)
        (do
          (typed self ...))
        (do
          (var inherited (. base name))
          (if (= inherited nil)
            (do
              (override self ...))
            (do
              (inherited self ...)))))))
      (tset class name dispatcher)
      (tset class (.. name "__jdispatcher") dispatcher))))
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
(set PopupMenuInputProcessor.__index PopupMenuInputProcessor)
(set PopupMenuInputProcessor.className "PopupMenuInputProcessor")
(set PopupMenuInputProcessor.javaClassName "org.allbinary.game.displayable.canvas.PopupMenuInputProcessor")
(setmetatable PopupMenuInputProcessor {"__index" BasicMenuInputProcessor})
(fn PopupMenuInputProcessor._init_fields [self]
  (set self.rectangleCollisionUtil (RectangleCollisionUtil.getInstance))
  (set self.CLICK_DELAY 120)
  (set self.clickTimeHelper (TimeDelayHelper.new self.CLICK_DELAY))
  (if (= self.rectangle nil)
    (do
      (set self.rectangle nil))))
(fn PopupMenuInputProcessor._jinit [self gameKeyEventList playerInputId gameCanvas rectangle]
  (java_super_init BasicMenuInputProcessor self gameKeyEventList playerInputId gameCanvas)
  (PopupMenuInputProcessor._init_fields self)
  (set self.rectangle rectangle)
  self)
(fn PopupMenuInputProcessor.new [...]
  (var self (setmetatable {} PopupMenuInputProcessor))
  (PopupMenuInputProcessor._jinit self ...)
  self)
(fn PopupMenuInputProcessor.init [self rectangle]
  (set self.rectangle rectangle))
(do
  (java_overload PopupMenuInputProcessor "init" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "Rectangle"))))))
(fn PopupMenuInputProcessor.processInput [self key]
  (if (rawequal key Canvas.KEY_STAR)
    (do
      (var gameCanvas (self:getCanvas))
      (gameCanvas:toggleMenu)
      1)
    (do
      0)))
(do
  (java_overload PopupMenuInputProcessor "processInput" 1 (fn [java_a1]
      (and true (= (type java_a1) "number")))))
(fn PopupMenuInputProcessor.processInputList [self]
  (var (try_ok try_error try_value) (pcall (fn []
      (var motionInputsIndex (self:processMotionInputs))
      (var list_jf (self:getGameKeyEventList))
      (var size (list_jf:size))
      (var key 0)
      (var gameKeyEvent nil)
      (var jf_brk_30 false)
      (for [index 0 (- size 1) &until jf_brk_30]
        (set gameKeyEvent (. list_jf.objectArray (+ index 1)))
        (if (not (rawequal gameKeyEvent nil))
          (do
            (set key (gameKeyEvent:getKey))
            (if (rawequal (self:processInput key) 1)
              (do
                (set jf_brk_30 true))))))
      (self:clear)
      (if (or (> size 0) (>= motionInputsIndex 0))
        (do
          (do
            (values "__jreturn" 1)))
        (do
          (do
            (values "__jreturn" (- 1))))))))
  (if (not try_ok)
    (do
      (var e try_error)
      (if (not= (type e) "table")
        (do
          (set e ((. (require "java.lang.RuntimeException") "new") (tostring e)))))
      (self.logUtil:put self.commonStrings.EXCEPTION self (. (GameInputStrings.getInstance) "PROCESS_INPUT") e)
      (- 1))
    (do
      (if (and try_ok (= try_error "__jreturn"))
        (do
          try_value)
        (values)))))
(java_overload PopupMenuInputProcessor "processInputList" 0)
(fn PopupMenuInputProcessor.processMotionInputs [self]
  (var lastIndex (- (self.motionGestureEventList:size) 1))
  (if (>= lastIndex 0)
    (do
      (var motionGestureEvent (. self.motionGestureEventList.objectArray (+ lastIndex 1)))
      (self:processMotionInput motionGestureEvent)))
  (self.motionGestureEventList:clear)
  lastIndex)
(java_overload PopupMenuInputProcessor "processMotionInputs" 0)
(fn PopupMenuInputProcessor.processMotionInput [self motionGestureEvent]
  (if (rawequal motionGestureEvent nil)
    (do
      (self.logUtil:putF "Exception: Bug" self self.gameInputStrings.PROCESS_MOTION_INPUT)
      (values))
    (do
      (var touchMotionGestureFactory (TouchMotionGestureFactory.getInstance))
      (var motionGestureInput (motionGestureEvent:getMotionGesture))
      (if (rawequal motionGestureInput touchMotionGestureFactory.RELEASED)
        (do
          (var point (motionGestureEvent:getCurrentPoint))
          (var rectPoint (self.rectangle:getPoint))
          (if (self.rectangleCollisionUtil:isInside (rectPoint:getX) (rectPoint:getY) (+ (self.rectangle:getMaxX) 20) (self.rectangle:getMaxY) (point:getX) (point:getY))
            (do
              (if (self.clickTimeHelper:isTimeTNT)
                (do
                  (var gameCanvas (self:getCanvas))
                  (gameCanvas:toggleMenu))))))))))
(do
  (java_overload PopupMenuInputProcessor "processMotionInput" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "MotionGestureEvent"))))))
PopupMenuInputProcessor

