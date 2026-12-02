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
(var GameCanvasInputProcessor {})
(tset package.loaded "org.allbinary.game.displayable.canvas.GameCanvasInputProcessor" GameCanvasInputProcessor)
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
(var GameKey (java_lazy "org.allbinary.game.input.GameKey"))
(var GameKeyEventSourceInterface (java_lazy "org.allbinary.game.input.GameKeyEventSourceInterface"))
(var GameKeyFactory (java_lazy "org.allbinary.game.input.GameKeyFactory"))
(var InputProcessor (require "org.allbinary.game.input.InputProcessor"))
(var PlatformInputMappingFactory (java_lazy "org.allbinary.game.input.PlatformInputMappingFactory"))
(var DownGameKeyEventHandler (java_lazy "org.allbinary.game.input.event.DownGameKeyEventHandler"))
(var DownKeyEventHandler (java_lazy "org.allbinary.game.input.event.DownKeyEventHandler"))
(var GameKeyEvent (java_lazy "org.allbinary.game.input.event.GameKeyEvent"))
(var GameKeyEventFactory (java_lazy "org.allbinary.game.input.event.GameKeyEventFactory"))
(var UpGameKeyEventHandler (java_lazy "org.allbinary.game.input.event.UpGameKeyEventHandler"))
(var InputToGameKeyMapping (java_lazy "org.allbinary.game.input.mapping.InputToGameKeyMapping"))
(var LogUtil (java_lazy "org.allbinary.logic.communication.log.LogUtil"))
(var SmallIntegerSingletonFactory (java_lazy "org.allbinary.logic.math.SmallIntegerSingletonFactory"))
(var StringMaker (java_lazy "org.allbinary.logic.string.StringMaker"))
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
(set GameCanvasInputProcessor.__index GameCanvasInputProcessor)
(set GameCanvasInputProcessor.className "GameCanvasInputProcessor")
(set GameCanvasInputProcessor.javaClassName "org.allbinary.game.displayable.canvas.GameCanvasInputProcessor")
(setmetatable GameCanvasInputProcessor {"__index" InputProcessor})
(fn GameCanvasInputProcessor._init_fields [self]
  (set self.logUtil (LogUtil.getInstance))
  (if (= self.allBinaryGameCanvas nil)
    (do
      (set self.allBinaryGameCanvas nil)))
  (set self.downGameKeyEventHandler (DownGameKeyEventHandler.getInstance))
  (set self.upGameKeyEventHandler (UpGameKeyEventHandler.getInstance))
  (set self.downKeyEventHandler (DownKeyEventHandler.getInstance))
  (set self.smallIntegerSingletonFactory (SmallIntegerSingletonFactory.getInstance))
  (set self.inputToGameKeyMapping (: (: (PlatformInputMappingFactory.getInstance) "getPersistentInputMappingInstance") "getInputMapping"))
  (set self.NONE (. (GameKeyFactory.getInstance) "NONE"))
  (set self.gameKeyEventFactory (GameKeyEventFactory.getInstance)))
(fn GameCanvasInputProcessor._jinit [self allBinaryGameCanvas]
  (java_super_init InputProcessor self)
  (GameCanvasInputProcessor._init_fields self)
  (set self.allBinaryGameCanvas allBinaryGameCanvas)
  (self.inputToGameKeyMapping:init self.allBinaryGameCanvas)
  self)
(fn GameCanvasInputProcessor.new [...]
  (var self (setmetatable {} GameCanvasInputProcessor))
  (GameCanvasInputProcessor._jinit self ...)
  self)
(fn GameCanvasInputProcessor.keyPressedByDevice [self keyCode deviceId]
  (var (try_ok try_error try_value) (pcall (fn []
      (var gameKey (self.inputToGameKeyMapping:getInstanceForCanvas self.allBinaryGameCanvas keyCode))
      (if (not (rawequal gameKey self.NONE))
        (do
          (var gameKeyEvent (self.gameKeyEventFactory:getInstanceForInput self.allBinaryGameCanvas gameKey))
          (self.downGameKeyEventHandler:fireEvent gameKeyEvent)
          (: (self.downGameKeyEventHandler:getInstanceForDevice deviceId) "fireEvent" gameKeyEvent))
        (do
          (self.logUtil:putF (tostring (: (: (StringMaker.new) "append" self.gameInputStrings.NO_KEY) "appendint" keyCode)) self self.gameInputStrings.ADD_KEY_EVENT)))
      (var keyCodeAsInteger (self.smallIntegerSingletonFactory:getAtNoThrow keyCode))
      (self.downKeyEventHandler:fireEventI keyCodeAsInteger)
      (: (self.downKeyEventHandler:getInstanceForDevice deviceId) "fireEventI" keyCodeAsInteger)
      (values))))
  (if (not try_ok)
    (do
      (var e try_error)
      (if (not= (type e) "table")
        (do
          (set e ((. (require "java.lang.RuntimeException") "new") (tostring e)))))
      (self.logUtil:put "Key Event Error" self self.gameInputStrings.ADD_KEY_EVENT e))))
(do
  (java_overload GameCanvasInputProcessor "keyPressedByDevice" 2 (fn [java_a1 java_a2]
      (and (and true (= (type java_a1) "number")) (= (type java_a2) "number")))))
(fn GameCanvasInputProcessor.keyReleasedByDevice [self canvas keyCode deviceId]
  (self:removeGameKeyEvent canvas keyCode deviceId false)
  (values))
(do
  (java_overload GameCanvasInputProcessor "keyReleasedByDevice" 3 (fn [java_a1 java_a2 java_a3]
      (and (and (and true (or (= java_a1 nil) (java_is java_a1 "Canvas"))) (= (type java_a2) "number")) (= (type java_a3) "number")))))
(fn GameCanvasInputProcessor.removeGameKeyEvent [self canvas keyCode deviceId repeated]
  (var (try_ok try_error try_value) (pcall (fn []
      (var gameKey (self.inputToGameKeyMapping:getInstanceForCanvas canvas keyCode))
      (if (not (rawequal gameKey self.NONE))
        (do
          (var gameKeyEventSourceInterface canvas)
          (var gameKeyEvent (self.gameKeyEventFactory:getInstanceForInput gameKeyEventSourceInterface gameKey))
          (self.upGameKeyEventHandler:fireEvent gameKeyEvent)
          (: (self.upGameKeyEventHandler:getInstanceForDevice deviceId) "fireEvent" gameKeyEvent))
        (do
          (self.logUtil:putF (tostring (: (: (StringMaker.new) "append" self.gameInputStrings.NO_KEY) "appendint" keyCode)) self self.gameInputStrings.REMOVE_KEY_EVENT))))))
  (if (not try_ok)
    (do
      (var e try_error)
      (if (not= (type e) "table")
        (do
          (set e ((. (require "java.lang.RuntimeException") "new") (tostring e)))))
      (self.logUtil:put "Key Event Error" self self.gameInputStrings.REMOVE_KEY_EVENT e))))
(do
  (java_overload GameCanvasInputProcessor "removeGameKeyEvent" 4 (fn [java_a1 java_a2 java_a3 java_a4]
      (and (and (and (and true (or (= java_a1 nil) (java_is java_a1 "Canvas"))) (= (type java_a2) "number")) (= (type java_a3) "number")) (= (type java_a4) "boolean")))))
GameCanvasInputProcessor

