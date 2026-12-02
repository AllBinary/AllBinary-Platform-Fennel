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
;; package org.allbinary.game
(var Intermission {})
(tset package.loaded "org.allbinary.game.Intermission" Intermission)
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
(var TimeDelayHelper (java_lazy "org.allbinary.time.TimeDelayHelper"))
(var IntermissionInterface (require "org.allbinary.game.IntermissionInterface"))
(var IntermissionEnableListenerInterface (java_lazy "org.allbinary.game.IntermissionEnableListenerInterface"))
(var NullIntermissionEnableListener (java_lazy "org.allbinary.game.NullIntermissionEnableListener"))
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
(set Intermission.__index Intermission)
(set Intermission.className "Intermission")
(set Intermission.javaClassName "org.allbinary.game.Intermission")
(set Intermission.java_implements " IntermissionInterface ")
(do
  (set Intermission.java_interfaces (fn []
      [IntermissionInterface])))
(fn Intermission._init_fields [self]
  (if (= self.enabled nil)
    (do
      (set self.enabled false)))
  (set self.timeElapsedHelper (TimeDelayHelper.new 0))
  (set self.intermissionEnableListener (NullIntermissionEnableListener.getInstance)))
(fn Intermission._jinit [self]
  (Intermission._init_fields self)
  self)
(fn Intermission.new [...]
  (var self (setmetatable {} Intermission))
  (Intermission._jinit self ...)
  self)
(fn Intermission.setListener [self enableListener]
  (set self.intermissionEnableListener enableListener))
(fn Intermission.getTimeDelayHelper [self]
  self.timeElapsedHelper)
(fn Intermission.setEnabled [self enabled]
  (set self.enabled enabled)
  (if (self:isEnabled)
    (do
      (: (self:getTimeDelayHelper) "setStartTimeTNT")))
  (self.intermissionEnableListener:notifyIntermission enabled)
  (values))
(fn Intermission.isEnabled [self]
  self.enabled)
Intermission

