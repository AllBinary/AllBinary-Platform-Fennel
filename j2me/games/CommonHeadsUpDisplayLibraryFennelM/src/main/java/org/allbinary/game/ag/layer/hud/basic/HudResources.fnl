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
;; package org.allbinary.game.ag.layer.hud.basic
(var HudResources {})
(tset package.loaded "org.allbinary.game.ag.layer.hud.basic.HudResources" HudResources)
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
(set HudResources.__index HudResources)
(set HudResources.className "HudResources")
(set HudResources.javaClassName "org.allbinary.game.ag.layer.hud.basic.HudResources")
(fn HudResources._init_fields [self]
  (set self.RESOURCE_LIFE "/hud_life_10_by_10.png")
  (set self.RESOURCE_HEALTH "/hud_health_10_by_10.png"))
(fn HudResources.getInstance []
  HudResources.instance_f)
(fn HudResources._jinit [self]
  (HudResources._init_fields self)
  self)
(fn HudResources.new [...]
  (var self (setmetatable {} HudResources))
  (HudResources._jinit self ...)
  self)
(set HudResources.instance_f (HudResources.new))
HudResources

