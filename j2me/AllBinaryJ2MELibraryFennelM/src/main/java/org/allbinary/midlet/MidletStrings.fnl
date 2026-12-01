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
;; package org.allbinary.midlet
(var MidletStrings {})
(tset package.loaded "org.allbinary.midlet.MidletStrings" MidletStrings)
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
(set MidletStrings.__index MidletStrings)
(set MidletStrings.className "MidletStrings")
(set MidletStrings.javaClassName "org.allbinary.midlet.MidletStrings")
(fn MidletStrings._init_fields [self]
  (set self.COMMAND_ACTION "commandAction"))
(fn MidletStrings._jinit [self]
  (MidletStrings._init_fields self)
  self)
(fn MidletStrings.new []
  (MidletStrings._jinit (setmetatable {} MidletStrings)))
(fn MidletStrings.getInstance []
  MidletStrings.instance_f)
(set MidletStrings.instance_f (MidletStrings.new))
MidletStrings

