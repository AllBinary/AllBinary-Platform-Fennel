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
;; package org.allbinary.business.context
(var AbContext {})
(tset package.loaded "org.allbinary.business.context.AbContext" AbContext)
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
(var HashMap (java_lazy "java.util.HashMap"))
(var PageContext (java_lazy "javax.servlet.jsp.PageContext"))
(var WeblisketSession (java_lazy "org.allbinary.logic.communication.http.request.session.WeblisketSession"))
(var WeblisketSessionInterface (java_lazy "org.allbinary.logic.communication.http.request.session.WeblisketSessionInterface"))
(var LogUtil (java_lazy "org.allbinary.logic.communication.log.LogUtil"))
(var CommonStrings (java_lazy "org.allbinary.string.CommonStrings"))
(var LogConfigTypeFactory (java_lazy "org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory"))
(var LogConfigTypes (java_lazy "org.allbinary.logic.communication.log.config.type.LogConfigTypes"))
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
(set AbContext.__index AbContext)
(set AbContext.className "AbContext")
(set AbContext.javaClassName "org.allbinary.business.context.AbContext")
(fn AbContext._init_fields [self]
  (set self.logUtil (LogUtil.getInstance))
  (set self.commonStrings (CommonStrings.getInstance))
  (if (= self.propertiesHashMap nil)
    (do
      (set self.propertiesHashMap nil)))
  (if (= self.pageContext nil)
    (do
      (set self.pageContext nil))))
(fn AbContext._jinit [self propertiesHashMap pageContext]
  (AbContext._init_fields self)
  (if (LogConfigTypes.LOGGING:contains (. (LogConfigTypeFactory.getInstance) "VIEW"))
    (do
      (self.logUtil:putF (.. ((. (require "allbinary_java") "to_string") "Properties HashMap: ") ((. (require "allbinary_java") "to_string") (tostring propertiesHashMap))) self self.commonStrings.CONSTRUCTOR)))
  (set self.propertiesHashMap propertiesHashMap)
  (set self.pageContext pageContext)
  self)
(fn AbContext.new [...]
  (var self (setmetatable {} AbContext))
  (AbContext._jinit self ...)
  self)
(fn AbContext.getWeblisketSession [self]
  (WeblisketSession.new self.propertiesHashMap self.pageContext))
(fn AbContext.getPageContext [self]
  self.pageContext)
(fn AbContext.getPropertiesHashMap [self]
  self.propertiesHashMap)
AbContext

