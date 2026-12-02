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
;; package org.allbinary.game.midlet
(var DemoGameMidletEventListener {})
(tset package.loaded "org.allbinary.game.midlet.DemoGameMidletEventListener" DemoGameMidletEventListener)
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
(var EventListenerInterface (require "org.allbinary.logic.util.event.EventListenerInterface"))
(var DemoGameMidletEvent (java_lazy "org.allbinary.game.midlet.DemoGameMidletEvent"))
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
(set DemoGameMidletEventListener.__index DemoGameMidletEventListener)
(set DemoGameMidletEventListener.className "DemoGameMidletEventListener")
(set DemoGameMidletEventListener.javaClassName "org.allbinary.game.midlet.DemoGameMidletEventListener")
(setmetatable DemoGameMidletEventListener {"__index" EventListenerInterface})
(do
  (set DemoGameMidletEventListener.java_interfaces (fn []
      [EventListenerInterface])))
(fn DemoGameMidletEventListener.onDemoStart [self]
  (error "abstract method onDemoStart")
  (values))
(fn DemoGameMidletEventListener.onGameStart [self]
  (error "abstract method onGameStart")
  (values))
(fn DemoGameMidletEventListener.onDemoGameMidletEvent [self demoGameMidletEvent]
  (error "abstract method onDemoGameMidletEvent")
  (values))
DemoGameMidletEventListener

