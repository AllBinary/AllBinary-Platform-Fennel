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
(var TransformInfoHttpComposite {})
(tset package.loaded "org.allbinary.logic.visual.transform.info.TransformInfoHttpComposite" TransformInfoHttpComposite)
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
(var LogUtil (java_lazy "org.allbinary.logic.communication.log.LogUtil"))
(var CommonStrings (java_lazy "org.allbinary.string.CommonStrings"))
(var LogConfigTypeFactory (java_lazy "org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory"))
(var LogConfigTypes (java_lazy "org.allbinary.logic.communication.log.config.type.LogConfigTypes"))
(var TransformInfoHttpInterface (java_lazy "org.allbinary.logic.visual.transform.info.TransformInfoHttpInterface"))
(var TransformInfoInterface (java_lazy "org.allbinary.logic.visual.transform.info.TransformInfoInterface"))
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
(set TransformInfoHttpComposite.__index TransformInfoHttpComposite)
(set TransformInfoHttpComposite.className "TransformInfoHttpComposite")
(set TransformInfoHttpComposite.javaClassName "org.allbinary.logic.visual.transform.info.TransformInfoHttpComposite")
(fn TransformInfoHttpComposite._init_fields [self]
  (set self.logUtil (LogUtil.getInstance))
  (set self.commonStrings (CommonStrings.getInstance))
  (if (= self.transformInfoInterface nil)
    (do
      (set self.transformInfoInterface nil))))
(fn TransformInfoHttpComposite._jinit [self transformInfoInterface]
  (TransformInfoHttpComposite._init_fields self)
  (if (LogConfigTypes.LOGGING:contains (. (LogConfigTypeFactory.getInstance) "VIEW"))
    (do
      (self.logUtil:putF (.. ((. (require "allbinary_java") "to_string") "View Name: ") ((. (require "allbinary_java") "to_string") (transformInfoInterface:getName))) self self.commonStrings.CONSTRUCTOR)))
  (set self.transformInfoInterface transformInfoInterface)
  self)
(fn TransformInfoHttpComposite.new [...]
  (var self (setmetatable {} TransformInfoHttpComposite))
  (TransformInfoHttpComposite._jinit self ...)
  self)
(fn TransformInfoHttpComposite.getTransformInfoInterface [self]
  self.transformInfoInterface)
(fn TransformInfoHttpComposite.getWeblisketSession [self]
  (WeblisketSession.new (self:getPropertiesHashMap) (self:getPageContext)))
(fn TransformInfoHttpComposite.getPageContext [self]
  (self.transformInfoInterface:getPageContext))
(fn TransformInfoHttpComposite.getPropertiesHashMap [self]
  (self.transformInfoInterface:getPropertiesHashMap))
TransformInfoHttpComposite

