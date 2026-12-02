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
;; package org.allbinary.game.input.event
(var jf_ret_1 false)
(var jf_val_1 nil)
(var jf_pack_1 nil)
(var UpKeyEventHandlerBase {})
(tset package.loaded "org.allbinary.game.input.event.UpKeyEventHandlerBase" UpKeyEventHandlerBase)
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
(var PlayerGameInput (java_lazy "org.allbinary.game.input.PlayerGameInput"))
(var StringMaker (java_lazy "org.allbinary.logic.string.StringMaker"))
(var EventListenerInterface (java_lazy "org.allbinary.logic.util.event.EventListenerInterface"))
(var EventStrings (java_lazy "org.allbinary.logic.util.event.EventStrings"))
(var BasicEventHandler (require "org.allbinary.logic.util.event.handler.BasicEventHandler"))
(var BasicArrayList (java_lazy "org.allbinary.util.BasicArrayList"))
(var BasicArrayListD (java_lazy "org.allbinary.util.BasicArrayListD"))
(var UpKeyEventListenerInterface (java_lazy "org.allbinary.game.input.event.UpKeyEventListenerInterface"))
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
(set UpKeyEventHandlerBase.__index UpKeyEventHandlerBase)
(set UpKeyEventHandlerBase.className "UpKeyEventHandlerBase")
(set UpKeyEventHandlerBase.javaClassName "org.allbinary.game.input.event.UpKeyEventHandlerBase")
(setmetatable UpKeyEventHandlerBase {"__index" BasicEventHandler})
(fn UpKeyEventHandlerBase._init_fields [self]
  (tset self "list" (BasicArrayListD.new)))
(fn UpKeyEventHandlerBase._jinit [self]
  (java_super_init BasicEventHandler self)
  (UpKeyEventHandlerBase._init_fields self)
  self)
(fn UpKeyEventHandlerBase.new [...]
  (var self (setmetatable {} UpKeyEventHandlerBase))
  (UpKeyEventHandlerBase._jinit self ...)
  self)
(fn UpKeyEventHandlerBase.addListener [self playerGameInput]
  (if (not (pick-values 1 (: (. self "list") "contains" playerGameInput)))
    (do
      (: (. self "list") "add" playerGameInput))))
(do
  (java_overload UpKeyEventHandlerBase "addListener" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "PlayerGameInput"))))))
(fn UpKeyEventHandlerBase.removeAllListeners [self]
  (: (. self "list") "clear")
  ((java_super BasicEventHandler "removeAllListeners" 0) self)
  (values))
(java_overload UpKeyEventHandlerBase "removeAllListeners" 0)
(fn UpKeyEventHandlerBase.removeListenerSingleThreaded [self eventListenerInterface]
  (: (. self "list") "remove" eventListenerInterface)
  ((java_super BasicEventHandler "removeListenerSingleThreaded" 1) self eventListenerInterface)
  (values))
(do
  (java_overload UpKeyEventHandlerBase "removeListenerSingleThreaded" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "EventListenerInterface"))))))
(fn UpKeyEventHandlerBase.removeListener [self eventListenerInterface]
  (: (. self "list") "remove" eventListenerInterface)
  ((java_super BasicEventHandler "removeListener" 1) self eventListenerInterface)
  (values))
(do
  (java_overload UpKeyEventHandlerBase "removeListener" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "EventListenerInterface"))))))
(fn UpKeyEventHandlerBase.fireEventForInteger [self eventObject]
  (do
    (var index (: (. self "list") "size"))
    (while (>= ((fn []
      (set index (- index 1))
      index)) 0)
      (var (try_ok try_error try_value) (pcall (fn []
      (var playerGameInput (. (. (. self "list") "objectArray") (+ index 1)))
      (playerGameInput:onUpKeyEvent eventObject)
      (values))))
      (if (not try_ok)
        (do
          (var e try_error)
          (if (not= (type e) "table")
            (do
              (set e ((. (require "java.lang.RuntimeException") "new") (tostring e)))))
          (self.logUtil:put self.commonStrings.EXCEPTION self (. (EventStrings.getInstance) "FIRE_EVENT") e)))))
  (var index 0)
  (var eventListenerInterface nil)
  (while (< index (self.eventListenerInterfaceList:size))
    (var (try_ok try_error try_value) (pcall (fn []
      (set eventListenerInterface (self.eventListenerInterfaceList:get index))
      (self:processForInteger eventObject eventListenerInterface)
      (values))))
    (if (not try_ok)
      (do
        (var e try_error)
        (if (not= (type e) "table")
          (do
            (set e ((. (require "java.lang.RuntimeException") "new") (tostring e)))))
        (self.logUtil:put self.commonStrings.EXCEPTION self (. (EventStrings.getInstance) "FIRE_EVENT") e)))
    (set index (+ index 1))))
(do
  (java_overload UpKeyEventHandlerBase "fireEventForInteger" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (= (math.type java_a1) "integer"))))))
(fn UpKeyEventHandlerBase.processForInteger [self eventObject eventListenerInterface]
  (var upKeyEventListenerInterface eventListenerInterface)
  (upKeyEventListenerInterface:onUpKeyEvent eventObject)
  (values))
(do
  (java_overload UpKeyEventHandlerBase "processForInteger" 2 (fn [java_a1 java_a2]
      (and (and true (or (= java_a1 nil) (= (math.type java_a1) "integer"))) (or (= java_a2 nil) (java_is java_a2 "EventListenerInterface"))))))
(fn UpKeyEventHandlerBase.toString [self]
  (var stringBuffer (StringMaker.new))
  (stringBuffer:append (tostring BasicEventHandler))
  (stringBuffer:append UpKeyEventHandlerBase.TOTAL_LISTENERS)
  (stringBuffer:appendint (: (. self "list") "size"))
  (for [index 0 (- (: (. self "list") "size") 1)]
    (var (try_ok try_error try_value) (pcall (fn []
      (var eventListenerInterface (: (. self "list") "get" index))
      (stringBuffer:append UpKeyEventHandlerBase.LISTENER_LABEL)
      (stringBuffer:append (tostring eventListenerInterface))
      (values))))
    (if (not try_ok)
      (do
        (var e try_error)
        (if (not= (type e) "table")
          (do
            (set e ((. (require "java.lang.RuntimeException") "new") (tostring e)))))
        (self.logUtil:put self.commonStrings.EXCEPTION self self.commonStrings.TOSTRING e))))
  (tostring stringBuffer))
(java_overload UpKeyEventHandlerBase "toString" 0)
(do
  (set UpKeyEventHandlerBase.__tostring (fn [self]
      (self:toString))))
(set UpKeyEventHandlerBase.TOTAL_LISTENERS " Total PlayerGameInput Listeners: ")
(set UpKeyEventHandlerBase.LISTENER_LABEL " PlayerGameInput Listener: ")
UpKeyEventHandlerBase

