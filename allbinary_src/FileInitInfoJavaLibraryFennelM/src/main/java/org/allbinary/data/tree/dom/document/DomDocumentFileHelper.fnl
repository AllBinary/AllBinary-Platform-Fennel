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
;; package org.allbinary.data.tree.dom.document
(var DomDocumentFileHelper {})
(tset package.loaded "org.allbinary.data.tree.dom.document.DomDocumentFileHelper" DomDocumentFileHelper)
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
(var Transformer (java_lazy "javax.xml.transform.Transformer"))
(var TransformerFactory (java_lazy "javax.xml.transform.TransformerFactory"))
(var DOMSource (java_lazy "javax.xml.transform.dom.DOMSource"))
(var StreamResult (java_lazy "javax.xml.transform.stream.StreamResult"))
(var AbDataOutputStream (java_lazy "org.allbinary.logic.io.AbDataOutputStream"))
(var AbFileInputStream (java_lazy "org.allbinary.logic.io.AbFileInputStream"))
(var DataOutputStreamFactory (java_lazy "org.allbinary.logic.io.DataOutputStreamFactory"))
(var StreamUtil (java_lazy "org.allbinary.logic.io.StreamUtil"))
(var AbFile (java_lazy "org.allbinary.logic.io.file.AbFile"))
(var Document (java_lazy "org.w3c.dom.Document"))
(var DomDocumentHelper (java_lazy "org.allbinary.data.tree.dom.document.DomDocumentHelper"))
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
(set DomDocumentFileHelper.__index DomDocumentFileHelper)
(set DomDocumentFileHelper.className "DomDocumentFileHelper")
(set DomDocumentFileHelper.javaClassName "org.allbinary.data.tree.dom.document.DomDocumentFileHelper")
(fn DomDocumentFileHelper._jinit [self]
  self)
(fn DomDocumentFileHelper.new [...]
  (var self (setmetatable {} DomDocumentFileHelper))
  (DomDocumentFileHelper._jinit self ...)
  self)
(fn DomDocumentFileHelper.createDocument [xmlFile]
  (var (try_ok try_error try_value) (pcall (fn []
      (do
        (values "__jreturn" (DomDocumentHelper.create (AbFileInputStream.createFromAbFile xmlFile)))))))
  (if (not try_ok)
    (do
      (var e try_error)
      (if (not= (type e) "table")
        (do
          (set e ((. (require "java.lang.RuntimeException") "new") (tostring e)))))
      (error e 0)))
  (if (and try_ok (= try_error "__jreturn"))
    (do
      try_value)
    (values)))
(fn DomDocumentFileHelper.save [file document]
  (var dataOutputStream nil)
  (var (try_ok try_error try_value) (pcall (fn []
      (var copyTransformerFactory (TransformerFactory.newInstance))
      (var copyTransformer (copyTransformerFactory:newTransformer))
      (var domSource (DOMSource.new document))
      (if (file:isFile)
        (do
          (file:delete)))
      (file:createNewFile)
      (set dataOutputStream (: (DataOutputStreamFactory.getInstance) "getInstanceForAbFile" file))
      (var streamResult (StreamResult.new dataOutputStream))
      (copyTransformer:transform domSource streamResult)
      (dataOutputStream:flush)
      (values))))
  (if (not try_ok)
    (do
      (var e try_error)
      (if (not= (type e) "table")
        (do
          (set e ((. (require "java.lang.RuntimeException") "new") (tostring e)))))
      (error e 0)))
  (do
    (: (StreamUtil.getInstance) "close" dataOutputStream)))
DomDocumentFileHelper

