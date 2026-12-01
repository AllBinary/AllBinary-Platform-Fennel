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
;; package org.allbinary.string
(var CommonPhoneStrings {})
(tset package.loaded "org.allbinary.string.CommonPhoneStrings" CommonPhoneStrings)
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
(var JsType (java_lazy "jsinterop.annotations.JsType"))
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
(set CommonPhoneStrings.__index CommonPhoneStrings)
(set CommonPhoneStrings.className "CommonPhoneStrings")
(set CommonPhoneStrings.javaClassName "org.allbinary.string.CommonPhoneStrings")
(fn CommonPhoneStrings._init_fields [self]
  (set self.UP "UP")
  (set self.DOWN "DOWN")
  (set self.LEFT "LEFT")
  (set self.RIGHT "RIGHT")
  (set self.ZERO "0")
  (set self.ONE "1")
  (set self.TWO "2")
  (set self.THREE "3")
  (set self.FOUR "4")
  (set self.FIVE "5")
  (set self.SIX "6")
  (set self.SEVEN "7")
  (set self.EIGHT "8")
  (set self.NINE "9")
  (set self.POUND "#")
  (set self.STAR "*")
  (set self.FIRE "FIRE"))
(fn CommonPhoneStrings._jinit [self]
  (CommonPhoneStrings._init_fields self)
  self)
(fn CommonPhoneStrings.new []
  (CommonPhoneStrings._jinit (setmetatable {} CommonPhoneStrings)))
(fn CommonPhoneStrings.getInstance []
  CommonPhoneStrings.instance_f)
(set CommonPhoneStrings.instance_f (CommonPhoneStrings.new))
CommonPhoneStrings

