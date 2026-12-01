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
(var jf_ret_1 false)
(var jf_val_1 nil)
(var jf_pack_1 nil)
(var DocumentToNode {})
(tset package.loaded "org.allbinary.data.tree.dom.document.DocumentToNode" DocumentToNode)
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
(var StringUtil (java_lazy "org.allbinary.logic.string.StringUtil"))
(var Replace (java_lazy "org.allbinary.logic.string.regex.replace.Replace"))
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
(set DocumentToNode.__index DocumentToNode)
(set DocumentToNode.className "DocumentToNode")
(set DocumentToNode.javaClassName "org.allbinary.data.tree.dom.document.DocumentToNode")
(fn DocumentToNode._jinit [self]
  self)
(fn DocumentToNode.new [...]
  (var self (setmetatable {} DocumentToNode))
  (DocumentToNode._jinit self ...)
  self)
(fn DocumentToNode.convertDocumentToNodeString [documentString]
  (var documentString documentString)
  (set documentString (DocumentToNode.remove documentString DocumentToNode.XMLJSPROOTSTART DocumentToNode.XMLEND))
  (set documentString (DocumentToNode.remove documentString DocumentToNode.XMLJSPROOTENDSTART DocumentToNode.XMLEND))
  (var replaceXmlRoot (Replace.new DocumentToNode.XMLROOT (. (StringUtil.getInstance) "EMPTY_STRING")))
  (replaceXmlRoot:all documentString))
(fn DocumentToNode.removeXmlDefinitionFromDocumentString [documentString]
  (DocumentToNode.remove documentString DocumentToNode.XMLROOTSTART DocumentToNode.XMLROOTEND))
(fn DocumentToNode.remove [documentString start end_]
  (var jf_ret_12 false)
  (var jf_val_12 nil)
  (var startIndex 0)
  (while (and (not jf_ret_12) (not (rawequal (pick-values 1 ((fn []
      (set startIndex (- (or (string.find documentString start 1 true) 0) 1))
      startIndex))) (- 1))))
    (if (>= startIndex 0)
      (do
        (var endIndex (- (or (string.find documentString end_ (+ startIndex 1) true) 0) 1))
        (if (>= endIndex 0)
          (do
            (var startString (string.sub documentString (+ 0 1) startIndex))
            (var resultString (string.sub documentString (+ (+ endIndex 1) 1)))
            (set jf_ret_12 true) (set jf_val_12 (.. ((. (require "allbinary_java") "to_string") startString) ((. (require "allbinary_java") "to_string") resultString))))))))
  (if jf_ret_12 jf_val_12
    (do
    documentString)))
(set DocumentToNode.XMLROOT "<?xml version=\"1.0\" encoding=\"UTF-8\"?>")
(set DocumentToNode.XMLROOTSTART "<?xml")
(set DocumentToNode.XMLROOTEND "?>")
(set DocumentToNode.XMLJSPROOTSTART "<jsp:root")
(set DocumentToNode.XMLEND ">")
(set DocumentToNode.XMLJSPROOTENDSTART "</jsp:root")
DocumentToNode

