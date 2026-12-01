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
;; package org.allbinary.business.context.modules.storefront
(var StoreFrontViewFactory {})
(tset package.loaded "org.allbinary.business.context.modules.storefront.StoreFrontViewFactory" StoreFrontViewFactory)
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
(var StoreFrontsEntity (java_lazy "org.allbinary.data.tables.context.module.storefronts.StoreFrontsEntity"))
(var StoreFrontsEntityFactory (java_lazy "org.allbinary.data.tables.context.module.storefronts.StoreFrontsEntityFactory"))
(var DomNodeInterface (java_lazy "org.allbinary.data.tree.dom.DomNodeInterface"))
(var LogUtil (java_lazy "org.allbinary.logic.communication.log.LogUtil"))
(var CommonStrings (java_lazy "org.allbinary.string.CommonStrings"))
(var LogConfigTypeFactory (java_lazy "org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory"))
(var LogConfigTypes (java_lazy "org.allbinary.logic.communication.log.config.type.LogConfigTypes"))
(var StoreFrontView (java_lazy "org.allbinary.business.context.modules.storefront.StoreFrontView"))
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
(set StoreFrontViewFactory.__index StoreFrontViewFactory)
(set StoreFrontViewFactory.className "StoreFrontViewFactory")
(set StoreFrontViewFactory.javaClassName "org.allbinary.business.context.modules.storefront.StoreFrontViewFactory")
(fn StoreFrontViewFactory._init_fields [self]
  (set self.logUtil (LogUtil.getInstance)))
(fn StoreFrontViewFactory._jinit [self]
  (StoreFrontViewFactory._init_fields self)
  self)
(fn StoreFrontViewFactory.new [...]
  (var self (setmetatable {} StoreFrontViewFactory))
  (StoreFrontViewFactory._jinit self ...)
  self)
(fn StoreFrontViewFactory.getInstance [storeName]
  (var logUtil (LogUtil.getInstance))
  (var (try_ok try_error try_value) (pcall (fn []
      (var storeFronts (: (StoreFrontsEntityFactory.getInstance) "getStoreFrontsEntityInstance"))
      (do
        (values "__jreturn" (StoreFrontView.new (storeFronts:getStoreFrontInterface storeName)))))))
  (if (not try_ok)
    (do
      (var e try_error)
      (if (not= (type e) "table")
        (do
          (set e ((. (require "java.lang.RuntimeException") "new") (tostring e)))))
      (var commonStrings (CommonStrings.getInstance))
      (if (LogConfigTypes.LOGGING:contains (. (LogConfigTypeFactory.getInstance) "FACTORYERROR"))
        (do
          (logUtil:put commonStrings.EXCEPTION "StoreFrontFactory" commonStrings.GET_INSTANCE e)))
      nil)
    (do
      (if (and try_ok (= try_error "__jreturn"))
        (do
          try_value)
        (values)))))
StoreFrontViewFactory

