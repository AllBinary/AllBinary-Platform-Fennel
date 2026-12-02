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
;; package org.allbinary.game.input.motion.action
(var GameKeyCompleteMotionGestureInputEvent {})
(tset package.loaded "org.allbinary.game.input.motion.action.GameKeyCompleteMotionGestureInputEvent" GameKeyCompleteMotionGestureInputEvent)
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
(var CompleteMotionGestureInputEvent (require "org.allbinary.game.input.CompleteMotionGestureInputEvent"))
(var GameKey (java_lazy "org.allbinary.game.input.GameKey"))
(var GameKeyEventSourceInterface (java_lazy "org.allbinary.game.input.GameKeyEventSourceInterface"))
(var GameKeyEvent (java_lazy "org.allbinary.game.input.event.GameKeyEvent"))
(var GameKeyEventFactory (java_lazy "org.allbinary.game.input.event.GameKeyEventFactory"))
(var InputToGameKeyMapping (java_lazy "org.allbinary.game.input.mapping.InputToGameKeyMapping"))
(var MotionGestureInput (java_lazy "org.allbinary.input.motion.gesture.MotionGestureInput"))
(var CommonStrings (java_lazy "org.allbinary.string.CommonStrings"))
(var GameKeyCompleteMotionGestureInputEventFactory (java_lazy "org.allbinary.game.input.motion.action.GameKeyCompleteMotionGestureInputEventFactory"))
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
(set GameKeyCompleteMotionGestureInputEvent.__index GameKeyCompleteMotionGestureInputEvent)
(set GameKeyCompleteMotionGestureInputEvent.className "GameKeyCompleteMotionGestureInputEvent")
(set GameKeyCompleteMotionGestureInputEvent.javaClassName "org.allbinary.game.input.motion.action.GameKeyCompleteMotionGestureInputEvent")
(setmetatable GameKeyCompleteMotionGestureInputEvent {"__index" CompleteMotionGestureInputEvent})
(set GameKeyCompleteMotionGestureInputEvent.java_implements " GameKeyEventSourceInterface ")
(do
  (set GameKeyCompleteMotionGestureInputEvent.java_interfaces (fn []
      [GameKeyEventSourceInterface])))
(fn GameKeyCompleteMotionGestureInputEvent._init_fields [self]
  (set self.gameKeyEventFactory (GameKeyEventFactory.getInstance))
  (set self.SOURCE_ID self.gameKeyEventFactory.MOTION_GESTURE_SOURCE_ID)
  (set self.gameKey GameKey.NULL_GAME_KEY)
  (set self.gameKeyEvent GameKeyEvent.NONE)
  (if (= self.inputToGameKeyMapping nil)
    (do
      (set self.inputToGameKeyMapping nil))))
(fn GameKeyCompleteMotionGestureInputEvent._jinit [self name motionGestureInput inputToGameKeyMapping]
  (java_super_init CompleteMotionGestureInputEvent self name motionGestureInput)
  (GameKeyCompleteMotionGestureInputEvent._init_fields self)
  (set self.inputToGameKeyMapping inputToGameKeyMapping)
  (: (GameKeyCompleteMotionGestureInputEventFactory.getInstance) "add" self)
  (self:update)
  self)
(fn GameKeyCompleteMotionGestureInputEvent.new [...]
  (var self (setmetatable {} GameKeyCompleteMotionGestureInputEvent))
  (GameKeyCompleteMotionGestureInputEvent._jinit self ...)
  self)
(fn GameKeyCompleteMotionGestureInputEvent.getSourceId [self]
  self.SOURCE_ID)
(java_overload GameKeyCompleteMotionGestureInputEvent "getSourceId" 0)
(fn GameKeyCompleteMotionGestureInputEvent.update [self]
  (var (try_ok try_error try_value) (pcall (fn []
      (self:setGameKey (self.inputToGameKeyMapping:getInstance (: (self:getMotionGestureInput) "getId")))
      (self:setGameKeyEvent (self.gameKeyEventFactory:getInstanceForInput self (self:getGameKey)))
      (values))))
  (if (not try_ok)
    (do
      (var e try_error)
      (if (not= (type e) "table")
        (do
          (set e ((. (require "java.lang.RuntimeException") "new") (tostring e)))))
      (var commonStrings (CommonStrings.getInstance))
      (self.logUtil:put commonStrings.EXCEPTION self commonStrings.UPDATE e))))
(java_overload GameKeyCompleteMotionGestureInputEvent "update" 0)
(fn GameKeyCompleteMotionGestureInputEvent.setGameKeyEvent [self gameKeyEvent]
  (set self.gameKeyEvent gameKeyEvent))
(do
  (java_overload GameKeyCompleteMotionGestureInputEvent "setGameKeyEvent" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "GameKeyEvent"))))))
(fn GameKeyCompleteMotionGestureInputEvent.getGameKeyEvent [self]
  self.gameKeyEvent)
(java_overload GameKeyCompleteMotionGestureInputEvent "getGameKeyEvent" 0)
(fn GameKeyCompleteMotionGestureInputEvent.setGameKey [self gameKey]
  (set self.gameKey gameKey))
(do
  (java_overload GameKeyCompleteMotionGestureInputEvent "setGameKey" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "GameKey"))))))
(fn GameKeyCompleteMotionGestureInputEvent.getGameKey [self]
  self.gameKey)
(java_overload GameKeyCompleteMotionGestureInputEvent "getGameKey" 0)
GameKeyCompleteMotionGestureInputEvent

