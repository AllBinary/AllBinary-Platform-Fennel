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
(var FileDomDataModel {})
(tset package.loaded "org.allbinary.data.tree.dom.FileDomDataModel" FileDomDataModel)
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
(var TableMappingInterface (java_lazy "org.allbinary.data.tables.TableMappingInterface"))
(var AbFile (java_lazy "org.allbinary.logic.io.file.AbFile"))
(var Document (java_lazy "org.w3c.dom.Document"))
(var Node (java_lazy "org.w3c.dom.Node"))
(var DomNodeInterface (require "org.allbinary.data.tree.dom.DomNodeInterface"))
(var FileTableMapping (java_lazy "org.allbinary.data.tree.dom.FileTableMapping"))
(var ModDomHelper (java_lazy "org.allbinary.data.tree.dom.ModDomHelper"))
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
(set FileDomDataModel.__index FileDomDataModel)
(set FileDomDataModel.className "FileDomDataModel")
(set FileDomDataModel.javaClassName "org.allbinary.data.tree.dom.FileDomDataModel")
(set FileDomDataModel.java_implements " DomNodeInterface ")
(do
  (set FileDomDataModel.java_interfaces (fn []
      [DomNodeInterface])))
(fn FileDomDataModel._init_fields [self]
  (if (= self.file nil)
    (do
      (set self.file nil))))
(fn FileDomDataModel._jinit [self file]
  (FileDomDataModel._init_fields self)
  (set self.file file)
  self)
(fn FileDomDataModel.new [...]
  (var self (setmetatable {} FileDomDataModel))
  (FileDomDataModel._jinit self ...)
  self)
(fn FileDomDataModel.toXmlNode [self document]
  (var tableMappingInterface (FileTableMapping.new self.file))
  (var hashMap (tableMappingInterface:toHashMap))
  (ModDomHelper.createNodeWithValueNodes document "file" hashMap))
FileDomDataModel

