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
  (var base base)
  (var proxy (getmetatable base))
  (if (and (= (type proxy) "table") (rawget proxy "__jmodule"))
    (do
      (set base (require proxy.__jmodule))))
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
(fn java_overload [class name count test signature]
  (var parent (getmetatable class))
  (var base (and parent parent.__index))
  (if (or (not= (type base) "table") (= base class))
    (do
      (values))
    (do
      (var override (rawget class name))
      (var mangled (.. name (.. "_j" count)))
      (var signatureKey (.. mangled "__jsignature"))
      (var resolved nil)
      (fn resolve []
        (var jf_ret_15 false)
        (var jf_val_15 nil)
        (var inherited (. base mangled))
        (if (= inherited nil)
          (do
            (var plain (. base name))
            (if (and (not= plain nil) (not= plain (. base (.. name "__jdispatcher"))))
              (do
                (set inherited plain)))))
        (if (or (= inherited nil) (= inherited override))
          (do
            false)
          (do
            (if (not= signature nil)
              (do
                (var current base)
                (var jf_brk_16 false)
                (while (and (not (or jf_brk_16 jf_ret_15)) (= (type current) "table"))
                  (if (not= (rawget current mangled) nil)
                    (do
                      (if (= (rawget current signatureKey) signature)
                        (do
                          (set jf_ret_15 true) (set jf_val_15 false)))
                      (when (not jf_ret_15)
                        (set jf_brk_16 true))))
                  (when (not (or jf_brk_16 jf_ret_15))
                    (var up (getmetatable current))
                    (set up (and up up.__index))
                    (if (= up current)
                      (do
                        (set up nil)))
                    (set current up)))))
            (if jf_ret_15 jf_val_15
              (do
              inherited)))))
      (var typed (fn [self ...]
      (if (= resolved nil)
        (do
          (set resolved (resolve))))
      (if (or (or (= resolved false) (= test nil)) (test ...))
        (do
          (override self ...))
        (do
          (resolved self ...)))))
      (tset class mangled typed)
      (if (not= signature nil)
        (do
          (tset class signatureKey signature)))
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
(var java_super_found (setmetatable {} {"__mode" "k"}))
(fn java_super [class name count]
  (var byName (. java_super_found class))
  (var byCount (and byName (. byName name)))
  (var found (and byCount (. byCount count)))
  (if (not= found nil)
    (do
      found)
    (do
      (var mangled (.. name (.. "_j" count)))
      (var current class)
      (var jf_brk_20 false)
      (while (and (not jf_brk_20) (= (type current) "table"))
        (var method (rawget current mangled))
        (if (= method nil)
          (do
            (set method (rawget current name))
            (if (and (not= method nil) (= method (rawget current (.. name "__jdispatcher"))))
              (do
                (set method nil)))))
        (if (not= method nil)
          (do
            (set found method)
            (set jf_brk_20 true)))
        (when (not jf_brk_20)
          (var parent (getmetatable current))
          (var index (and parent parent.__index))
          (if (= index current)
            (do
              (set index nil)))
          (set current index)))
      (if (= found nil)
        (do
          (. class name))
        (do
          (if (= byName nil)
            (do
              (set byName {})
              (tset java_super_found class byName)))
          (if (= byCount nil)
            (do
              (set byCount {})
              (tset byName name byCount)))
          (tset byCount count found)
          found)))))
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
(set CommandFormInputProcessor.__index CommandFormInputProcessor)
(set CommandFormInputProcessor.className "CommandFormInputProcessor")
(set CommandFormInputProcessor.javaClassName "org.allbinary.game.displayable.canvas.CommandFormInputProcessor")
(setmetatable CommandFormInputProcessor {"__index" BasicMenuInputProcessor})
(fn CommandFormInputProcessor._init_fields [self]
  (set self.MOTION_GESTURE_SOURCE_ID_pCommandFormInputProcessor (. (GameKeyEventFactory.getInstance) "MOTION_GESTURE_SOURCE_ID"))
  (set self.CLICK_DELAY_pCommandFormInputProcessor 150)
  (set self.clickTimeHelper_pCommandFormInputProcessor (TimeDelayHelper.new self.CLICK_DELAY_pCommandFormInputProcessor))
  (set self.DOUBLE_CLICK_DELAY_pCommandFormInputProcessor 1200)
  (set self.doubleClickTimeHelper_pCommandFormInputProcessor (TimeDelayHelper.new self.DOUBLE_CLICK_DELAY_pCommandFormInputProcessor))
  (set self.isSingleKeyProcessing (: (InputFeatureFactory.getInstance) "isSingleKeyProcessing"))
  (if (= self.form_pCommandFormInputProcessor nil)
    (do
      (set self.form_pCommandFormInputProcessor nil)))
  (set self.hasPressed_pCommandFormInputProcessor false)
  (set self.PROCESS_COMMAND_pCommandFormInputProcessor "processCommand")
  (set self.NAME_LABEL_pCommandFormInputProcessor " ScrollSelectionForm: "))
(fn CommandFormInputProcessor._jinit [self gameKeyEventList playerInputId gameCanvas form]
  (java_super_init BasicMenuInputProcessor self gameKeyEventList playerInputId gameCanvas)
  (CommandFormInputProcessor._init_fields self)
  (set self.form_pCommandFormInputProcessor form)
  self)
(fn CommandFormInputProcessor.new [...]
  (var self (setmetatable {} CommandFormInputProcessor))
  (CommandFormInputProcessor._jinit self ...)
  self)
(fn CommandFormInputProcessor.processInput [self key]
  (if (or (or (or (rawequal key Canvas.LEFT) (rawequal key Canvas.RIGHT)) (rawequal key Canvas.UP)) (rawequal key Canvas.DOWN))
    (do
      (: (PrimaryPlayerQueueFactory.getInstance) "add" (SelectSound.getInstance))
      (self.form_pCommandFormInputProcessor:processInputKey key)
      1) (rawequal key Canvas.FIRE)
    (do
      (: (PrimaryPlayerQueueFactory.getInstance) "add" (SelectSound.getInstance))
      (self:processCommand))
    (do
      0)))
(do
  (java_overload CommandFormInputProcessor "processInput" 1 (fn [java_a1]
      (and true (= (type java_a1) "number"))) "INT:"))
(fn CommandFormInputProcessor.processCommand [self]
  (var commandCurrentSelectionForm self.form_pCommandFormInputProcessor)
  (var command (commandCurrentSelectionForm:getSelectedCommand))
  (self.logUtil:putF ((. (require "allbinary_java") "to_string") command) self self.PROCESS_COMMAND_pCommandFormInputProcessor)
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
(java_overload CommandFormInputProcessor "processCommand" 0 nil "")
(fn CommandFormInputProcessor.processInputList [self]
  (var jf_ret_37 false)
  (var jf_val_37 nil)
  (var (try_ok try_error try_value) (pcall (fn []
      (var motionInputsIndex (self:processMotionInputs))
      (var list_jf (self:getGameKeyEventList))
      (var size (list_jf:size))
      (var key 0)
      (var gameKeyEvent nil)
      (var jf_brk_39 false)
      (for [index 0 (- size 1) &until jf_brk_39]
        (set gameKeyEvent (. list_jf.objectArray (+ index 1)))
        (set key (gameKeyEvent:getKey))
        (if (not (rawequal (gameKeyEvent:getSourceId) self.MOTION_GESTURE_SOURCE_ID_pCommandFormInputProcessor))
          (do
            (if (rawequal (self:processInput key) 1)
              (do
                (set jf_brk_39 true))))))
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
      (set try_error ((. (require "allbinary_java") "throwable") try_error))
      (if ((. (require "allbinary_java") "catches") try_error "Exception")
        (do
          (set try_ok true)
          (var e try_error)
          (self.logUtil:put self.commonStrings.EXCEPTION self self.gameInputStrings.PROCESS_INPUT e)
          (set jf_ret_37 true) (set jf_val_37 (- 1))))))
  (if jf_ret_37 jf_val_37
    (do
    (if (not try_ok)
      (do
        (error try_error 0)))
    (if (and try_ok (= try_error "__jreturn"))
      (do
        try_value)
      (values)))))
(java_overload CommandFormInputProcessor "processInputList" 0 nil "")
(fn CommandFormInputProcessor.processMotionInputs [self]
  (var lastIndex (- (self.motionGestureEventList:size) 1))
  (if (>= lastIndex 0)
    (do
      (var motionGestureEvent (. self.motionGestureEventList.objectArray (+ lastIndex 1)))
      (self:processMotionInput motionGestureEvent)))
  (self.motionGestureEventList:clear)
  lastIndex)
(java_overload CommandFormInputProcessor "processMotionInputs" 0 nil "")
(fn CommandFormInputProcessor.processMotionInput [self motionGestureEvent]
  (var touchMotionGestureFactory (TouchMotionGestureFactory.getInstance))
  (var motionGestureInput (motionGestureEvent:getMotionGesture))
  (if (rawequal motionGestureInput touchMotionGestureFactory.RELEASED)
    (do
      (var point (motionGestureEvent:getCurrentPoint))
      (if (self.form_pCommandFormInputProcessor:isInForm point)
        (do
          (var index (self.form_pCommandFormInputProcessor:getSelectedIndexForPoint point))
          (if (not (rawequal index (- 1)))
            (do
              (: (PrimaryPlayerQueueFactory.getInstance) "add" (SelectSound.getInstance))
              (if (rawequal index (self.form_pCommandFormInputProcessor:getSelectedIndex))
                (do
                  (if (self.clickTimeHelper_pCommandFormInputProcessor:isTimeTNT)
                    (do
                      (self:processCommand))))
                (do
                  (self.form_pCommandFormInputProcessor:setSelectedIndex index)))))))
      (if self.hasPressed_pCommandFormInputProcessor
        (do
          (if (not (pick-values 1 (self.doubleClickTimeHelper_pCommandFormInputProcessor:isTimeTNT)))
            (do
              (self.logUtil:putF "Double Press" self self.gameInputStrings.PROCESS_MOTION_INPUT)
              (self:processCommand)))
          (set self.doubleClickTimeHelper_pCommandFormInputProcessor.delay self.DOUBLE_CLICK_DELAY_pCommandFormInputProcessor)
          (self.doubleClickTimeHelper_pCommandFormInputProcessor:setStartTimeTNT)))
      (set self.hasPressed_pCommandFormInputProcessor false)) (rawequal motionGestureInput touchMotionGestureFactory.PRESSED)
    (do
      (set self.doubleClickTimeHelper_pCommandFormInputProcessor.delay 0)
      (set self.hasPressed_pCommandFormInputProcessor true))))
(do
  (java_overload CommandFormInputProcessor "processMotionInput" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "MotionGestureEvent")))) "ClassOrInterfaceType:MotionGestureEvent"))
(fn CommandFormInputProcessor.toString [self]
  ((. (require "allbinary_java") "to_string") (: (: (: (StringMaker.new) "append" (tostring BasicMenuInputProcessor)) "append" self.NAME_LABEL_pCommandFormInputProcessor) "append" ((. (require "allbinary_java") "to_string") self.form_pCommandFormInputProcessor))))
(java_overload CommandFormInputProcessor "toString" 0 nil "")
(do
  (set CommandFormInputProcessor.__tostring (fn [self]
      (self:toString))))
CommandFormInputProcessor

