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
;; package org.allbinary.game.input
(var MotionJ2MEDefaultGameInputMapping {})
(tset package.loaded "org.allbinary.game.input.MotionJ2MEDefaultGameInputMapping" MotionJ2MEDefaultGameInputMapping)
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
(var GamePersistanceStrings (java_lazy "org.allbinary.game.configuration.persistance.GamePersistanceStrings"))
(var InputToGameKeyMapping (java_lazy "org.allbinary.game.input.mapping.InputToGameKeyMapping"))
(var PersistentInputMapping (require "org.allbinary.game.input.mapping.PersistentInputMapping"))
(var BasicTouchInputFactory (java_lazy "org.allbinary.input.motion.button.BasicTouchInputFactory"))
(var TouchMotionGestureFactory (java_lazy "org.allbinary.input.motion.gesture.TouchMotionGestureFactory"))
(var GameKeyFactory (java_lazy "org.allbinary.game.input.GameKeyFactory"))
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
(set MotionJ2MEDefaultGameInputMapping.__index MotionJ2MEDefaultGameInputMapping)
(set MotionJ2MEDefaultGameInputMapping.className "MotionJ2MEDefaultGameInputMapping")
(set MotionJ2MEDefaultGameInputMapping.javaClassName "org.allbinary.game.input.MotionJ2MEDefaultGameInputMapping")
(setmetatable MotionJ2MEDefaultGameInputMapping {"__index" PersistentInputMapping})
(fn MotionJ2MEDefaultGameInputMapping._jinit [self]
  (java_super_init PersistentInputMapping self (. (GamePersistanceStrings.getInstance) "DEFAULT_INPUT_MAPPING_RECORD_ID"))
  (var inputToGameKeyMapping (self:getInputMapping))
  (var gameKeyFactory (GameKeyFactory.getInstance))
  (inputToGameKeyMapping:add gameKeyFactory.UP gameKeyFactory.KEY_NUM2)
  (inputToGameKeyMapping:add gameKeyFactory.LEFT gameKeyFactory.KEY_NUM4)
  (inputToGameKeyMapping:add gameKeyFactory.RIGHT gameKeyFactory.KEY_NUM6)
  (inputToGameKeyMapping:add gameKeyFactory.DOWN gameKeyFactory.KEY_NUM8)
  (inputToGameKeyMapping:add gameKeyFactory.KEY_NUM1 gameKeyFactory.GAME_A)
  (inputToGameKeyMapping:add gameKeyFactory.KEY_NUM3 gameKeyFactory.GAME_B)
  (inputToGameKeyMapping:add gameKeyFactory.KEY_NUM7 gameKeyFactory.GAME_C)
  (inputToGameKeyMapping:add gameKeyFactory.KEY_NUM9 gameKeyFactory.GAME_D)
  (inputToGameKeyMapping:add gameKeyFactory.LEVEL_DOWN gameKeyFactory.LEVEL_DOWN)
  (inputToGameKeyMapping:add gameKeyFactory.LEVEL_UP gameKeyFactory.LEVEL_UP)
  (inputToGameKeyMapping:add gameKeyFactory.UP gameKeyFactory.UP)
  (inputToGameKeyMapping:add gameKeyFactory.DOWN gameKeyFactory.DOWN)
  (inputToGameKeyMapping:add gameKeyFactory.LEFT gameKeyFactory.LEFT)
  (inputToGameKeyMapping:add gameKeyFactory.RIGHT gameKeyFactory.RIGHT)
  (inputToGameKeyMapping:add gameKeyFactory.KEY_POUND gameKeyFactory.KEY_POUND)
  (inputToGameKeyMapping:add gameKeyFactory.KEY_STAR gameKeyFactory.KEY_STAR)
  (inputToGameKeyMapping:add gameKeyFactory.KEY_NUM1 gameKeyFactory.KEY_NUM1)
  (inputToGameKeyMapping:add gameKeyFactory.KEY_NUM3 gameKeyFactory.KEY_NUM3)
  (inputToGameKeyMapping:add gameKeyFactory.KEY_NUM5 gameKeyFactory.KEY_NUM5)
  (inputToGameKeyMapping:add gameKeyFactory.KEY_NUM7 gameKeyFactory.KEY_NUM7)
  (inputToGameKeyMapping:add gameKeyFactory.KEY_NUM9 gameKeyFactory.KEY_NUM9)
  (inputToGameKeyMapping:add gameKeyFactory.KEY_NUM0 gameKeyFactory.KEY_NUM0)
  (inputToGameKeyMapping:add gameKeyFactory.KEY_NUM1 gameKeyFactory.FIRE)
  (inputToGameKeyMapping:add gameKeyFactory.UP (. (TouchMotionGestureFactory.getInstance) "UP"))
  (inputToGameKeyMapping:add gameKeyFactory.DOWN (. (TouchMotionGestureFactory.getInstance) "DOWN"))
  (inputToGameKeyMapping:add gameKeyFactory.LEFT (. (TouchMotionGestureFactory.getInstance) "LEFT"))
  (inputToGameKeyMapping:add gameKeyFactory.RIGHT (. (TouchMotionGestureFactory.getInstance) "RIGHT"))
  (var basicTouchInputFactory (BasicTouchInputFactory.getInstance))
  (inputToGameKeyMapping:add gameKeyFactory.UP basicTouchInputFactory.UP)
  (inputToGameKeyMapping:add gameKeyFactory.LEFT basicTouchInputFactory.LEFT)
  (inputToGameKeyMapping:add gameKeyFactory.RIGHT basicTouchInputFactory.RIGHT)
  (inputToGameKeyMapping:add gameKeyFactory.DOWN basicTouchInputFactory.DOWN)
  (inputToGameKeyMapping:add gameKeyFactory.KEY_NUM0 basicTouchInputFactory.SPECIAL_BUTTON_FIVE)
  (inputToGameKeyMapping:add gameKeyFactory.KEY_NUM7 basicTouchInputFactory.SPECIAL_BUTTON_FOUR)
  (inputToGameKeyMapping:add gameKeyFactory.KEY_NUM9 basicTouchInputFactory.SPECIAL_BUTTON_THREE)
  (inputToGameKeyMapping:add gameKeyFactory.KEY_NUM1 basicTouchInputFactory.SPECIAL_BUTTON_TWO)
  (inputToGameKeyMapping:add gameKeyFactory.KEY_NUM3 basicTouchInputFactory.SPECIAL_BUTTON_ONE)
  (inputToGameKeyMapping:add gameKeyFactory.KEY_NUM2 basicTouchInputFactory.SPECIAL_BUTTON_SIX)
  self)
(fn MotionJ2MEDefaultGameInputMapping.new [...]
  (var self (setmetatable {} MotionJ2MEDefaultGameInputMapping))
  (MotionJ2MEDefaultGameInputMapping._jinit self ...)
  self)
MotionJ2MEDefaultGameInputMapping

