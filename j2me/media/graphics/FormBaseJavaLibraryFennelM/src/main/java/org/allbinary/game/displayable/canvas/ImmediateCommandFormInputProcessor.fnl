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
(var ImmediateCommandFormInputProcessor {})
(tset package.loaded "org.allbinary.game.displayable.canvas.ImmediateCommandFormInputProcessor" ImmediateCommandFormInputProcessor)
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
(var GameKeyEvent (java_lazy "org.allbinary.game.input.event.GameKeyEvent"))
(var ScrollSelectionForm (java_lazy "org.allbinary.graphics.form.ScrollSelectionForm"))
(var MotionGestureEvent (java_lazy "org.allbinary.input.motion.gesture.observer.MotionGestureEvent"))
(var TimeDelayHelper (java_lazy "org.allbinary.time.TimeDelayHelper"))
(var BasicArrayList (java_lazy "org.allbinary.util.BasicArrayList"))
(var CommandFormInputProcessor (require "org.allbinary.game.displayable.canvas.CommandFormInputProcessor"))
(var GameCommandCanvas (java_lazy "org.allbinary.game.displayable.canvas.GameCommandCanvas"))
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
(set ImmediateCommandFormInputProcessor.__index ImmediateCommandFormInputProcessor)
(set ImmediateCommandFormInputProcessor.className "ImmediateCommandFormInputProcessor")
(set ImmediateCommandFormInputProcessor.javaClassName "org.allbinary.game.displayable.canvas.ImmediateCommandFormInputProcessor")
(setmetatable ImmediateCommandFormInputProcessor {"__index" CommandFormInputProcessor})
(fn ImmediateCommandFormInputProcessor._init_fields [self]
  (set self.timeHelper (TimeDelayHelper.new 25))
  (if (= self.gameCommandCanvas nil)
    (do
      (set self.gameCommandCanvas nil))))
(fn ImmediateCommandFormInputProcessor._jinit [self gameKeyEventList playerInputId gameCommandCanvas form]
  (java_super_init CommandFormInputProcessor self gameKeyEventList playerInputId gameCommandCanvas form)
  (ImmediateCommandFormInputProcessor._init_fields self)
  (set self.gameCommandCanvas gameCommandCanvas)
  self)
(fn ImmediateCommandFormInputProcessor.new [...]
  (var self (setmetatable {} ImmediateCommandFormInputProcessor))
  (ImmediateCommandFormInputProcessor._jinit self ...)
  self)
(fn ImmediateCommandFormInputProcessor.onPressGameKeyEvent [self gameKeyEvent]
  (var (try_ok try_error try_value) (pcall (fn []
      ((java_super CommandFormInputProcessor "onPressGameKeyEvent" 1) self gameKeyEvent)
      (if (self.timeHelper:isTimeTNT)
        (do
          (self:processInputList)
          (self.gameCommandCanvas.repaintBehavior:onChangeRepaint (self:getCanvas)))))))
  (if (not try_ok)
    (do
      (var e try_error)
      (if (not= (type e) "table")
        (do
          (set e ((. (require "java.lang.RuntimeException") "new") (tostring e)))))
      (self.logUtil:put self.commonStrings.EXCEPTION self self.gameInputStrings.ON_PRESS_GAME_KEY e))))
(do
  (java_overload ImmediateCommandFormInputProcessor "onPressGameKeyEvent" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "GameKeyEvent"))))))
(fn ImmediateCommandFormInputProcessor.onDownGameKeyEvent [self gameKeyEvent]
  (var (try_ok try_error try_value) (pcall (fn []
      ((java_super CommandFormInputProcessor "onDownGameKeyEvent" 1) self gameKeyEvent)
      (if (self.timeHelper:isTimeTNT)
        (do
          (self:processInputList)
          (self.gameCommandCanvas.repaintBehavior:onChangeRepaint (self:getCanvas)))))))
  (if (not try_ok)
    (do
      (var e try_error)
      (if (not= (type e) "table")
        (do
          (set e ((. (require "java.lang.RuntimeException") "new") (tostring e)))))
      (self.logUtil:put self.commonStrings.EXCEPTION self self.gameInputStrings.ON_DOWN_GAME_KEY e))))
(do
  (java_overload ImmediateCommandFormInputProcessor "onDownGameKeyEvent" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "GameKeyEvent"))))))
(fn ImmediateCommandFormInputProcessor.onUpGameKeyEvent [self gameKeyEvent]
  (var (try_ok try_error try_value) (pcall (fn []
      ((java_super CommandFormInputProcessor "onUpGameKeyEvent" 1) self gameKeyEvent)
      (if (self.timeHelper:isTimeTNT)
        (do
          (self:processInputList)
          (self.gameCommandCanvas.repaintBehavior:onChangeRepaint (self:getCanvas)))))))
  (if (not try_ok)
    (do
      (var e try_error)
      (if (not= (type e) "table")
        (do
          (set e ((. (require "java.lang.RuntimeException") "new") (tostring e)))))
      (self.logUtil:put self.commonStrings.EXCEPTION self self.gameInputStrings.ON_UP_GAME_KEY e))))
(do
  (java_overload ImmediateCommandFormInputProcessor "onUpGameKeyEvent" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "GameKeyEvent"))))))
(fn ImmediateCommandFormInputProcessor.onMotionGestureEvent [self motionGestureEvent]
  (var (try_ok try_error try_value) (pcall (fn []
      ((java_super CommandFormInputProcessor "onMotionGestureEvent" 1) self motionGestureEvent)
      (if (self.timeHelper:isTimeTNT)
        (do
          (self:processInputList)
          (self.gameCommandCanvas.repaintBehavior:onChangeRepaint (self:getCanvas)))))))
  (if (not try_ok)
    (do
      (var e try_error)
      (if (not= (type e) "table")
        (do
          (set e ((. (require "java.lang.RuntimeException") "new") (tostring e)))))
      (self.logUtil:put self.commonStrings.EXCEPTION self "onMotionGestureEvent" e))))
(do
  (java_overload ImmediateCommandFormInputProcessor "onMotionGestureEvent" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "MotionGestureEvent"))))))
ImmediateCommandFormInputProcessor

