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
;; package org.allbinary.logic.system.security.crypt.jcehelper
(var NoCrypt {})
(tset package.loaded "org.allbinary.logic.system.security.crypt.jcehelper.NoCrypt" NoCrypt)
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
(var CryptInterface (java_lazy "org.allbinary.init.crypt.jcehelper.CryptInterface"))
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
(set NoCrypt.__index NoCrypt)
(set NoCrypt.className "NoCrypt")
(set NoCrypt.javaClassName "org.allbinary.logic.system.security.crypt.jcehelper.NoCrypt")
(set NoCrypt.java_implements " CryptInterface ")
(do
  (set NoCrypt.java_interfaces (fn []
      [CryptInterface])))
(fn NoCrypt._jinit [self]
  self)
(fn NoCrypt.new []
  (NoCrypt._jinit (setmetatable {} NoCrypt)))
(fn NoCrypt.encrypt [self array]
  array)
(fn NoCrypt.decrypt [self array]
  array)
NoCrypt

