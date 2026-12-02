;; 
;; AllBinary Open License Version 1
;; Copyright (c) 2025 AllBinary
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
;; package org.allbinary.game.input.mapping.event
(var NullInputMappingEventListener {})
(tset package.loaded "org.allbinary.game.input.mapping.event.NullInputMappingEventListener" NullInputMappingEventListener)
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
(var AllBinaryEventObject (java_lazy "org.allbinary.logic.util.event.AllBinaryEventObject"))
(var InputMappingEventListenerInterface (require "org.allbinary.game.input.mapping.event.InputMappingEventListenerInterface"))
(var InputMappingEvent (java_lazy "org.allbinary.game.input.mapping.event.InputMappingEvent"))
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
(set NullInputMappingEventListener.__index NullInputMappingEventListener)
(set NullInputMappingEventListener.className "NullInputMappingEventListener")
(set NullInputMappingEventListener.javaClassName "org.allbinary.game.input.mapping.event.NullInputMappingEventListener")
(set NullInputMappingEventListener.java_implements " InputMappingEventListenerInterface ")
(do
  (set NullInputMappingEventListener.java_interfaces (fn []
      [InputMappingEventListenerInterface])))
(fn NullInputMappingEventListener._jinit [self]
  self)
(fn NullInputMappingEventListener.new []
  (NullInputMappingEventListener._jinit (setmetatable {} NullInputMappingEventListener)))
(fn NullInputMappingEventListener.onInputMappingEvent [self inputMappingEvent] nil)
(fn NullInputMappingEventListener.onEvent [self eventObject] nil)
(set NullInputMappingEventListener.NULL_INPUT_MAPPING_EVENT_LISTENER (NullInputMappingEventListener.new))
NullInputMappingEventListener

