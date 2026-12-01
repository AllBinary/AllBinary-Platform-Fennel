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
;; package org.allbinary.logic.io
(var CloudStreamUtil {})
(tset package.loaded "org.allbinary.logic.io.CloudStreamUtil" CloudStreamUtil)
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
(var InputStream (java_lazy "java.io.InputStream"))
(var LogUtil (java_lazy "org.allbinary.logic.communication.log.LogUtil"))
(var AbFile (java_lazy "org.allbinary.logic.io.file.AbFile"))
(var LogConfigTypeFactory (java_lazy "org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory"))
(var LogConfigTypes (java_lazy "org.allbinary.logic.communication.log.config.type.LogConfigTypes"))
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
(set CloudStreamUtil.__index CloudStreamUtil)
(set CloudStreamUtil.className "CloudStreamUtil")
(set CloudStreamUtil.javaClassName "org.allbinary.logic.io.CloudStreamUtil")
(fn CloudStreamUtil._init_fields [self]
  (set self.logUtil (LogUtil.getInstance)))
(fn CloudStreamUtil._jinit [self]
  (CloudStreamUtil._init_fields self)
  self)
(fn CloudStreamUtil.new []
  (CloudStreamUtil._jinit (setmetatable {} CloudStreamUtil)))
(fn CloudStreamUtil.getInstance []
  CloudStreamUtil.instance_f)
(fn CloudStreamUtil.getFile [self file]
  (var inputStream (AbFileInputStream.createFromAbFile file))
  (var available (inputStream:available))
  (if (> available 0)
    (do
      (if (LogConfigTypes.LOGGING:contains (. (LogConfigTypeFactory.getInstance) "VIEW"))
        (do
          (self.logUtil:putF (.. ((. (require "allbinary_java") "to_string") "Cloud File Bytes: ") ((. (require "allbinary_java") "to_string") available)) self "processRequest()")))))
  inputStream)
(fn CloudStreamUtil.getFileAnyWhere [self file]
  (var inputStream (AbFileLocalInputStream.new file))
  (var available (inputStream:available))
  (if (> available 0)
    (do
      (if (LogConfigTypes.LOGGING:contains (. (LogConfigTypeFactory.getInstance) "VIEW"))
        (do
          (self.logUtil:putF (.. ((. (require "allbinary_java") "to_string") "Local File Bytes: ") ((. (require "allbinary_java") "to_string") available)) self "processRequest()"))))
    (do
      (set inputStream (AbFileInputStream.createFromAbFile file))
      (set available (inputStream:available))
      (if (> available 0)
        (do
          (if (LogConfigTypes.LOGGING:contains (. (LogConfigTypeFactory.getInstance) "VIEWERROR"))
            (do
              (self.logUtil:putF (.. ((. (require "allbinary_java") "to_string") "Cloud File Bytes: ") ((. (require "allbinary_java") "to_string") available)) self "processRequest()")))))))
  inputStream)
(fn CloudStreamUtil.getFileLocal [self file]
  (var inputStream (AbFileLocalInputStream.new file))
  (var available (inputStream:available))
  (if (> available 0)
    (do
      (if (LogConfigTypes.LOGGING:contains (. (LogConfigTypeFactory.getInstance) "VIEW"))
        (do
          (self.logUtil:putF (.. ((. (require "allbinary_java") "to_string") "Local File Bytes: ") ((. (require "allbinary_java") "to_string") available)) self "processRequest()")))))
  inputStream)
(set CloudStreamUtil.instance_f (CloudStreamUtil.new))
CloudStreamUtil

