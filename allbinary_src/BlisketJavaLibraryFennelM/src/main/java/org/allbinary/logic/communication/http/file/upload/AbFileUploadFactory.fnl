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
      (var e try_error)
      (if (not= (type e) "table")
        (do
          (set e ((. (require "java.lang.RuntimeException") "new") (tostring e)))))
      (if (LogConfigTypes.LOGGING:contains (. (LogConfigTypeFactory.getInstance) "HTTPERROR"))
        (do
          (var commonStrings (CommonStrings.getInstance))
          (self.logUtil:put commonStrings.EXCEPTION self "get()" e)))
      (error e 0)))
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
      (var e try_error)
      (if (not= (type e) "table")
        (do
          (set e ((. (require "java.lang.RuntimeException") "new") (tostring e)))))
      (var commonStrings (CommonStrings.getInstance))
      (if (LogConfigTypes.LOGGING:contains (. (LogConfigTypeFactory.getInstance) "HTTPERROR"))
        (do
          (self.logUtil:put commonStrings.EXCEPTION self "get()" e)))
      (error e 0)))
  (if (and try_ok (= try_error "__jreturn"))
    (do
      try_value)
    (values)))
(set AbFileUploadFactory.instance_f (AbFileUploadFactory.new))
AbFileUploadFactory

