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
;; package org.allbinary.business.context.configuration
(var ContextConfigurationDomDocumentMapping {})
(tset package.loaded "org.allbinary.business.context.configuration.ContextConfigurationDomDocumentMapping" ContextConfigurationDomDocumentMapping)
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
(var DomDocumentMappingInterface (java_lazy "org.allbinary.data.tree.dom.document.mapping.DomDocumentMappingInterface"))
(var Document (java_lazy "org.w3c.dom.Document"))
(var Node (java_lazy "org.w3c.dom.Node"))
(var ContextConfigurationInterface (java_lazy "org.allbinary.business.context.configuration.ContextConfigurationInterface"))
(var ContextConfigurationView (java_lazy "org.allbinary.business.context.configuration.ContextConfigurationView"))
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
(set ContextConfigurationDomDocumentMapping.__index ContextConfigurationDomDocumentMapping)
(set ContextConfigurationDomDocumentMapping.className "ContextConfigurationDomDocumentMapping")
(set ContextConfigurationDomDocumentMapping.javaClassName "org.allbinary.business.context.configuration.ContextConfigurationDomDocumentMapping")
(set ContextConfigurationDomDocumentMapping.java_implements " DomDocumentMappingInterface ")
(do
  (set ContextConfigurationDomDocumentMapping.java_interfaces (fn []
      [DomDocumentMappingInterface])))
(fn ContextConfigurationDomDocumentMapping._init_fields [self]
  (if (= self.contextConfigurationInterface nil)
    (do
      (set self.contextConfigurationInterface nil))))
(fn ContextConfigurationDomDocumentMapping._jinit [self contextConfigurationInterface]
  (ContextConfigurationDomDocumentMapping._init_fields self)
  (set self.contextConfigurationInterface contextConfigurationInterface)
  self)
(fn ContextConfigurationDomDocumentMapping.new [...]
  (var self (setmetatable {} ContextConfigurationDomDocumentMapping))
  (ContextConfigurationDomDocumentMapping._jinit self ...)
  self)
(fn ContextConfigurationDomDocumentMapping.toXmlDoc [self]
  (var document (DomDocumentHelper.create))
  (var node (: (ContextConfigurationView.new self.contextConfigurationInterface) "toXmlNode" document))
  (document:appendChild node)
  document)
(fn ContextConfigurationDomDocumentMapping.toDomDocumentString [self]
  (XmlDocumentHelper.toString (self:toXmlDoc)))
ContextConfigurationDomDocumentMapping

