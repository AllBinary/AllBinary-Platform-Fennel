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
;; package org.allbinary.bundle.logic.system.loader
(var CryptServiceFactory {})
(tset package.loaded "org.allbinary.bundle.logic.system.loader.CryptServiceFactory" CryptServiceFactory)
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
(var Bundle (java_lazy "org.osgi.framework.Bundle"))
(var ServiceFactory (java_lazy "org.osgi.framework.ServiceFactory"))
(var ServiceRegistration (java_lazy "org.osgi.framework.ServiceRegistration"))
(var LogUtil (java_lazy "org.allbinary.logic.communication.log.LogUtil"))
(var CommonStrings (java_lazy "org.allbinary.string.CommonStrings"))
(var CryptService (java_lazy "org.allbinary.bundle.logic.system.loader.CryptService"))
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
(set CryptServiceFactory.__index CryptServiceFactory)
(set CryptServiceFactory.className "CryptServiceFactory")
(set CryptServiceFactory.javaClassName "org.allbinary.bundle.logic.system.loader.CryptServiceFactory")
(set CryptServiceFactory.java_implements " ServiceFactory ")
(do
  (set CryptServiceFactory.java_interfaces (fn []
      [ServiceFactory])))
(fn CryptServiceFactory._init_fields [self]
  (set self.logUtil (LogUtil.getInstance))
  (set self.commonStrings (CommonStrings.getInstance))
  (set self.cryptService (CryptService.new)))
(fn CryptServiceFactory._jinit [self]
  (CryptServiceFactory._init_fields self)
  self)
(fn CryptServiceFactory.new [...]
  (var self (setmetatable {} CryptServiceFactory))
  (CryptServiceFactory._jinit self ...)
  self)
(fn CryptServiceFactory.getService [self bundle registration]
  (self.logUtil:putF self.commonStrings.START self "getService")
  self.cryptService)
(fn CryptServiceFactory.ungetService [self bundle registration service] nil)
CryptServiceFactory

