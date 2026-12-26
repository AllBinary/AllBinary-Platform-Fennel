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
(var TransformDocument {})
(tset package.loaded "org.allbinary.logic.visual.transform.data.TransformDocument" TransformDocument)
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
(var DomDocumentHelper (java_lazy "org.allbinary.data.tree.dom.document.DomDocumentHelper"))
(var XmlDocumentHelper (java_lazy "org.allbinary.data.tree.dom.document.XmlDocumentHelper"))
(var LogUtil (java_lazy "org.allbinary.logic.communication.log.LogUtil"))
(var StringMaker (java_lazy "org.allbinary.logic.string.StringMaker"))
(var CommonStrings (java_lazy "org.allbinary.string.CommonStrings"))
(var Document (java_lazy "org.w3c.dom.Document"))
(var Node (java_lazy "org.w3c.dom.Node"))
(var LogConfigTypeFactory (java_lazy "org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory"))
(var LogConfigTypes (java_lazy "org.allbinary.logic.communication.log.config.type.LogConfigTypes"))
(var TransformDocumentInterface (require "org.allbinary.logic.visual.transform.data.TransformDocumentInterface"))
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
(set TransformDocument.__index TransformDocument)
(set TransformDocument.className "TransformDocument")
(set TransformDocument.javaClassName "org.allbinary.logic.visual.transform.data.TransformDocument")
(set TransformDocument.java_implements " TransformDocumentInterface ")
(do
  (set TransformDocument.java_interfaces (fn []
      [TransformDocumentInterface])))
(fn TransformDocument._init_fields [self]
  (set self.logUtil (LogUtil.getInstance))
  (set self.commonStrings_pTransformDocument (CommonStrings.getInstance))
  (if (= self.baseNode_pTransformDocument nil)
    (do
      (set self.baseNode_pTransformDocument nil)))
  (if (= self.document_pTransformDocument nil)
    (do
      (set self.document_pTransformDocument nil))))
(fn TransformDocument._jinit [self]
  (TransformDocument._init_fields self)
  (var (try_ok try_error try_value) (pcall (fn []
      (set self.document_pTransformDocument (DomDocumentHelper.create))
      (var allbinaryNode (self.document_pTransformDocument:createElement "allbinary"))
      (set self.baseNode_pTransformDocument allbinaryNode)
      (self.document_pTransformDocument:appendChild self.baseNode_pTransformDocument)
      (if (LogConfigTypes.LOGGING:contains (. (LogConfigTypeFactory.getInstance) "SQLTAGSERROR"))
        (do
          (self.logUtil:putF (self:log) self self.commonStrings_pTransformDocument.CONSTRUCTOR))))))
  (if (not try_ok)
    (do
      (set try_error ((. (require "allbinary_java") "throwable") try_error))
      (if ((. (require "allbinary_java") "catches") try_error "Exception")
        (do
          (set try_ok true)
          (var e try_error)
          (if (LogConfigTypes.LOGGING:contains (. (LogConfigTypeFactory.getInstance) "SQLTAGSERROR"))
            (do
              (self.logUtil:put self.commonStrings_pTransformDocument.EXCEPTION self self.commonStrings_pTransformDocument.CONSTRUCTOR e)))
          (error e 0)))))
  (if (not try_ok)
    (do
      (error try_error 0)))
  self)
(fn TransformDocument.new [...]
  (var self (setmetatable {} TransformDocument))
  (TransformDocument._jinit self ...)
  self)
(fn TransformDocument.getBaseNode [self]
  self.baseNode_pTransformDocument)
(fn TransformDocument.getDoc [self]
  self.document_pTransformDocument)
(fn TransformDocument.log [self]
  (var stringBuffer (StringMaker.new))
  (if (not (rawequal self.baseNode_pTransformDocument nil))
    (do
      (stringBuffer:append "BaseNode: ")
      (stringBuffer:append (self.baseNode_pTransformDocument:getNodeName)))
    (do
      (stringBuffer:append "Log-Error: BaseNode is Null")))
  (stringBuffer:append "\nDocument: ")
  (stringBuffer:append (XmlDocumentHelper.toString self.document_pTransformDocument))
  ((. (require "allbinary_java") "to_string") stringBuffer))
TransformDocument

