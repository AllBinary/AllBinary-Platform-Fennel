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
;; package org.allbinary.logic.communication.http.file.upload
(var AbFileUploadFactory {})
(tset package.loaded "org.allbinary.logic.communication.http.file.upload.AbFileUploadFactory" AbFileUploadFactory)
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
(var ArrayList (java_lazy "java.util.ArrayList"))
(var List (java_lazy "java.util.List"))
(var HttpServletRequest (java_lazy "javax.servlet.http.HttpServletRequest"))
(var AbFileItemFactory (java_lazy "org.allbinary.logic.communication.http.AbFileItemFactory"))
(var LogUtil (java_lazy "org.allbinary.logic.communication.log.LogUtil"))
(var CommonStrings (java_lazy "org.allbinary.string.CommonStrings"))
(var FileItemIterator (java_lazy "org.apache.commons.fileupload.FileItemIterator"))
(var FileItemStream (java_lazy "org.apache.commons.fileupload.FileItemStream"))
(var FileItemUtil (java_lazy "org.apache.commons.fileupload.FileItemUtil"))
(var LogConfigTypeFactory (java_lazy "org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory"))
(var LogConfigTypes (java_lazy "org.allbinary.logic.communication.log.config.type.LogConfigTypes"))
(var AbFileItem (java_lazy "org.allbinary.logic.communication.http.file.upload.AbFileItem"))
(var AbFileUpload (java_lazy "org.allbinary.logic.communication.http.file.upload.AbFileUpload"))
(var HttpFileUploadUtil (java_lazy "org.allbinary.logic.communication.http.file.upload.HttpFileUploadUtil"))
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
(set AbFileUploadFactory.__index AbFileUploadFactory)
(set AbFileUploadFactory.className "AbFileUploadFactory")
(set AbFileUploadFactory.javaClassName "org.allbinary.logic.communication.http.file.upload.AbFileUploadFactory")
(fn AbFileUploadFactory._init_fields [self]
  (set self.logUtil (LogUtil.getInstance)))
(fn AbFileUploadFactory.getInstance []
  AbFileUploadFactory.instance_f)
(fn AbFileUploadFactory._jinit [self]
  (AbFileUploadFactory._init_fields self)
  self)
(fn AbFileUploadFactory.new [...]
  (var self (setmetatable {} AbFileUploadFactory))
  (AbFileUploadFactory._jinit self ...)
  self)
(fn AbFileUploadFactory.getFileItemStreamList [self httpServletRequest]
  (var (try_ok try_error try_value) (pcall (fn []
      (var fileUpload (AbFileUpload.new (AbFileItemFactory.new)))
      (var iterator (fileUpload:getItemIterator httpServletRequest))
      (var items (ArrayList.new))
      (while (iterator:hasNext)
        (var fileItemStream (iterator:next))
        (HttpFileUploadUtil.log fileItemStream)
        (var fileItem (AbFileItem.new (fileItemStream:getName) (fileItemStream:getFieldName) (: (FileItemUtil.getInstance) "getBytes" fileItemStream)))
        (items:add fileItem))
      (do
        (values "__jreturn" items)))))
  (if (not try_ok)
    (do
      (set try_error ((. (require "allbinary_java") "throwable") try_error))
      (if ((. (require "allbinary_java") "catches") try_error "Exception")
        (do
          (set try_ok true)
          (var e try_error)
          (if (LogConfigTypes.LOGGING:contains (. (LogConfigTypeFactory.getInstance) "HTTPERROR"))
            (do
              (var commonStrings (CommonStrings.getInstance))
              (self.logUtil:put commonStrings.EXCEPTION self "get()" e)))
          (error e 0)))))
  (if (not try_ok)
    (do
      (error try_error 0)))
  (if (and try_ok (= try_error "__jreturn"))
    (do
      try_value)
    (values)))
(fn AbFileUploadFactory.getFileItemList [self httpServletRequest]
  (var (try_ok try_error try_value) (pcall (fn []
      (var abFileUpload (AbFileUpload.new (AbFileItemFactory.new)))
      (do
        (values "__jreturn" (abFileUpload:parseRequest httpServletRequest))))))
  (if (not try_ok)
    (do
      (set try_error ((. (require "allbinary_java") "throwable") try_error))
      (if ((. (require "allbinary_java") "catches") try_error "Exception")
        (do
          (set try_ok true)
          (var e try_error)
          (var commonStrings (CommonStrings.getInstance))
          (if (LogConfigTypes.LOGGING:contains (. (LogConfigTypeFactory.getInstance) "HTTPERROR"))
            (do
              (self.logUtil:put commonStrings.EXCEPTION self "get()" e)))
          (error e 0)))))
  (if (not try_ok)
    (do
      (error try_error 0)))
  (if (and try_ok (= try_error "__jreturn"))
    (do
      try_value)
    (values)))
(set AbFileUploadFactory.instance_f (AbFileUploadFactory.new))
AbFileUploadFactory

