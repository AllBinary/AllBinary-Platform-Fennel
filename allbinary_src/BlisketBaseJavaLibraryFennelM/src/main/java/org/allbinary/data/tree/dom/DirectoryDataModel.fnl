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
  (var module nil)
  (setmetatable {} {"__jmodule" name "__index" (fn [_ key]
      (set module (or module (require name)))
      (. module key)) "__newindex" (fn [_ key value]
      (set module (or module (require name)))
      (tset module key value))}))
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
(var java_fmod math.fmod)
(fn java_div_zero []
  (error ((. (require "java.lang.ArithmeticException") "new") "/ by zero") 0)
  (values))
(fn java_idiv [a b]
  (if (= b 0)
    (do
      (java_div_zero)))
  (var q (// a b))
  (if (and (< q 0) (not= (* q b) a))
    (do
      (set q (+ q 1))))
  (if (= q 0x80000000)
    (do
      (- 0x80000000))
    (do
      (bor q 0))))
(fn java_ldiv [a b]
  (if (= b 0)
    (do
      (java_div_zero)))
  (var q (// a b))
  (if (and (< q 0) (not= (* q b) a))
    (do
      (set q (+ q 1))))
  (bor q 0))
(fn java_irem [a b]
  (if (= b 0)
    (do
      (java_div_zero)))
  (java_fmod a b))
(fn java_div [a b]
  (if (and (= (math.type a) "integer") (= (math.type b) "integer"))
    (do
      (if (= b 0)
        (do
          (java_div_zero)))
      (var q (// a b))
      (if (and (< q 0) (not= (* q b) a))
        (do
          (set q (+ q 1))))
      q)
    (do
      (/ a b))))
(fn java_rem [a b]
  (if (and (and (= b 0) (= (math.type a) "integer")) (= (math.type b) "integer"))
    (do
      (java_div_zero)))
  (java_fmod a b))
(fn java_lsar [a n]
  (var n n)
  (set n (band n 63))
  (if (= n 63)
    (do
      (if (< a 0)
        (do
          (- 1))
        (do
          0)))
    (do
      (// a (lshift 1 n)))))
(fn java_int [value]
  (if (= (math.type value) "integer")
    (do
      (- (band (+ value 0x80000000) 0xFFFFFFFF) 0x80000000))
    (do
      (if (= (type value) "string")
        (do
          (var (ok code) (pcall utf8.codepoint value))
          (if (and ok (not= code nil))
            (do
              code)
            (do
              (or (string.byte value) 0))))
        (do
          (if (not= value value)
            (do
              0)
            (do
              (if (>= value 2147483647)
                (do
                  2147483647)
                (do
                  (if (<= value (- 2147483648))
                    (do
                      (- 2147483648))
                    (do
                      (if (< value 0)
                        (do
                          (bor (- (// (- value) 1)) 0))
                        (do
                          (bor (// value 1) 0))))))))))))))
(fn java_long [value]
  (if (= (math.type value) "integer")
    (do
      value)
    (do
      (if (= (type value) "string")
        (do
          (java_int value))
        (do
          (if (not= value value)
            (do
              0)
            (do
              (if (>= value (lua nil "9.2233720368547758e18"))
                (do
                  math.maxinteger)
                (do
                  (if (<= value (- (lua nil "9.2233720368547758e18")))
                    (do
                      math.mininteger)
                    (do
                      (if (< value 0)
                        (do
                          (bor (- (// (- value) 1)) 0))
                        (do
                          (bor (// value 1) 0))))))))))))))
(set DirectoryDataModel.__index DirectoryDataModel)
(set DirectoryDataModel.className "DirectoryDataModel")
(set DirectoryDataModel.javaClassName "org.allbinary.data.tree.dom.DirectoryDataModel")
(set DirectoryDataModel.java_implements " DomNodeInterface TransformInterface ")
(do
  (set DirectoryDataModel.java_interfaces (fn []
      [DomNodeInterface TransformInterface])))
(fn DirectoryDataModel._init_fields [self]
  (if (= self.fileBasicArrayList_pDirectoryDataModel nil)
    (do
      (set self.fileBasicArrayList_pDirectoryDataModel nil)))
  (if (= self.transformDocumentInterface_pDirectoryDataModel nil)
    (do
      (set self.transformDocumentInterface_pDirectoryDataModel nil)))
  (set self.NO_TYPE 0))
(fn DirectoryDataModel._jinit [self file]
  (DirectoryDataModel._init_fields self)
  (set self.fileBasicArrayList_pDirectoryDataModel (: (Directory.getInstance) "search" file))
  (set self.transformDocumentInterface_pDirectoryDataModel (TransformDocumentFactory.getInstance))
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
  (set self.transformDocumentInterface_pDirectoryDataModel transformDocumentInterface))
(fn DirectoryDataModel.getTransformDocumentInterface [self]
  self.transformDocumentInterface_pDirectoryDataModel)
(fn DirectoryDataModel.toXmlNode [self document]
  (var dirNode (document:createElement "dir"))
  (var size (self.fileBasicArrayList_pDirectoryDataModel:size))
  (var nextFile nil)
  (var fileNode nil)
  (for [index 0 (- size 1)]
    (set nextFile (self.fileBasicArrayList_pDirectoryDataModel:get index))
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

