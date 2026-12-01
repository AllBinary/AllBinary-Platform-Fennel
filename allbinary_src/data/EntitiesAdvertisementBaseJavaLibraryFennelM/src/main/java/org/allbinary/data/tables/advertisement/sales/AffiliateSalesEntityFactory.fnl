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
;; package org.allbinary.data.tables.advertisement.sales
(var AffiliateSalesEntityFactory {})
(tset package.loaded "org.allbinary.data.tables.advertisement.sales.AffiliateSalesEntityFactory" AffiliateSalesEntityFactory)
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
(var CommonStrings (java_lazy "org.allbinary.string.CommonStrings"))
(var LogConfigTypeFactory (java_lazy "org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory"))
(var LogConfigTypes (java_lazy "org.allbinary.logic.communication.log.config.type.LogConfigTypes"))
(var AffiliateSalesEntity (java_lazy "org.allbinary.data.tables.advertisement.sales.AffiliateSalesEntity"))
(var AffiliateSalesEntityInterface (java_lazy "org.allbinary.data.tables.advertisement.sales.AffiliateSalesEntityInterface"))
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
(set AffiliateSalesEntityFactory.__index AffiliateSalesEntityFactory)
(set AffiliateSalesEntityFactory.className "AffiliateSalesEntityFactory")
(set AffiliateSalesEntityFactory.javaClassName "org.allbinary.data.tables.advertisement.sales.AffiliateSalesEntityFactory")
(fn AffiliateSalesEntityFactory._jinit [self]
  self)
(fn AffiliateSalesEntityFactory.new [...]
  (var self (setmetatable {} AffiliateSalesEntityFactory))
  (AffiliateSalesEntityFactory._jinit self ...)
  self)
(fn AffiliateSalesEntityFactory.getInstance []
  (var logUtil (LogUtil.getInstance))
  (var (try_ok try_error try_value) (pcall (fn []
      (do
        (values "__jreturn" (AffiliateSalesEntity.new))))))
  (if (not try_ok)
    (do
      (var e try_error)
      (if (not= (type e) "table")
        (do
          (set e ((. (require "java.lang.RuntimeException") "new") (tostring e)))))
      (if (LogConfigTypes.LOGGING:contains (. (LogConfigTypeFactory.getInstance) "ENTITYFACTORYERROR"))
        (do
          (var commonStrings (CommonStrings.getInstance))
          (logUtil:put commonStrings.EXCEPTION "AffiliateEntityFactory" commonStrings.GET_INSTANCE e)))
      nil)
    (do
      (if (and try_ok (= try_error "__jreturn"))
        (do
          try_value)
        (values)))))
(set AffiliateSalesEntityFactory.CLASSNAME "org.allbinary.data.tables.AffiliatesSalesEntity")
AffiliateSalesEntityFactory

