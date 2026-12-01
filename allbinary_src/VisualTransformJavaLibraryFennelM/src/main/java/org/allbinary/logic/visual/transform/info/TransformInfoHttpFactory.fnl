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
;; package org.allbinary.logic.visual.transform.info
(var TransformInfoHttpFactory {})
(tset package.loaded "org.allbinary.logic.visual.transform.info.TransformInfoHttpFactory" TransformInfoHttpFactory)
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
(var StoreFrontFactory (java_lazy "org.allbinary.business.context.modules.storefront.StoreFrontFactory"))
(var StoreFrontInterface (java_lazy "org.allbinary.business.context.modules.storefront.StoreFrontInterface"))
(var WeblisketSession (java_lazy "org.allbinary.logic.communication.http.request.session.WeblisketSession"))
(var LogUtil (java_lazy "org.allbinary.logic.communication.log.LogUtil"))
(var StringValidationUtil (java_lazy "org.allbinary.logic.string.StringValidationUtil"))
(var CommonStrings (java_lazy "org.allbinary.string.CommonStrings"))
(var LogConfigTypeFactory (java_lazy "org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory"))
(var LogConfigTypes (java_lazy "org.allbinary.logic.communication.log.config.type.LogConfigTypes"))
(var TransformInfoHttpContext (java_lazy "org.allbinary.logic.visual.transform.info.TransformInfoHttpContext"))
(var TransformInfoHttpStore (java_lazy "org.allbinary.logic.visual.transform.info.TransformInfoHttpStore"))
(var TransformInfoInterface (java_lazy "org.allbinary.logic.visual.transform.info.TransformInfoInterface"))
(fn java_exception [className message cause]
  (var message message)
  (var cause cause)
  (if (and (= cause nil) (= (type message) "table"))
    (do
      (set cause message)
      (set message (tostring message))))
  (var exception {"className" className "message" message "cause" cause})
  (fn exception.getMessage [self]
    self.message)
  (fn exception.getCause [self]
    self.cause)
  (fn exception.printStackTrace [self]
    (print (debug.traceback (tostring self)))
    (values))
  (setmetatable exception {"__tostring" (fn [self]
      (if (not= self.message nil)
        (do
          (tostring self.message))
        (do
          self.className)))}))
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
(set TransformInfoHttpFactory.__index TransformInfoHttpFactory)
(set TransformInfoHttpFactory.className "TransformInfoHttpFactory")
(set TransformInfoHttpFactory.javaClassName "org.allbinary.logic.visual.transform.info.TransformInfoHttpFactory")
(fn TransformInfoHttpFactory._jinit [self]
  self)
(fn TransformInfoHttpFactory.new [...]
  (var self (setmetatable {} TransformInfoHttpFactory))
  (TransformInfoHttpFactory._jinit self ...)
  self)
(fn TransformInfoHttpFactory.getInstance [propertiesHashMap pageContext]
  (var logUtil (LogUtil.getInstance))
  (var (try_ok try_error try_value) (pcall (fn []
      (var weblisketSession (WeblisketSession.new propertiesHashMap pageContext))
      (if (not (pick-values 1 (: (StringValidationUtil.getInstance) "isEmpty" (weblisketSession:getStoreName))))
        (do
          (var storeFrontInterface (StoreFrontFactory.getInstance (weblisketSession:getStoreName)))
          (if (not (rawequal storeFrontInterface nil))
            (do
              (do
                (values "__jreturn" (TransformInfoHttpStore.new storeFrontInterface propertiesHashMap pageContext))))
            (do
              (error ((. (require "java.lang.Exception") "new") (.. ((. (require "allbinary_java") "to_string") "No StoreFront with: ") ((. (require "allbinary_java") "to_string") (weblisketSession:getStoreName)))) 0)
              (values))))
        (do
          (do
            (values "__jreturn" (TransformInfoHttpContext.new propertiesHashMap pageContext))))))))
  (if (not try_ok)
    (do
      (var e try_error)
      (if (not= (type e) "table")
        (do
          (set e ((. (require "java.lang.RuntimeException") "new") (tostring e)))))
      (if (LogConfigTypes.LOGGING:contains (. (LogConfigTypeFactory.getInstance) "TAGHELPERFACTORYERROR"))
        (do
          (var commonStrings (CommonStrings.getInstance))
          (logUtil:put commonStrings.EXCEPTION "TransformInfoFactory" commonStrings.GET_INSTANCE e)))
      (error e 0)))
  (if (and try_ok (= try_error "__jreturn"))
    (do
      try_value)
    (values)))
TransformInfoHttpFactory

