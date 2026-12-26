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
;; package org.allbinary.logic.visual.transform.data
(var TransformHttpRequestDocument {})
(tset package.loaded "org.allbinary.logic.visual.transform.data.TransformHttpRequestDocument" TransformHttpRequestDocument)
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
(var HttpServletRequest (java_lazy "javax.servlet.http.HttpServletRequest"))
(var PageContext (java_lazy "javax.servlet.jsp.PageContext"))
(var DomDocumentHelper (java_lazy "org.allbinary.data.tree.dom.document.DomDocumentHelper"))
(var XmlDocumentHelper (java_lazy "org.allbinary.data.tree.dom.document.XmlDocumentHelper"))
(var AcceptableResponseGenerator (java_lazy "org.allbinary.logic.communication.http.AcceptableResponseGenerator"))
(var WeblisketSession (java_lazy "org.allbinary.logic.communication.http.request.session.WeblisketSession"))
(var LogUtil (java_lazy "org.allbinary.logic.communication.log.LogUtil"))
(var SearchRequest (java_lazy "org.allbinary.logic.control.search.SearchRequest"))
(var StringMaker (java_lazy "org.allbinary.logic.string.StringMaker"))
(var CommonStrings (java_lazy "org.allbinary.string.CommonStrings"))
(var Document (java_lazy "org.w3c.dom.Document"))
(var Node (java_lazy "org.w3c.dom.Node"))
(var LogConfigTypeFactory (java_lazy "org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory"))
(var LogConfigTypes (java_lazy "org.allbinary.logic.communication.log.config.type.LogConfigTypes"))
(var TransformDocumentInterface (require "org.allbinary.logic.visual.transform.data.TransformDocumentInterface"))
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
(set TransformHttpRequestDocument.__index TransformHttpRequestDocument)
(set TransformHttpRequestDocument.className "TransformHttpRequestDocument")
(set TransformHttpRequestDocument.javaClassName "org.allbinary.logic.visual.transform.data.TransformHttpRequestDocument")
(set TransformHttpRequestDocument.java_implements " TransformDocumentInterface ")
(do
  (set TransformHttpRequestDocument.java_interfaces (fn []
      [TransformDocumentInterface])))
(fn TransformHttpRequestDocument._init_fields [self]
  (set self.logUtil (LogUtil.getInstance))
  (set self.commonStrings (CommonStrings.getInstance))
  (if (= self.baseNode_pTransformHttpRequestDocument nil)
    (do
      (set self.baseNode_pTransformHttpRequestDocument nil)))
  (if (= self.document_pTransformHttpRequestDocument nil)
    (do
      (set self.document_pTransformHttpRequestDocument nil))))
(fn TransformHttpRequestDocument._jinit [self ...]
  (var count (select "#" ...))
  (if (= count 2)
    (do
      (TransformHttpRequestDocument._new2 self ...)) (= count 1)
    (do
      (TransformHttpRequestDocument._new1 self ...))
    (do
      (error (.. "No constructor of TransformHttpRequestDocument takes " (.. count " arguments")))
      (values))))
(fn TransformHttpRequestDocument.new [...]
  (var self (setmetatable {} TransformHttpRequestDocument))
  (TransformHttpRequestDocument._jinit self ...)
  self)
(fn TransformHttpRequestDocument._new2 [self pageContext weblisketSession]
  (TransformHttpRequestDocument._init_fields self)
  (var (try_ok try_error try_value) (pcall (fn []
      (var contentType (: (AcceptableResponseGenerator.getInstance) "get" (pageContext:getRequest)))
      (set self.document_pTransformHttpRequestDocument (DomDocumentHelper.create))
      (var contentTypeNode (self.document_pTransformHttpRequestDocument:createElement contentType))
      (var languageTypeNode (self.document_pTransformHttpRequestDocument:createElement TransformHttpRequestDocument.language))
      (var localTypeNode (self.document_pTransformHttpRequestDocument:createElement TransformHttpRequestDocument.local_))
      (set self.baseNode_pTransformHttpRequestDocument localTypeNode)
      (languageTypeNode:appendChild localTypeNode)
      (contentTypeNode:appendChild languageTypeNode)
      (self.document_pTransformHttpRequestDocument:appendChild contentTypeNode)
      (if (LogConfigTypes.LOGGING:contains (. (LogConfigTypeFactory.getInstance) "SQLTAGSERROR"))
        (do
          (self.logUtil:putF (self:log) self self.commonStrings.CONSTRUCTOR))))))
  (if (not try_ok)
    (do
      (set try_error ((. (require "allbinary_java") "throwable") try_error))
      (if ((. (require "allbinary_java") "catches") try_error "Exception")
        (do
          (set try_ok true)
          (var e try_error)
          (if (LogConfigTypes.LOGGING:contains (. (LogConfigTypeFactory.getInstance) "SQLTAGSERROR"))
            (do
              (self.logUtil:put self.commonStrings.EXCEPTION self self.commonStrings.CONSTRUCTOR e)))
          (error e 0)))))
  (if (not try_ok)
    (do
      (error try_error 0)))
  self)
(fn TransformHttpRequestDocument._new1 [self searchRequest]
  (TransformHttpRequestDocument._init_fields self)
  (var (try_ok try_error try_value) (pcall (fn []
      (var contentType (searchRequest:getContentType))
      (set self.document_pTransformHttpRequestDocument (DomDocumentHelper.create))
      (var contentTypeNode (self.document_pTransformHttpRequestDocument:createElement contentType))
      (var languageTypeNode (self.document_pTransformHttpRequestDocument:createElement TransformHttpRequestDocument.language))
      (var localTypeNode (self.document_pTransformHttpRequestDocument:createElement TransformHttpRequestDocument.local_))
      (set self.baseNode_pTransformHttpRequestDocument localTypeNode)
      (languageTypeNode:appendChild localTypeNode)
      (contentTypeNode:appendChild languageTypeNode)
      (self.document_pTransformHttpRequestDocument:appendChild contentTypeNode)
      (values))))
  (if (not try_ok)
    (do
      (set try_error ((. (require "allbinary_java") "throwable") try_error))
      (if ((. (require "allbinary_java") "catches") try_error "Exception")
        (do
          (set try_ok true)
          (var e try_error)
          (if (LogConfigTypes.LOGGING:contains (. (LogConfigTypeFactory.getInstance) "SQLTAGSERROR"))
            (do
              (self.logUtil:put self.commonStrings.EXCEPTION self self.commonStrings.CONSTRUCTOR e)))
          (error e 0)))))
  (if (not try_ok)
    (do
      (error try_error 0)))
  self)
(fn TransformHttpRequestDocument.getBaseNode [self]
  self.baseNode_pTransformHttpRequestDocument)
(fn TransformHttpRequestDocument.getDoc [self]
  self.document_pTransformHttpRequestDocument)
(fn TransformHttpRequestDocument.log [self]
  (var stringBuffer (StringMaker.new))
  (if (not (rawequal self.baseNode_pTransformHttpRequestDocument nil))
    (do
      (stringBuffer:append "BaseNode: ")
      (stringBuffer:append (self.baseNode_pTransformHttpRequestDocument:getNodeName)))
    (do
      (stringBuffer:append "Log-Error: BaseNode is Null")))
  (stringBuffer:append "\nDocument: ")
  (stringBuffer:append (XmlDocumentHelper.toString self.document_pTransformHttpRequestDocument))
  ((. (require "allbinary_java") "to_string") stringBuffer))
(set TransformHttpRequestDocument.language "en")
(set TransformHttpRequestDocument.local_ "US")
TransformHttpRequestDocument

