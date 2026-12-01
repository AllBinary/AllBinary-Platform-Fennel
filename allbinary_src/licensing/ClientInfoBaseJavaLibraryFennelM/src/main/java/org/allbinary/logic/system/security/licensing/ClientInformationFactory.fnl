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
;; package org.allbinary.logic.system.security.licensing
(var ClientInformationFactory {})
(tset package.loaded "org.allbinary.logic.system.security.licensing.ClientInformationFactory" ClientInformationFactory)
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
(var LogUtil (java_lazy "org.allbinary.logic.communication.log.LogUtil"))
(var StringUtil (java_lazy "org.allbinary.logic.string.StringUtil"))
(var CommonStrings (java_lazy "org.allbinary.string.CommonStrings"))
(var ClientInformation (java_lazy "org.allbinary.logic.system.security.licensing.ClientInformation"))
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
(set ClientInformationFactory.__index ClientInformationFactory)
(set ClientInformationFactory.className "ClientInformationFactory")
(set ClientInformationFactory.javaClassName "org.allbinary.logic.system.security.licensing.ClientInformationFactory")
(fn ClientInformationFactory._jinit [self]
  self)
(fn ClientInformationFactory.new []
  (ClientInformationFactory._jinit (setmetatable {} ClientInformationFactory)))
(fn ClientInformationFactory.getInstance [self]
  (var logUtil (LogUtil.getInstance))
  (var commonStrings (CommonStrings.getInstance))
  (logUtil:putF commonStrings.NOT_IMPLEMENTED self commonStrings.GET_INSTANCE)
  (var stringUtil (StringUtil.getInstance))
  (ClientInformation.new stringUtil.NULL_STRING stringUtil.NULL_STRING stringUtil.NULL_STRING stringUtil.NULL_STRING))
ClientInformationFactory

