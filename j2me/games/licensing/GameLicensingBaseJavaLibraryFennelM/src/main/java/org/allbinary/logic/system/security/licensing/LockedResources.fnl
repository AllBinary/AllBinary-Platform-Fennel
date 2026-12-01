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
;; package org.allbinary.logic.system.security.licensing
(var LockedResources {})
(tset package.loaded "org.allbinary.logic.system.security.licensing.LockedResources" LockedResources)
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
(set LockedResources.__index LockedResources)
(set LockedResources.className "LockedResources")
(set LockedResources.javaClassName "org.allbinary.logic.system.security.licensing.LockedResources")
(fn LockedResources._init_fields [self]
  (set self.LOCKED_DEMO_GAME_FEATURE_RESOURCE "/locked_demo_game_feature_64_by_64.png"))
(fn LockedResources._jinit [self]
  (LockedResources._init_fields self)
  self)
(fn LockedResources.new []
  (LockedResources._jinit (setmetatable {} LockedResources)))
(fn LockedResources.getInstance []
  LockedResources.instance_f)
(set LockedResources.instance_f (LockedResources.new))
LockedResources

