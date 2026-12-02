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
(var LockedUtil {})
(tset package.loaded "org.allbinary.logic.system.security.licensing.LockedUtil" LockedUtil)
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
(var LockedUtilInterface (require "org.allbinary.logic.system.security.licensing.LockedUtilInterface"))
(var LockableFeature (java_lazy "org.allbinary.logic.system.security.licensing.LockableFeature"))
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
(set LockedUtil.__index LockedUtil)
(set LockedUtil.className "LockedUtil")
(set LockedUtil.javaClassName "org.allbinary.logic.system.security.licensing.LockedUtil")
(set LockedUtil.java_implements " LockedUtilInterface ")
(do
  (set LockedUtil.java_interfaces (fn []
      [LockedUtilInterface])))
(fn LockedUtil._jinit [self]
  self)
(fn LockedUtil.new []
  (LockedUtil._jinit (setmetatable {} LockedUtil)))
(fn LockedUtil.getInstance []
  LockedUtil.instance_f)
(fn LockedUtil.isLocked [self]
  false)
(fn LockedUtil.isLockedFeature [self lockableFeatrue]
  false)
(set LockedUtil.instance_f (LockedUtil.new))
LockedUtil

