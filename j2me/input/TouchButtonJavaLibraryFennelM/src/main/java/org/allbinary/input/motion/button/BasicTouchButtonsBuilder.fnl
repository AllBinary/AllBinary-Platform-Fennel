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
;; package org.allbinary.input.motion.button
(var BasicTouchButtonsBuilder {})
(tset package.loaded "org.allbinary.input.motion.button.BasicTouchButtonsBuilder" BasicTouchButtonsBuilder)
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
(var LogUtil (java_lazy "org.allbinary.logic.communication.log.LogUtil"))
(var BasicArrayList (java_lazy "org.allbinary.util.BasicArrayList"))
(var BasicArrayListD (java_lazy "org.allbinary.util.BasicArrayListD"))
(var BasicArrayListUtil (java_lazy "org.allbinary.util.BasicArrayListUtil"))
(var BaseTouchInput (require "org.allbinary.input.motion.button.BaseTouchInput"))
(var BasicTouchButtonCellPositionFactory (java_lazy "org.allbinary.input.motion.button.BasicTouchButtonCellPositionFactory"))
(var BasicTouchInputFactory (java_lazy "org.allbinary.input.motion.button.BasicTouchInputFactory"))
(var CommonButtons (java_lazy "org.allbinary.input.motion.button.CommonButtons"))
(var TouchButton (java_lazy "org.allbinary.input.motion.button.TouchButton"))
(var TouchButtonDownResource (java_lazy "org.allbinary.input.motion.button.TouchButtonDownResource"))
(var TouchButtonLocationHelper (java_lazy "org.allbinary.input.motion.button.TouchButtonLocationHelper"))
(var TouchButtonTurnLeftResource (java_lazy "org.allbinary.input.motion.button.TouchButtonTurnLeftResource"))
(var TouchButtonTurnRightResource (java_lazy "org.allbinary.input.motion.button.TouchButtonTurnRightResource"))
(var TouchButtonUpResource (java_lazy "org.allbinary.input.motion.button.TouchButtonUpResource"))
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
(set BasicTouchButtonsBuilder.__index BasicTouchButtonsBuilder)
(set BasicTouchButtonsBuilder.className "BasicTouchButtonsBuilder")
(set BasicTouchButtonsBuilder.javaClassName "org.allbinary.input.motion.button.BasicTouchButtonsBuilder")
(setmetatable BasicTouchButtonsBuilder {"__index" BaseTouchInput})
(fn BasicTouchButtonsBuilder._init_fields [self]
  (set self.logUtil (LogUtil.getInstance)))
(fn BasicTouchButtonsBuilder._jinit [self]
  (java_super_init BaseTouchInput self)
  (BasicTouchButtonsBuilder._init_fields self)
  self)
(fn BasicTouchButtonsBuilder.new []
  (BasicTouchButtonsBuilder._jinit (setmetatable {} BasicTouchButtonsBuilder)))
(fn BasicTouchButtonsBuilder.getList [self]
  (var (try_ok try_error try_value) (pcall (fn []
      (self.logUtil:putF self.commonStrings.START self self.commonStrings.CONSTRUCTOR)
      (var list_jf (BasicArrayListD.new))
      (var commonButtons (CommonButtons.getInstance))
      (var touchButtonLocationHelper (TouchButtonLocationHelper.new))
      (var basicTouchButtonCellPositionFactory (BasicTouchButtonCellPositionFactory.new))
      (var UP (TouchButton.createButton (. (BasicTouchInputFactory.getInstance) "UP") (TouchButtonUpResource.getInstance) commonButtons.NORMAL_BUTTON basicTouchButtonCellPositionFactory.SECOND_FROM_BOTTOM_LEFT (touchButtonLocationHelper:getColumnsRemainderHalf) (touchButtonLocationHelper:getRowsRemainderHalf)))
      (var DOWN (TouchButton.createButton (. (BasicTouchInputFactory.getInstance) "DOWN") (TouchButtonDownResource.getInstance) commonButtons.NORMAL_BUTTON basicTouchButtonCellPositionFactory.BOTTOM_LEFT (touchButtonLocationHelper:getColumnsRemainderHalf) (touchButtonLocationHelper:getRowsRemainderHalf)))
      (var LEFT (TouchButton.createButton (. (BasicTouchInputFactory.getInstance) "SPECIAL_BUTTON_FOUR") (TouchButtonTurnLeftResource.getInstance) commonButtons.NORMAL_BUTTON basicTouchButtonCellPositionFactory.BOTTOM_SECOND_FROM_RIGHT (touchButtonLocationHelper:getColumnsRemainderHalf) (touchButtonLocationHelper:getRowsRemainderHalf)))
      (var RIGHT (TouchButton.createButton (. (BasicTouchInputFactory.getInstance) "SPECIAL_BUTTON_THREE") (TouchButtonTurnRightResource.getInstance) commonButtons.NORMAL_BUTTON basicTouchButtonCellPositionFactory.BOTTOM_RIGHT (touchButtonLocationHelper:getColumnsRemainderHalf) (touchButtonLocationHelper:getRowsRemainderHalf)))
      (list_jf:add UP)
      (list_jf:add LEFT)
      (list_jf:add RIGHT)
      (list_jf:add DOWN)
      (do
        (values "__jreturn" list_jf)))))
  (if (not try_ok)
    (do
      (var e try_error)
      (if (not= (type e) "table")
        (do
          (set e ((. (require "java.lang.RuntimeException") "new") (tostring e)))))
      (self.logUtil:put self.commonStrings.EXCEPTION self self.commonStrings.GET_LIST e)
      (: (BasicArrayListUtil.getInstance) "getImmutableInstance"))
    (do
      (if (and try_ok (= try_error "__jreturn"))
        (do
          try_value)
        (values)))))
(java_overload BasicTouchButtonsBuilder "getList" 0)
BasicTouchButtonsBuilder

