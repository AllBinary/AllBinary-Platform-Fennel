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
;; package org.allbinary.logic.visual.transform.info.dom
(var TransformInfoPropertiesDocument {})
(tset package.loaded "org.allbinary.logic.visual.transform.info.dom.TransformInfoPropertiesDocument" TransformInfoPropertiesDocument)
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
(var BasicArrayList (java_lazy "org.allbinary.util.BasicArrayList"))
(var BasicArrayListD (java_lazy "org.allbinary.util.BasicArrayListD"))
(var DomSearchHelper (java_lazy "org.allbinary.data.tree.dom.DomSearchHelper"))
(var DomDocumentFileHelper (java_lazy "org.allbinary.data.tree.dom.document.DomDocumentFileHelper"))
(var StdUtil (java_lazy "org.allbinary.logic.StdUtil"))
(var LogUtil (java_lazy "org.allbinary.logic.communication.log.LogUtil"))
(var AbFile (java_lazy "org.allbinary.logic.io.file.AbFile"))
(var TransformInfoData (java_lazy "org.allbinary.logic.visual.transform.info.TransformInfoData"))
(var TransformInfoProperties (java_lazy "org.allbinary.logic.visual.transform.info.TransformInfoProperties"))
(var TransformInfoPropertiesFactory (java_lazy "org.allbinary.logic.visual.transform.info.TransformInfoPropertiesFactory"))
(var TransformInfosData (java_lazy "org.allbinary.logic.visual.transform.info.TransformInfosData"))
(var CommonStrings (java_lazy "org.allbinary.string.CommonStrings"))
(var Document (java_lazy "org.w3c.dom.Document"))
(var Node (java_lazy "org.w3c.dom.Node"))
(var NodeList (java_lazy "org.w3c.dom.NodeList"))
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
(set TransformInfoPropertiesDocument.__index TransformInfoPropertiesDocument)
(set TransformInfoPropertiesDocument.className "TransformInfoPropertiesDocument")
(set TransformInfoPropertiesDocument.javaClassName "org.allbinary.logic.visual.transform.info.dom.TransformInfoPropertiesDocument")
(fn TransformInfoPropertiesDocument._init_fields [self]
  (set self.logUtil (LogUtil.getInstance))
  (if (= self.document nil)
    (do
      (set self.document nil))))
(fn TransformInfoPropertiesDocument._jinit [self filePath]
  (TransformInfoPropertiesDocument._init_fields self)
  (var xmlFile (AbFile.createAbFile filePath))
  (set self.document (DomDocumentFileHelper.createDocument xmlFile))
  self)
(fn TransformInfoPropertiesDocument.new [...]
  (var self (setmetatable {} TransformInfoPropertiesDocument))
  (TransformInfoPropertiesDocument._jinit self ...)
  self)
(fn TransformInfoPropertiesDocument.toTransformInfoPropertiesHashMap [self]
  (var (try_ok try_error try_value) (pcall (fn []
      (var transformInfoPropertiesHashMap (: (StdUtil.getInstance) "createHashMap"))
      (var transformInfosNode (: (self.document:getElementsByTagName (. (TransformInfosData.getInstance) "NAME")) "item" 0))
      (var transformInfosChildNodeList (transformInfosNode:getChildNodes))
      (var transformInfoNodeVector (DomSearchHelper.getAllNodes (. (TransformInfoData.getInstance) "NAME") transformInfosChildNodeList))
      (if (LogConfigTypes.LOGGING:contains (. (LogConfigTypeFactory.getInstance) "VIEW"))
        (do
          (self.logUtil:putF (.. ((. (require "allbinary_java") "to_string") "Size: ") ((. (require "allbinary_java") "to_string") (transformInfoNodeVector:size))) self "toTransformInfoPropertiesHashMap()")))
      (var size (transformInfoNodeVector:size))
      (var node nil)
      (var transformInfoProperties nil)
      (for [index 0 (- size 1)]
        (set node (transformInfoNodeVector:get index))
        (set transformInfoProperties (: (TransformInfoPropertiesFactory.getInstance) "getInstance" node))
        (transformInfoPropertiesHashMap:put (transformInfoProperties:getName) transformInfoProperties))
      (do
        (values "__jreturn" transformInfoPropertiesHashMap)))))
  (if (not try_ok)
    (do
      (var e try_error)
      (if (not= (type e) "table")
        (do
          (set e ((. (require "java.lang.RuntimeException") "new") (tostring e)))))
      (if (LogConfigTypes.LOGGING:contains (. (LogConfigTypeFactory.getInstance) "VIEWERROR"))
        (do
          (var commonStrings (CommonStrings.getInstance))
          (self.logUtil:put commonStrings.EXCEPTION self "toTransformInfoPropertiesHashMap()" e)))
      nil)
    (do
      (if (and try_ok (= try_error "__jreturn"))
        (do
          try_value)
        (values)))))
TransformInfoPropertiesDocument

