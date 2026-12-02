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
;; package org.allbinary.logic.visual.transform.data
(var TransformDocument {})
(tset package.loaded "org.allbinary.logic.visual.transform.data.TransformDocument" TransformDocument)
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
(var DomDocumentHelper (java_lazy "org.allbinary.data.tree.dom.document.DomDocumentHelper"))
(var XmlDocumentHelper (java_lazy "org.allbinary.data.tree.dom.document.XmlDocumentHelper"))
(var LogUtil (java_lazy "org.allbinary.logic.communication.log.LogUtil"))
(var StringMaker (java_lazy "org.allbinary.logic.string.StringMaker"))
(var CommonStrings (java_lazy "org.allbinary.string.CommonStrings"))
(var Document (java_lazy "org.w3c.dom.Document"))
(var Node (java_lazy "org.w3c.dom.Node"))
(var LogConfigTypeFactory (java_lazy "org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory"))
(var LogConfigTypes (java_lazy "org.allbinary.logic.communication.log.config.type.LogConfigTypes"))
(var TransformDocumentInterface (require "org.allbinary.logic.visual.transform.data.TransformDocumentInterface"))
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
(set TransformDocument.__index TransformDocument)
(set TransformDocument.className "TransformDocument")
(set TransformDocument.javaClassName "org.allbinary.logic.visual.transform.data.TransformDocument")
(set TransformDocument.java_implements " TransformDocumentInterface ")
(do
  (set TransformDocument.java_interfaces (fn []
      [TransformDocumentInterface])))
(fn TransformDocument._init_fields [self]
  (set self.logUtil (LogUtil.getInstance))
  (set self.commonStrings (CommonStrings.getInstance))
  (if (= self.baseNode nil)
    (do
      (set self.baseNode nil)))
  (if (= self.document nil)
    (do
      (set self.document nil))))
(fn TransformDocument._jinit [self]
  (TransformDocument._init_fields self)
  (var (try_ok try_error try_value) (pcall (fn []
      (set self.document (DomDocumentHelper.create))
      (var allbinaryNode (self.document:createElement "allbinary"))
      (set self.baseNode allbinaryNode)
      (self.document:appendChild self.baseNode)
      (if (LogConfigTypes.LOGGING:contains (. (LogConfigTypeFactory.getInstance) "SQLTAGSERROR"))
        (do
          (self.logUtil:putF (self:log) self self.commonStrings.CONSTRUCTOR))))))
  (if (not try_ok)
    (do
      (var e try_error)
      (if (not= (type e) "table")
        (do
          (set e ((. (require "java.lang.RuntimeException") "new") (tostring e)))))
      (if (LogConfigTypes.LOGGING:contains (. (LogConfigTypeFactory.getInstance) "SQLTAGSERROR"))
        (do
          (self.logUtil:put self.commonStrings.EXCEPTION self self.commonStrings.CONSTRUCTOR e)))
      (error e 0)))
  self)
(fn TransformDocument.new [...]
  (var self (setmetatable {} TransformDocument))
  (TransformDocument._jinit self ...)
  self)
(fn TransformDocument.getBaseNode [self]
  self.baseNode)
(fn TransformDocument.getDoc [self]
  self.document)
(fn TransformDocument.log [self]
  (var stringBuffer (StringMaker.new))
  (if (not (rawequal self.baseNode nil))
    (do
      (stringBuffer:append "BaseNode: ")
      (stringBuffer:append (self.baseNode:getNodeName)))
    (do
      (stringBuffer:append "Log-Error: BaseNode is Null")))
  (stringBuffer:append "\nDocument: ")
  (stringBuffer:append (XmlDocumentHelper.toString self.document))
  (tostring stringBuffer))
TransformDocument

