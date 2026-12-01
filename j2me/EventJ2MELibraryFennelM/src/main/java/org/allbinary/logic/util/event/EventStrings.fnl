;; 
;; AllBinary Open License Version 1
;; Copyright (c) 2022 AllBinary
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
;; package org.allbinary.logic.util.event
(var EventStrings {})
(tset package.loaded "org.allbinary.logic.util.event.EventStrings" EventStrings)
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
(set EventStrings.__index EventStrings)
(set EventStrings.className "EventStrings")
(set EventStrings.javaClassName "org.allbinary.logic.util.event.EventStrings")
(fn EventStrings._init_fields [self]
  (set self.PERFORMANCE_MESSAGE "Use Custom onEvent Methods for needed optimization")
  (set self.TOTAL_LISTENERS "Total Listeners: ")
  (set self.LISTENER_LABEL " Listener: ")
  (set self.FIRE_EVENT "fireEvent"))
(fn EventStrings._jinit [self]
  (EventStrings._init_fields self)
  self)
(fn EventStrings.new []
  (EventStrings._jinit (setmetatable {} EventStrings)))
(fn EventStrings.getInstance []
  EventStrings.instance_f)
(set EventStrings.instance_f (EventStrings.new))
EventStrings

