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
(var jf_ret_1 false)
(var jf_val_1 nil)
(var jf_pack_1 nil)
(var TransformInfoPropertiesDocument {})
(tset package.loaded "org.allbinary.logic.visual.transform.info.dom.TransformInfoPropertiesDocument" TransformInfoPropertiesDocument)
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
(set TransformInfoPropertiesDocument.__index TransformInfoPropertiesDocument)
(set TransformInfoPropertiesDocument.className "TransformInfoPropertiesDocument")
(set TransformInfoPropertiesDocument.javaClassName "org.allbinary.logic.visual.transform.info.dom.TransformInfoPropertiesDocument")
(fn TransformInfoPropertiesDocument._init_fields [self]
  (set self.logUtil (LogUtil.getInstance))
  (if (= self.document_pTransformInfoPropertiesDocument nil)
    (do
      (set self.document_pTransformInfoPropertiesDocument nil))))
(fn TransformInfoPropertiesDocument._jinit [self filePath]
  (TransformInfoPropertiesDocument._init_fields self)
  (var xmlFile (AbFile.createAbFile filePath))
  (set self.document_pTransformInfoPropertiesDocument (DomDocumentFileHelper.createDocument xmlFile))
  self)
(fn TransformInfoPropertiesDocument.new [...]
  (var self (setmetatable {} TransformInfoPropertiesDocument))
  (TransformInfoPropertiesDocument._jinit self ...)
  self)
(fn TransformInfoPropertiesDocument.toTransformInfoPropertiesHashMap [self]
  (var jf_ret_18 false)
  (var jf_val_18 nil)
  (var (try_ok try_error try_value) (pcall (fn []
      (var transformInfoPropertiesHashMap (: (StdUtil.getInstance) "createHashMap"))
      (var transformInfosNode (: (self.document_pTransformInfoPropertiesDocument:getElementsByTagName (. (TransformInfosData.getInstance) "NAME")) "item" 0))
      (var transformInfosChildNodeList (transformInfosNode:getChildNodes))
      (var transformInfoNodeVector (DomSearchHelper.getAllNodes (. (TransformInfoData.getInstance) "NAME") transformInfosChildNodeList))
      (if (LogConfigTypes.LOGGING:contains (. (LogConfigTypeFactory.getInstance) "VIEW"))
        (do
          (self.logUtil:putF (.. "Size: " ((. (require "allbinary_java") "to_string") (transformInfoNodeVector:size))) self "toTransformInfoPropertiesHashMap()")))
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
      (set try_error ((. (require "allbinary_java") "throwable") try_error))
      (if ((. (require "allbinary_java") "catches") try_error "Exception")
        (do
          (set try_ok true)
          (var e try_error)
          (if (LogConfigTypes.LOGGING:contains (. (LogConfigTypeFactory.getInstance) "VIEWERROR"))
            (do
              (var commonStrings (CommonStrings.getInstance))
              (self.logUtil:put commonStrings.EXCEPTION self "toTransformInfoPropertiesHashMap()" e)))
          (set jf_ret_18 true) (set jf_val_18 nil)))))
  (if jf_ret_18 jf_val_18
    (do
    (if (not try_ok)
      (do
        (error try_error 0)))
    (if (and try_ok (= try_error "__jreturn"))
      (do
        try_value)
      (values)))))
TransformInfoPropertiesDocument

