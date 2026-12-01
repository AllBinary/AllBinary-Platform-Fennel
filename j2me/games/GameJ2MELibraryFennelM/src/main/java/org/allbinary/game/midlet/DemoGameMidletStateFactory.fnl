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
(var DemoGameMidletStateFactory {})
(tset package.loaded "org.allbinary.game.midlet.DemoGameMidletStateFactory" DemoGameMidletStateFactory)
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
(var DemoGameMidletState (java_lazy "org.allbinary.game.midlet.DemoGameMidletState"))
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
(set DemoGameMidletStateFactory.__index DemoGameMidletStateFactory)
(set DemoGameMidletStateFactory.className "DemoGameMidletStateFactory")
(set DemoGameMidletStateFactory.javaClassName "org.allbinary.game.midlet.DemoGameMidletStateFactory")
(fn DemoGameMidletStateFactory._init_fields [self]
  (set self.NONE (DemoGameMidletState.new))
  (set self.START_DEMO (DemoGameMidletState.new))
  (set self.START_GAME (DemoGameMidletState.new))
  (set self.START_INPUT_MAPPING (DemoGameMidletState.new)))
(fn DemoGameMidletStateFactory._jinit [self]
  (DemoGameMidletStateFactory._init_fields self)
  self)
(fn DemoGameMidletStateFactory.new [...]
  (var self (setmetatable {} DemoGameMidletStateFactory))
  (DemoGameMidletStateFactory._jinit self ...)
  self)
(fn DemoGameMidletStateFactory.getInstance []
  DemoGameMidletStateFactory.STATE)
(set DemoGameMidletStateFactory.STATE (DemoGameMidletStateFactory.new))
DemoGameMidletStateFactory

