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
(var GameKeyEvent {})
(tset package.loaded "org.allbinary.game.input.event.GameKeyEvent" GameKeyEvent)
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
(var NullUtil (java_lazy "org.allbinary.logic.NullUtil"))
(var StringMaker (java_lazy "org.allbinary.logic.string.StringMaker"))
(var AllBinaryEventObject (require "org.allbinary.logic.util.event.AllBinaryEventObject"))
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
(set GameKeyEvent.__index GameKeyEvent)
(set GameKeyEvent.className "GameKeyEvent")
(set GameKeyEvent.javaClassName "org.allbinary.game.input.event.GameKeyEvent")
(setmetatable GameKeyEvent {"__index" AllBinaryEventObject})
(fn GameKeyEvent._init_fields [self]
  (if (= self.sourceId nil)
    (do
      (set self.sourceId 0)))
  (if (= self.repeated nil)
    (do
      (set self.repeated false)))
  (if (= self.key nil)
    (do
      (set self.key 0)))
  (if (= self.gameActionKey nil)
    (do
      (set self.gameActionKey 0)))
  (if (= self.originalKey nil)
    (do
      (set self.originalKey 0))))
(fn GameKeyEvent.createEvent [anyType sourceId key]
  (GameKeyEvent.new anyType sourceId 0 0 key false))
(fn GameKeyEvent._jinit [self anyType sourceId originalKey gameActionKey key repeated]
  (java_super_init AllBinaryEventObject self anyType)
  (GameKeyEvent._init_fields self)
  (set self.sourceId sourceId)
  (self:setOriginalKey originalKey)
  (set self.key key)
  (self:setGameActionKey gameActionKey)
  (self:setRepeatEvents repeated)
  self)
(fn GameKeyEvent.new [...]
  (var self (setmetatable {} GameKeyEvent))
  (GameKeyEvent._jinit self ...)
  self)
(fn GameKeyEvent.init [self anyType]
  (self:setSource anyType)
  (values))
(java_overload GameKeyEvent "init" 1)
(fn GameKeyEvent.setRepeatEvents [self repeated]
  (set self.repeated repeated))
(do
  (java_overload GameKeyEvent "setRepeatEvents" 1 (fn [java_a1]
      (and true (= (type java_a1) "boolean")))))
(fn GameKeyEvent.hasRepeatEvents [self]
  self.repeated)
(java_overload GameKeyEvent "hasRepeatEvents" 0)
(fn GameKeyEvent.getKey [self]
  self.key)
(java_overload GameKeyEvent "getKey" 0)
(fn GameKeyEvent.toString [self]
  (var stringBuffer (StringMaker.new))
  (stringBuffer:append "\nKey: ")
  (stringBuffer:appendint (self:getKey))
  (tostring stringBuffer))
(java_overload GameKeyEvent "toString" 0)
(do
  (set GameKeyEvent.__tostring (fn [self]
      (self:toString))))
(fn GameKeyEvent.getOriginalKey [self]
  self.originalKey)
(java_overload GameKeyEvent "getOriginalKey" 0)
(fn GameKeyEvent.setOriginalKey [self originalKey]
  (set self.originalKey originalKey))
(do
  (java_overload GameKeyEvent "setOriginalKey" 1 (fn [java_a1]
      (and true (= (type java_a1) "number")))))
(fn GameKeyEvent.getGameActionKey [self]
  self.gameActionKey)
(java_overload GameKeyEvent "getGameActionKey" 0)
(fn GameKeyEvent.setGameActionKey [self gameActionKey]
  (set self.gameActionKey gameActionKey))
(do
  (java_overload GameKeyEvent "setGameActionKey" 1 (fn [java_a1]
      (and true (= (type java_a1) "number")))))
(fn GameKeyEvent.getSourceId [self]
  self.sourceId)
(java_overload GameKeyEvent "getSourceId" 0)
(set GameKeyEvent.NONE (GameKeyEvent.new (. (NullUtil.getInstance) "NULL_OBJECT") (- 1) (- 1) (- 1) (- 1) false))
GameKeyEvent

