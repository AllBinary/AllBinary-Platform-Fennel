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
(var FormInputProcessor {})
(tset package.loaded "org.allbinary.game.displayable.canvas.FormInputProcessor" FormInputProcessor)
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
(var Input (java_lazy "org.allbinary.game.input.Input"))
(var InputFactory (java_lazy "org.allbinary.game.input.InputFactory"))
(var InputProcessor (require "org.allbinary.game.input.InputProcessor"))
(var PlatformKeyFactory (java_lazy "org.allbinary.game.input.PlatformKeyFactory"))
(var DownKeyEventHandler (java_lazy "org.allbinary.game.input.event.DownKeyEventHandler"))
(var GameKeyEvent (java_lazy "org.allbinary.game.input.event.GameKeyEvent"))
(var GameKeyEventFactory (java_lazy "org.allbinary.game.input.event.GameKeyEventFactory"))
(var UpGameKeyEventHandler (java_lazy "org.allbinary.game.input.event.UpGameKeyEventHandler"))
(var LogUtil (java_lazy "org.allbinary.logic.communication.log.LogUtil"))
(var PreLogUtil (java_lazy "org.allbinary.logic.communication.log.PreLogUtil"))
(var StringMaker (java_lazy "org.allbinary.logic.string.StringMaker"))
(var CommonSeps (java_lazy "org.allbinary.string.CommonSeps"))
(var CommonStrings (java_lazy "org.allbinary.string.CommonStrings"))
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
(set FormInputProcessor.__index FormInputProcessor)
(set FormInputProcessor.className "FormInputProcessor")
(set FormInputProcessor.javaClassName "org.allbinary.game.displayable.canvas.FormInputProcessor")
(setmetatable FormInputProcessor {"__index" InputProcessor})
(fn FormInputProcessor._init_fields [self]
  (set self.logUtil (LogUtil.getInstance))
  (set self.commonStrings (CommonStrings.getInstance))
  (set self.gameKeyEventFactory (GameKeyEventFactory.getInstance))
  (set self.downKeyEventHandler (DownKeyEventHandler.getInstance))
  (set self.upGameKeyEventHandler (UpGameKeyEventHandler.getInstance))
  (set self.inputFactory (InputFactory.getInstance))
  (set self.platformKeyFactory (PlatformKeyFactory.getInstance))
  (if (= self.allBinaryGameCanvas nil)
    (do
      (set self.allBinaryGameCanvas nil))))
(fn FormInputProcessor._jinit [self allBinaryGameCanvas]
  (java_super_init InputProcessor self)
  (FormInputProcessor._init_fields self)
  (set self.allBinaryGameCanvas allBinaryGameCanvas)
  self)
(fn FormInputProcessor.new [...]
  (var self (setmetatable {} FormInputProcessor))
  (FormInputProcessor._jinit self ...)
  self)
(fn FormInputProcessor.keyPressedByDevice [self keyCode deviceId]
  (var (try_ok try_error try_value) (pcall (fn []
      (PreLogUtil.put (tostring (: (: (: (: (: (StringMaker.new) "append" self.inputFactory.KEY_CODE_LABEL) "appendint" keyCode) "append" (. (CommonSeps.getInstance) "SPACE")) "append" self.inputFactory.DEVICE_ID_LABEL) "appendint" deviceId)) self self.gameInputStrings.KEY_PRESSED)
      (var input (self.inputFactory:getInstanceById keyCode))
      (var gameKeyEvent (self.gameKeyEventFactory:getInstanceForInput self.allBinaryGameCanvas input))
      (self.downKeyEventHandler:fireEventForGameKeyEvent gameKeyEvent)
      (values))))
  (if (not try_ok)
    (do
      (var e try_error)
      (if (not= (type e) "table")
        (do
          (set e ((. (require "java.lang.RuntimeException") "new") (tostring e)))))
      (self.logUtil:put self.commonStrings.EXCEPTION self self.gameInputStrings.ADD_KEY_EVENT e))))
(do
  (java_overload FormInputProcessor "keyPressedByDevice" 2 (fn [java_a1 java_a2]
      (and (and true (= (type java_a1) "number")) (= (type java_a2) "number")))))
(fn FormInputProcessor.keyReleasedByDevice [self canvas keyCode deviceId]
  (var (try_ok try_error try_value) (pcall (fn []
      (var input (self.inputFactory:getInstanceById keyCode))
      (if (self.platformKeyFactory:isEnter input)
        (do
          (PreLogUtil.put (tostring (: (: (: (: (: (StringMaker.new) "append" self.inputFactory.KEY_CODE_LABEL) "appendint" keyCode) "append" (. (CommonSeps.getInstance) "SPACE")) "append" self.inputFactory.DEVICE_ID_LABEL) "appendint" deviceId)) self self.gameInputStrings.KEY_RELEASED)
          (var gameKey (. (GameKeyFactory.getInstance) "KEY_NUM0"))
          (var gameKeyEventSourceInterface canvas)
          (var gameKeyEvent (self.gameKeyEventFactory:getInstanceForInput gameKeyEventSourceInterface gameKey))
          (self.upGameKeyEventHandler:fireEvent gameKeyEvent)
          (: (self.upGameKeyEventHandler:getInstanceForDevice deviceId) "fireEvent" gameKeyEvent))))))
  (if (not try_ok)
    (do
      (var e try_error)
      (if (not= (type e) "table")
        (do
          (set e ((. (require "java.lang.RuntimeException") "new") (tostring e)))))
      (self.logUtil:put self.commonStrings.EXCEPTION self self.gameInputStrings.ADD_KEY_EVENT e))))
(do
  (java_overload FormInputProcessor "keyReleasedByDevice" 3 (fn [java_a1 java_a2 java_a3]
      (and (and (and true (or (= java_a1 nil) (java_is java_a1 "Canvas"))) (= (type java_a2) "number")) (= (type java_a3) "number")))))
FormInputProcessor

