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
(var SimpleTransform {})
(tset package.loaded "org.allbinary.data.tree.dom.SimpleTransform" SimpleTransform)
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
(var StringBufferInputStream (java_lazy "java.io.StringBufferInputStream"))
(var StreamSource (java_lazy "javax.xml.transform.stream.StreamSource"))
(var DomDocumentHelper (java_lazy "org.allbinary.data.tree.dom.document.DomDocumentHelper"))
(var XmlDocumentHelper (java_lazy "org.allbinary.data.tree.dom.document.XmlDocumentHelper"))
(var AbFileLocalInputStream (java_lazy "org.allbinary.logic.io.AbFileLocalInputStream"))
(var AbFile (java_lazy "org.allbinary.logic.io.file.AbFile"))
(var AbPath (java_lazy "org.allbinary.logic.io.path.AbPath"))
(var Document (java_lazy "org.w3c.dom.Document"))
(var XslHelper (java_lazy "org.allbinary.data.tree.dom.XslHelper"))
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
(set SimpleTransform.__index SimpleTransform)
(set SimpleTransform.className "SimpleTransform")
(set SimpleTransform.javaClassName "org.allbinary.data.tree.dom.SimpleTransform")
(fn SimpleTransform._init_fields [self]
  (if (= self.xsltFilePath nil)
    (do
      (set self.xsltFilePath nil)))
  (if (= self.dataFilePath nil)
    (do
      (set self.dataFilePath nil))))
(fn SimpleTransform._jinit [self xsltFilePath dataFilePath]
  (SimpleTransform._init_fields self)
  (set self.xsltFilePath xsltFilePath)
  (set self.dataFilePath dataFilePath)
  self)
(fn SimpleTransform.new [...]
  (var self (setmetatable {} SimpleTransform))
  (SimpleTransform._jinit self ...)
  self)
(fn SimpleTransform.transform [self]
  (var inputStream (AbFileLocalInputStream.new (AbFile.createAbFileFromAbPath self.xsltFilePath)))
  (var document (DomDocumentHelper.create (AbFileLocalInputStream.new (AbFile.createAbFileFromAbPath self.dataFilePath))))
  (var result (: (XslHelper.getInstance) "translate" (StreamSource.new inputStream) (StreamSource.new (StringBufferInputStream.new (XmlDocumentHelper.toString document)))))
  result)
SimpleTransform

