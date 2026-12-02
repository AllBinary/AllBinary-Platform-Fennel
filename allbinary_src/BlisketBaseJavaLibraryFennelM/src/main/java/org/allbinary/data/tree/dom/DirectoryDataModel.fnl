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
;; package org.allbinary.data.tree.dom
(var DirectoryDataModel {})
(tset package.loaded "org.allbinary.data.tree.dom.DirectoryDataModel" DirectoryDataModel)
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
(var XmlDocumentHelper (java_lazy "org.allbinary.data.tree.dom.document.XmlDocumentHelper"))
(var AbFile (java_lazy "org.allbinary.logic.io.file.AbFile"))
(var Directory (java_lazy "org.allbinary.logic.io.file.directory.Directory"))
(var TransformInterface (java_lazy "org.allbinary.logic.visual.transform.TransformInterface"))
(var TransformDocumentFactory (java_lazy "org.allbinary.logic.visual.transform.data.TransformDocumentFactory"))
(var TransformDocumentInterface (java_lazy "org.allbinary.logic.visual.transform.data.TransformDocumentInterface"))
(var TransformInfoInterface (java_lazy "org.allbinary.logic.visual.transform.info.TransformInfoInterface"))
(var BasicArrayList (java_lazy "org.allbinary.util.BasicArrayList"))
(var Document (java_lazy "org.w3c.dom.Document"))
(var Node (java_lazy "org.w3c.dom.Node"))
(var DomNodeInterface (require "org.allbinary.data.tree.dom.DomNodeInterface"))
(var FileDomDataModel (java_lazy "org.allbinary.data.tree.dom.FileDomDataModel"))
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
(set DirectoryDataModel.__index DirectoryDataModel)
(set DirectoryDataModel.className "DirectoryDataModel")
(set DirectoryDataModel.javaClassName "org.allbinary.data.tree.dom.DirectoryDataModel")
(set DirectoryDataModel.java_implements " DomNodeInterface TransformInterface ")
(do
  (set DirectoryDataModel.java_interfaces (fn []
      [DomNodeInterface TransformInterface])))
(fn DirectoryDataModel._init_fields [self]
  (if (= self.fileBasicArrayList nil)
    (do
      (set self.fileBasicArrayList nil)))
  (if (= self.transformDocumentInterface nil)
    (do
      (set self.transformDocumentInterface nil)))
  (set self.NO_TYPE 0))
(fn DirectoryDataModel._jinit [self file]
  (DirectoryDataModel._init_fields self)
  (set self.fileBasicArrayList (: (Directory.getInstance) "search" file))
  (set self.transformDocumentInterface (TransformDocumentFactory.getInstance))
  self)
(fn DirectoryDataModel.new [...]
  (var self (setmetatable {} DirectoryDataModel))
  (DirectoryDataModel._jinit self ...)
  self)
(fn DirectoryDataModel.getTypeId [self]
  self.NO_TYPE)
(fn DirectoryDataModel.getTransformInfoInterface [self]
  nil)
(fn DirectoryDataModel.setTransformDocumentInterface [self transformDocumentInterface]
  (set self.transformDocumentInterface transformDocumentInterface))
(fn DirectoryDataModel.getTransformDocumentInterface [self]
  self.transformDocumentInterface)
(fn DirectoryDataModel.toXmlNode [self document]
  (var dirNode (document:createElement "dir"))
  (var size (self.fileBasicArrayList:size))
  (var nextFile nil)
  (var fileNode nil)
  (for [index 0 (- size 1)]
    (set nextFile (self.fileBasicArrayList:get index))
    (set fileNode (: (FileDomDataModel.new nextFile) "toXmlNode" document))
    (dirNode:appendChild fileNode))
  dirNode)
(fn DirectoryDataModel.toXmlDoc [self]
  (: (self:getTransformDocumentInterface) "getDoc"))
(fn DirectoryDataModel.view [self]
  (var node (self:toXmlNode (: (self:getTransformDocumentInterface) "getDoc")))
  (: (: (self:getTransformDocumentInterface) "getBaseNode") "appendChild" node)
  (XmlDocumentHelper.toString (: (self:getTransformDocumentInterface) "getDoc")))
DirectoryDataModel

