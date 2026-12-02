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
(var jf_ret_1 false)
(var jf_val_1 nil)
(var jf_pack_1 nil)
(var CommandFormInputProcessor {})
(tset package.loaded "org.allbinary.game.displayable.canvas.CommandFormInputProcessor" CommandFormInputProcessor)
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
(var Command (java_lazy "javax.microedition.lcdui.Command"))
(var GameCommandsFactory (java_lazy "org.allbinary.game.commands.GameCommandsFactory"))
(var Features (java_lazy "org.allbinary.game.configuration.feature.Features"))
(var InputFeatureFactory (java_lazy "org.allbinary.game.configuration.feature.InputFeatureFactory"))
(var GameKeyEvent (java_lazy "org.allbinary.game.input.event.GameKeyEvent"))
(var GameKeyEventFactory (java_lazy "org.allbinary.game.input.event.GameKeyEventFactory"))
(var SWTUtil (java_lazy "org.allbinary.game.layer.SWTUtil"))
(var GPoint (java_lazy "org.allbinary.graphics.GPoint"))
(var MyCanvas (java_lazy "org.allbinary.graphics.displayable.MyCanvas"))
(var CommandCurrentSelectionForm (java_lazy "org.allbinary.graphics.form.CommandCurrentSelectionForm"))
(var ScrollSelectionForm (java_lazy "org.allbinary.graphics.form.ScrollSelectionForm"))
(var OpenGLFeatureFactory (java_lazy "org.allbinary.graphics.opengles.OpenGLFeatureFactory"))
(var MotionGestureInput (java_lazy "org.allbinary.input.motion.gesture.MotionGestureInput"))
(var TouchMotionGestureFactory (java_lazy "org.allbinary.input.motion.gesture.TouchMotionGestureFactory"))
(var MotionGestureEvent (java_lazy "org.allbinary.input.motion.gesture.observer.MotionGestureEvent"))
(var StringMaker (java_lazy "org.allbinary.logic.string.StringMaker"))
(var PrimaryPlayerQueueFactory (java_lazy "org.allbinary.media.audio.PrimaryPlayerQueueFactory"))
(var SelectSound (java_lazy "org.allbinary.media.audio.SelectSound"))
(var PrimaryThreadPool (java_lazy "org.allbinary.thread.PrimaryThreadPool"))
(var TimeDelayHelper (java_lazy "org.allbinary.time.TimeDelayHelper"))
(var BasicArrayList (java_lazy "org.allbinary.util.BasicArrayList"))
(var BasicMenuInputProcessor (require "org.allbinary.game.displayable.canvas.BasicMenuInputProcessor"))
(var CommandRunnable (java_lazy "org.allbinary.game.displayable.canvas.CommandRunnable"))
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
(fn java_super [class name count]
  (var jf_ret_17 false)
  (var jf_val_17 nil)
  (var mangled (.. name (.. "_j" count)))
  (var current class)
  (while (and (not jf_ret_17) (= (type current) "table"))
    (var method (rawget current mangled))
    (if (not= method nil)
      (do
        (set jf_ret_17 true) (set jf_val_17 method)))
    (when (not jf_ret_17)
      (set method (rawget current name))
      (if (and (not= method nil) (not= method (rawget current (.. name "__jdispatcher"))))
        (do
          (set jf_ret_17 true) (set jf_val_17 method)))
      (when (not jf_ret_17)
        (var parent (getmetatable current))
        (var index (and parent parent.__index))
        (if (= index current)
          (do
            (set index nil)))
        (set current index))))
  (if jf_ret_17 jf_val_17
    (do
    (. class name))))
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
(set CommandFormInputProcessor.__index CommandFormInputProcessor)
(set CommandFormInputProcessor.className "CommandFormInputProcessor")
(set CommandFormInputProcessor.javaClassName "org.allbinary.game.displayable.canvas.CommandFormInputProcessor")
(setmetatable CommandFormInputProcessor {"__index" BasicMenuInputProcessor})
(fn CommandFormInputProcessor._init_fields [self]
  (set self.MOTION_GESTURE_SOURCE_ID (. (GameKeyEventFactory.getInstance) "MOTION_GESTURE_SOURCE_ID"))
  (set self.CLICK_DELAY 150)
  (set self.clickTimeHelper (TimeDelayHelper.new self.CLICK_DELAY))
  (set self.DOUBLE_CLICK_DELAY 1200)
  (set self.doubleClickTimeHelper (TimeDelayHelper.new self.DOUBLE_CLICK_DELAY))
  (set self.isSingleKeyProcessing (: (InputFeatureFactory.getInstance) "isSingleKeyProcessing"))
  (if (= self.form nil)
    (do
      (set self.form nil)))
  (set self.hasPressed false)
  (set self.PROCESS_COMMAND "processCommand")
  (set self.NAME_LABEL " ScrollSelectionForm: "))
(fn CommandFormInputProcessor._jinit [self gameKeyEventList playerInputId gameCanvas form]
  (java_super_init BasicMenuInputProcessor self gameKeyEventList playerInputId gameCanvas)
  (CommandFormInputProcessor._init_fields self)
  (set self.form form)
  self)
(fn CommandFormInputProcessor.new [...]
  (var self (setmetatable {} CommandFormInputProcessor))
  (CommandFormInputProcessor._jinit self ...)
  self)
(fn CommandFormInputProcessor.processInput [self key]
  (if (or (or (or (rawequal key Canvas.LEFT) (rawequal key Canvas.RIGHT)) (rawequal key Canvas.UP)) (rawequal key Canvas.DOWN))
    (do
      (: (PrimaryPlayerQueueFactory.getInstance) "add" (SelectSound.getInstance))
      (self.form:processInputKey key)
      1) (rawequal key Canvas.FIRE)
    (do
      (: (PrimaryPlayerQueueFactory.getInstance) "add" (SelectSound.getInstance))
      (self:processCommand))
    (do
      0)))
(do
  (java_overload CommandFormInputProcessor "processInput" 1 (fn [java_a1]
      (and true (= (type java_a1) "number")))))
(fn CommandFormInputProcessor.processCommand [self]
  (var commandCurrentSelectionForm self.form)
  (var command (commandCurrentSelectionForm:getSelectedCommand))
  (self.logUtil:putF (tostring command) self self.PROCESS_COMMAND)
  (var features (Features.getInstance))
  (var openGLFeatureFactory (OpenGLFeatureFactory.getInstance))
  (if (and (and SWTUtil.isSWT (features:isFeature openGLFeatureFactory.OPENGL)) (not (rawequal command (. (GameCommandsFactory.getInstance) "EXIT_COMMAND"))))
    (do
      (: (CommandRunnable.new self command) "run"))
    (do
      (: (PrimaryThreadPool.getInstance) "runTask" (CommandRunnable.new self command))))
  (if (rawequal command (. (GameCommandsFactory.getInstance) "QUIT_COMMAND"))
    (do
      (- 1))
    (do
      1)))
(java_overload CommandFormInputProcessor "processCommand" 0)
(fn CommandFormInputProcessor.processInputList [self]
  (var (try_ok try_error try_value) (pcall (fn []
      (var motionInputsIndex (self:processMotionInputs))
      (var list_jf (self:getGameKeyEventList))
      (var size (list_jf:size))
      (var key 0)
      (var gameKeyEvent nil)
      (var jf_brk_30 false)
      (for [index 0 (- size 1) &until jf_brk_30]
        (set gameKeyEvent (. list_jf.objectArray (+ index 1)))
        (set key (gameKeyEvent:getKey))
        (if (not (rawequal (gameKeyEvent:getSourceId) self.MOTION_GESTURE_SOURCE_ID))
          (do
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
      (self.logUtil:put self.commonStrings.EXCEPTION self self.gameInputStrings.PROCESS_INPUT e)
      (- 1))
    (do
      (if (and try_ok (= try_error "__jreturn"))
        (do
          try_value)
        (values)))))
(java_overload CommandFormInputProcessor "processInputList" 0)
(fn CommandFormInputProcessor.processMotionInputs [self]
  (var lastIndex (- (self.motionGestureEventList:size) 1))
  (if (>= lastIndex 0)
    (do
      (var motionGestureEvent (. self.motionGestureEventList.objectArray (+ lastIndex 1)))
      (self:processMotionInput motionGestureEvent)))
  (self.motionGestureEventList:clear)
  lastIndex)
(java_overload CommandFormInputProcessor "processMotionInputs" 0)
(fn CommandFormInputProcessor.processMotionInput [self motionGestureEvent]
  (var touchMotionGestureFactory (TouchMotionGestureFactory.getInstance))
  (var motionGestureInput (motionGestureEvent:getMotionGesture))
  (if (rawequal motionGestureInput touchMotionGestureFactory.RELEASED)
    (do
      (var point (motionGestureEvent:getCurrentPoint))
      (if (self.form:isInForm point)
        (do
          (var index (self.form:getSelectedIndexForPoint point))
          (if (not (rawequal index (- 1)))
            (do
              (: (PrimaryPlayerQueueFactory.getInstance) "add" (SelectSound.getInstance))
              (if (rawequal index (self.form:getSelectedIndex))
                (do
                  (if (self.clickTimeHelper:isTimeTNT)
                    (do
                      (self:processCommand))))
                (do
                  (self.form:setSelectedIndex index)))))))
      (if self.hasPressed
        (do
          (if (not (pick-values 1 (self.doubleClickTimeHelper:isTimeTNT)))
            (do
              (self.logUtil:putF "Double Press" self self.gameInputStrings.PROCESS_MOTION_INPUT)
              (self:processCommand)))
          (set self.doubleClickTimeHelper.delay self.DOUBLE_CLICK_DELAY)
          (self.doubleClickTimeHelper:setStartTimeTNT)))
      (set self.hasPressed false)) (rawequal motionGestureInput touchMotionGestureFactory.PRESSED)
    (do
      (set self.doubleClickTimeHelper.delay 0)
      (set self.hasPressed true))))
(do
  (java_overload CommandFormInputProcessor "processMotionInput" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "MotionGestureEvent"))))))
(fn CommandFormInputProcessor.toString [self]
  (tostring (: (: (: (StringMaker.new) "append" (tostring BasicMenuInputProcessor)) "append" self.NAME_LABEL) "append" (tostring self.form))))
(java_overload CommandFormInputProcessor "toString" 0)
(do
  (set CommandFormInputProcessor.__tostring (fn [self]
      (self:toString))))
CommandFormInputProcessor

