;; 
;; AllBinary Open License Version 1
;; Copyright (c) 2022 AllBinary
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
(var XmlDocumentHelper {})
(tset package.loaded "org.allbinary.data.tree.dom.document.XmlDocumentHelper" XmlDocumentHelper)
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
(var ByteArrayOutputStream (java_lazy "java.io.ByteArrayOutputStream"))
(var StringReader (java_lazy "java.io.StringReader"))
(var StringWriter (java_lazy "java.io.StringWriter"))
(var Writer (java_lazy "java.io.Writer"))
(var DocumentBuilderFactory (java_lazy "javax.xml.parsers.DocumentBuilderFactory"))
(var OutputKeys (java_lazy "javax.xml.transform.OutputKeys"))
(var Transformer (java_lazy "javax.xml.transform.Transformer"))
(var TransformerConfigurationException (java_lazy "javax.xml.transform.TransformerConfigurationException"))
(var TransformerFactory (java_lazy "javax.xml.transform.TransformerFactory"))
(var DOMSource (java_lazy "javax.xml.transform.dom.DOMSource"))
(var StreamResult (java_lazy "javax.xml.transform.stream.StreamResult"))
(var LogUtil (java_lazy "org.allbinary.logic.communication.log.LogUtil"))
(var BooleanFactory (java_lazy "org.allbinary.logic.java.bool.BooleanFactory"))
(var CharacterSetData (java_lazy "org.allbinary.logic.java.characters.CharacterSetData"))
(var XslHelper (java_lazy "org.allbinary.data.tree.dom.XslHelper"))
(var Document (java_lazy "org.w3c.dom.Document"))
(var InputSource (java_lazy "org.xml.sax.InputSource"))
(fn java_is_interface [interface name depth]
  (var jf_ret_6 false)
  (var jf_val_6 nil)
  (var interface interface)
  (set interface (java_real interface))
  (if (or (not= (type interface) "table") (> depth 32))
    (do
      false)
    (do
      (if (= (rawget interface "className") name)
        (do
          true)
        (do
          (var interfaces (rawget interface "java_interfaces"))
          (if (not= interfaces nil)
            (do
              (each [_ each_jf (pairs (interfaces)) &until jf_ret_6]
                (if (java_is_interface each_jf name (+ depth 1))
                  (do
                    (set jf_ret_6 true) (set jf_val_6 true))))))
          (if jf_ret_6 jf_val_6
            (do
            (var parent (getmetatable interface))
            (and (and (not= parent nil) (not= parent.__index interface)) (java_is_interface parent.__index name (+ depth 1))))))))))
(fn java_class_matches [class name]
  (var jf_ret_8 false)
  (var jf_val_8 nil)
  (var class class)
  (while (and (not jf_ret_8) (= (type class) "table"))
    (set class (java_real class))
    (if (= (rawget class "className") name)
      (do
        (set jf_ret_8 true) (set jf_val_8 true)))
    (when (not jf_ret_8)
      (var implements (rawget class "java_implements"))
      (if (and (not= implements nil) (string.find implements (.. " " (.. name " ")) 1 true))
        (do
          (set jf_ret_8 true) (set jf_val_8 true)))
      (when (not jf_ret_8)
        (var interfaces (rawget class "java_interfaces"))
        (if (not= interfaces nil)
          (do
            (each [_ each_jf (pairs (interfaces)) &until jf_ret_8]
              (if (java_is_interface each_jf name 0)
                (do
                  (set jf_ret_8 true) (set jf_val_8 true))))))
        (when (not jf_ret_8)
          (var parent (getmetatable class))
          (if (not= parent nil)
            (do
              (set class parent.__index))
            (do
              (var index (rawget class "__index"))
              (if (not= index class)
                (do
                  (set class index))
                (do
                  (set class nil)))))))))
  (if jf_ret_8 jf_val_8
    (do
    false)))
(var java_type_matches (setmetatable {} {"__mode" "k"}))
(fn java_is [object name]
  (if (not= (type object) "table")
    (do
      false)
    (do
      (var class (getmetatable object))
      (if (not= (type class) "table")
        (do
          false)
        (do
          (var matches (. java_type_matches class))
          (if (and matches (. matches name))
            (do
              true)
            (do
              (if (not (java_class_matches class name))
                (do
                  false)
                (do
                  (if (not matches)
                    (do
                      (set matches {})
                      (tset java_type_matches class matches)))
                  (tset matches name true)
                  true)))))))))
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
(set XmlDocumentHelper.__index XmlDocumentHelper)
(set XmlDocumentHelper.className "XmlDocumentHelper")
(set XmlDocumentHelper.javaClassName "org.allbinary.data.tree.dom.document.XmlDocumentHelper")
(fn XmlDocumentHelper._init_fields [self]
  (set self.lockObject_pXmlDocumentHelper {})
  (set self.logUtil (LogUtil.getInstance))
  (set self.INDENT_NUMBER_pXmlDocumentHelper "indent-number")
  (if (= self.indent_pXmlDocumentHelper nil)
    (do
      (set self.indent_pXmlDocumentHelper 0)))
  (if (= self.ignoreDeclaration_pXmlDocumentHelper nil)
    (do
      (set self.ignoreDeclaration_pXmlDocumentHelper false))))
(fn XmlDocumentHelper.getInstance []
  XmlDocumentHelper.instance_f)
(fn XmlDocumentHelper._jinit [self]
  (XmlDocumentHelper._init_fields self)
  (self:init 4 true)
  self)
(fn XmlDocumentHelper.new [...]
  (var self (setmetatable {} XmlDocumentHelper))
  (XmlDocumentHelper._jinit self ...)
  self)
(fn XmlDocumentHelper.init [self indent ignoreDeclaration]
  (do
    (if (= self.lockObject_pXmlDocumentHelper nil)
      (do
        (error ((. (require "java.lang.NullPointerException") "new")) 0)))
    (set self.indent_pXmlDocumentHelper indent)
    (set self.ignoreDeclaration_pXmlDocumentHelper ignoreDeclaration)))
(fn XmlDocumentHelper.createTransformer_j2 [self indent ignoreDeclaration]
  (var booleanFactory (BooleanFactory.getInstance))
  (var transformerFactory (: (XslHelper.getInstance) "newTransformerFactory"))
  (var (try_ok try_error try_value) (pcall (fn []
      (transformerFactory:setAttribute self.INDENT_NUMBER_pXmlDocumentHelper indent)
      (values))))
  (if (not try_ok)
    (do
      (set try_error ((. (require "allbinary_java") "throwable") try_error))
      (if ((. (require "allbinary_java") "catches") try_error "IllegalArgumentException")
        (do
          (set try_ok true)
          (var e try_error)))))
  (if (not try_ok)
    (do
      (error try_error 0)))
  (var transformer (transformerFactory:newTransformer))
  (transformer:setOutputProperty OutputKeys.ENCODING (. (CharacterSetData.getInstance) "UTF_8"))
  (transformer:setOutputProperty OutputKeys.OMIT_XML_DECLARATION ((fn []
      (if ignoreDeclaration
        (do
          booleanFactory.YES)
        (do
          booleanFactory.NO)))))
  (transformer:setOutputProperty OutputKeys.INDENT booleanFactory.YES)
  transformer)
(fn XmlDocumentHelper.createTransformer_j0 [self]
  (var currentIndent 0)
  (var currentIgnoreDeclaration false)
  (do
    (if (= self.lockObject_pXmlDocumentHelper nil)
      (do
        (error ((. (require "java.lang.NullPointerException") "new")) 0)))
    (set currentIndent self.indent_pXmlDocumentHelper)
    (set currentIgnoreDeclaration self.ignoreDeclaration_pXmlDocumentHelper))
  (self:createTransformer currentIndent currentIgnoreDeclaration))
(fn XmlDocumentHelper.createTransformer [self ...]
  (var count (select "#" ...))
  (if (= count 2)
    (do
      (self:createTransformer_j2 ...))
    (do
      (if (= count 0)
        (do
          (self:createTransformer_j0 ...))
        (do
          (error (.. "No method createTransformer takes " (.. count " arguments")))
          (values))))))
(set XmlDocumentHelper.createTransformer__jdispatcher XmlDocumentHelper.createTransformer)
(fn XmlDocumentHelper.format [self xmlString]
  (self:formatWithTransformer xmlString (self:createTransformer)))
(fn XmlDocumentHelper.formatWithTransformer [self xmlString transformer]
  (var src (InputSource.new (StringReader.new xmlString)))
  (var document (: (: (DocumentBuilderFactory.newInstance) "newDocumentBuilder") "parse" src))
  (var out (StringWriter.new))
  (transformer:transform (DOMSource.new document) (StreamResult.new out))
  ((. (require "allbinary_java") "to_string") out))
(fn XmlDocumentHelper.toString [document]
  (var (try_ok try_error try_value) (pcall (fn []
      (var domSource (DOMSource.new document))
      (var byteArrayOutputStream ((. (require "java.io.ByteArrayOutputStream") "new")))
      (var streamResult (StreamResult.new byteArrayOutputStream))
      (var copyTransformerFactory (: (XslHelper.getInstance) "newTransformerFactory"))
      (var copyTransformer (copyTransformerFactory:newTransformer))
      (copyTransformer:transform domSource streamResult)
      (do
        (values "__jreturn" ((. (require "allbinary_java") "to_string") byteArrayOutputStream))))))
  (if (not try_ok)
    (do
      (set try_error ((. (require "allbinary_java") "throwable") try_error))
      (if ((. (require "allbinary_java") "catches") try_error "Exception")
        (do
          (set try_ok true)
          (var e try_error)
          (error e 0)))))
  (if (not try_ok)
    (do
      (error try_error 0)))
  (if (and try_ok (= try_error "__jreturn"))
    (do
      try_value)
    (values)))
(set XmlDocumentHelper.instance_f (XmlDocumentHelper.new))
XmlDocumentHelper

