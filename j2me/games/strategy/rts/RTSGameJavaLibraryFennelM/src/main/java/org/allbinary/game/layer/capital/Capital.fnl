;; 
;; AllBinary Open License Version 1
;; Copyright (c) 2002 AllBinary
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
;; package org.allbinary.game.layer.capital
(var Capital {})
(tset package.loaded "org.allbinary.game.layer.capital.Capital" Capital)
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
(set Capital.__index Capital)
(set Capital.className "Capital")
(set Capital.javaClassName "org.allbinary.game.layer.capital.Capital")
(fn Capital._init_fields [self]
  (if (= self.value nil)
    (do
      (set self.value 0))))
(fn Capital._jinit [self]
  (Capital._init_fields self)
  self)
(fn Capital.new [...]
  (var self (setmetatable {} Capital))
  (Capital._jinit self ...)
  self)
(fn Capital.getTotalMoney [self]
  self.value)
(fn Capital.removeMoney [self points]
  (set self.value (- self.value points)))
(fn Capital.addMoney [self points]
  (set self.value (+ self.value points)))
Capital

