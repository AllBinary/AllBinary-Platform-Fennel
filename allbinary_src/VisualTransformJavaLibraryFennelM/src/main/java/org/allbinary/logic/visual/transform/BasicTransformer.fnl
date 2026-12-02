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
;; package org.allbinary.logic.visual.transform
(var jf_ret_1 false)
(var jf_val_1 nil)
(var jf_pack_1 nil)
(var BasicTransformer {})
(tset package.loaded "org.allbinary.logic.visual.transform.BasicTransformer" BasicTransformer)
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
(var ByteArrayInputStream (java_lazy "java.io.ByteArrayInputStream"))
(var ByteArrayOutputStream (java_lazy "java.io.ByteArrayOutputStream"))
(var InputStream (java_lazy "java.io.InputStream"))
(var URIResolver (java_lazy "javax.xml.transform.URIResolver"))
(var BasicUriResolver (java_lazy "org.allbinary.data.tree.dom.BasicUriResolver"))
(var LogUtil (java_lazy "org.allbinary.logic.communication.log.LogUtil"))
(var AbCrypt (java_lazy "org.allbinary.logic.control.crypt.jcehelper.AbCrypt"))
(var KeySpecFactory (java_lazy "org.allbinary.logic.control.crypt.jcehelper.KeySpecFactory"))
(var AbFileInputStream (java_lazy "org.allbinary.logic.io.AbFileInputStream"))
(var StreamUtil (java_lazy "org.allbinary.logic.io.StreamUtil"))
(var AbFile (java_lazy "org.allbinary.logic.io.file.AbFile"))
(var AbPathData (java_lazy "org.allbinary.logic.io.path.AbPathData"))
(var PathUtil (java_lazy "org.allbinary.logic.io.path.PathUtil"))
(var StringMaker (java_lazy "org.allbinary.logic.string.StringMaker"))
(var AbKeys (java_lazy "org.allbinary.logic.system.security.AbKeys"))
(var AbeClientInformationInterface (java_lazy "org.allbinary.logic.system.security.licensing.AbeClientInformationInterface"))
(var TransformInfoInterface (java_lazy "org.allbinary.logic.visual.transform.info.TransformInfoInterface"))
(var TransformInfoTemplateData (java_lazy "org.allbinary.logic.visual.transform.info.template.TransformInfoTemplateData"))
(var LogConfigTypeFactory (java_lazy "org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory"))
(var LogConfigTypes (java_lazy "org.allbinary.logic.communication.log.config.type.LogConfigTypes"))
(var AbTransformer (require "org.allbinary.logic.visual.transform.AbTransformer"))
(fn java_exception [className message cause]
  (var message message)
  (var cause cause)
  (if (and (= cause nil) (= (type message) "table"))
    (do
      (set cause message)
      (set message (tostring message))))
  (var exception {"className" className "message" message "cause" cause})
  (fn exception.getMessage [self]
    self.message)
  (fn exception.getCause [self]
    self.cause)
  (fn exception.printStackTrace [self]
    (print (debug.traceback (tostring self)))
    (values))
  (setmetatable exception {"__tostring" (fn [self]
      (if (not= self.message nil)
        (do
          (tostring self.message))
        (do
          self.className)))}))
(fn java_new_array [default size ...]
  (var array {"n" size})
  (for [index 1 size]
    (if (> (select "#" ...) 0)
      (do
        (tset array index (java_new_array default ...)))
      (do
        (tset array index default))))
  array)
(fn java_typed_array [code array]
  (set array.jt code)
  array)
(fn java_is_interface [interface name depth]
  (var jf_ret_14 false)
  (var jf_val_14 nil)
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
              (each [_ each_jf (pairs (interfaces)) &until jf_ret_14]
                (if (java_is_interface each_jf name (+ depth 1))
                  (do
                    (set jf_ret_14 true) (set jf_val_14 true))))))
          (if jf_ret_14 jf_val_14
            (do
            (var parent (getmetatable interface))
            (and (and (not= parent nil) (not= parent.__index interface)) (java_is_interface parent.__index name (+ depth 1))))))))))
(fn java_class_matches [class name]
  (var jf_ret_16 false)
  (var jf_val_16 nil)
  (var class class)
  (while (and (not jf_ret_16) (= (type class) "table"))
    (set class (java_real class))
    (if (= (rawget class "className") name)
      (do
        (set jf_ret_16 true) (set jf_val_16 true)))
    (when (not jf_ret_16)
      (var implements (rawget class "java_implements"))
      (if (and (not= implements nil) (string.find implements (.. " " (.. name " ")) 1 true))
        (do
          (set jf_ret_16 true) (set jf_val_16 true)))
      (when (not jf_ret_16)
        (var interfaces (rawget class "java_interfaces"))
        (if (not= interfaces nil)
          (do
            (each [_ each_jf (pairs (interfaces)) &until jf_ret_16]
              (if (java_is_interface each_jf name 0)
                (do
                  (set jf_ret_16 true) (set jf_val_16 true))))))
        (when (not jf_ret_16)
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
  (if jf_ret_16 jf_val_16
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
(fn java_super_init [base self ...]
  (var init (rawget base "_jinit"))
  (if (not= init nil)
    (do
      (init self ...))
    (do
      (if (not= base.new nil)
        (do
          (var object (base.new ...))
          (if (= (type object) "table")
            (do
              (each [key value (pairs object)]
                (if (= (rawget self key) nil)
                  (do
                    (tset self key value)))))))))))
(fn java_overload [class name count test]
  (var parent (getmetatable class))
  (var base (and parent parent.__index))
  (if (or (not= (type base) "table") (= base class))
    (do
      (values))
    (do
      (var override (rawget class name))
      (var mangled (.. name (.. "_j" count)))
      (var typed (fn [self ...]
      (if (or (= test nil) (test ...))
        (do
          (override self ...))
        (do
          (var inherited (. base mangled))
          (if (= inherited nil)
            (do
              (var plain (. base name))
              (if (and (not= plain nil) (not= plain (. base (.. name "__jdispatcher"))))
                (do
                  (set inherited plain)))))
          (if (or (= inherited nil) (= inherited override))
            (do
              (override self ...))
            (do
              (inherited self ...)))))))
      (tset class mangled typed)
      (var dispatcher (fn [self ...]
      (if (= (select "#" ...) count)
        (do
          (typed self ...))
        (do
          (var inherited (. base name))
          (if (= inherited nil)
            (do
              (override self ...))
            (do
              (inherited self ...)))))))
      (tset class name dispatcher)
      (tset class (.. name "__jdispatcher") dispatcher))))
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
(set BasicTransformer.__index BasicTransformer)
(set BasicTransformer.className "BasicTransformer")
(set BasicTransformer.javaClassName "org.allbinary.logic.visual.transform.BasicTransformer")
(setmetatable BasicTransformer {"__index" AbTransformer})
(fn BasicTransformer._init_fields [self]
  (set self.logUtil (LogUtil.getInstance))
  (set self.streamUtil (StreamUtil.getInstance))
  (if (= self.abeClientInformation nil)
    (do
      (set self.abeClientInformation nil))))
(fn BasicTransformer._jinit [self abeClientInformation transformInfoInterface]
  (java_super_init AbTransformer self transformInfoInterface)
  (BasicTransformer._init_fields self)
  (set self.abeClientInformation abeClientInformation)
  (self:setTemplateAsInputStream)
  self)
(fn BasicTransformer.new [...]
  (var self (setmetatable {} BasicTransformer))
  (BasicTransformer._jinit self ...)
  self)
(fn BasicTransformer.setEncryptedTemplateFileAsInputStream [self file]
  (var outputStream nil)
  (var inputStream nil)
  (var (try_ok try_error try_value) (pcall (fn []
      (set outputStream ((. (require "java.io.ByteArrayOutputStream") "new")))
      (set inputStream (AbFileInputStream.createFromAbFile file))
      (set outputStream (self.streamUtil:get inputStream outputStream (java_typed_array "B" (java_new_array 0 16384))))
      (var abCrypt (AbCrypt.new KeySpecFactory.DESEDE (: (AbKeys.getInstance) "getKey" self.abeClientInformation (file:getAbsolutePath))))
      (var decrypted (abCrypt:decrypt (outputStream:toByteArray)))
      (if (LogConfigTypes.LOGGING:contains (. (LogConfigTypeFactory.getInstance) "TAGHELPERFACTORY"))
        (do
          (self.logUtil:putF (.. ((. (require "allbinary_java") "to_string") "Decrypted Template: \n") ((. (require "allbinary_java") "to_string") ((fn [value]
      (var parts {})
      (for [index 1 (or value.n (length value))]
        (tset parts index (string.char (band (. value index) 0xFF))))
      (table.concat parts)) decrypted))) self "setEncryptedTemplateFileAsInputStream(file)")))
      (self:setInputStream (ByteArrayInputStream.new decrypted))
      (self:setURIResolver (BasicUriResolver.new (. (TransformInfoTemplateData.getInstance) "ENCRYPTED_EXTENSION")))
      (values))))
  (if (not try_ok)
    (do
      (var e try_error)
      (if (not= (type e) "table")
        (do
          (set e ((. (require "java.lang.RuntimeException") "new") (tostring e)))))
      (if (LogConfigTypes.LOGGING:contains (. (LogConfigTypeFactory.getInstance) "TAGHELPERFACTORYERROR"))
        (do
          (var stringBuffer (StringMaker.new))
          (stringBuffer:append "Failed to get Encrypted File: ")
          (stringBuffer:append (file:getPath))
          (stringBuffer:append " \nName:")
          (stringBuffer:append (file:getName))
          (self.logUtil:put (tostring stringBuffer) self "setEncryptedTemplateFileAsInputStream()" e)))
      (error e 0)))
  (do
    (self.streamUtil:close outputStream)
    (self.streamUtil:close inputStream)))
(do
  (java_overload BasicTransformer "setEncryptedTemplateFileAsInputStream" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "AbFile"))))))
(fn BasicTransformer.setEncryptedTemplateAsInputStream [self]
  (var outputStream nil)
  (var inputStream nil)
  (var (try_ok try_error try_value) (pcall (fn []
      (set outputStream ((. (require "java.io.ByteArrayOutputStream") "new")))
      (set inputStream (ByteArrayInputStream.new (: (: (self:getTransformInfoInterface) "getTemplate") "getBytes")))
      (set outputStream (self.streamUtil:get inputStream outputStream (java_typed_array "B" (java_new_array 0 16384))))
      (var abCrypt (AbCrypt.new KeySpecFactory.DESEDE (: (AbKeys.getInstance) "getKey" self.abeClientInformation (: (self:getTransformInfoInterface) "getName"))))
      (var decrypted (abCrypt:decrypt (outputStream:toByteArray)))
      (if (LogConfigTypes.LOGGING:contains (. (LogConfigTypeFactory.getInstance) "TAGHELPERFACTORY"))
        (do
          (self.logUtil:putF (.. ((. (require "allbinary_java") "to_string") "Decrypted Template: \n") ((. (require "allbinary_java") "to_string") (tostring decrypted))) self "setEncryptedTemplateAsInputStream()")))
      (self:setInputStream (ByteArrayInputStream.new decrypted))
      (self:setURIResolver (BasicUriResolver.new (. (TransformInfoTemplateData.getInstance) "ENCRYPTED_EXTENSION")))
      (values))))
  (if (not try_ok)
    (do
      (var e try_error)
      (if (not= (type e) "table")
        (do
          (set e ((. (require "java.lang.RuntimeException") "new") (tostring e)))))
      (if (LogConfigTypes.LOGGING:contains (. (LogConfigTypeFactory.getInstance) "TAGHELPERFACTORYERROR"))
        (do
          (self.logUtil:put (.. ((. (require "allbinary_java") "to_string") "Failed to set with template: ") ((. (require "allbinary_java") "to_string") (: (self:getTransformInfoInterface) "getTemplateFilePath"))) self "setEncryptedTemplateFileAsInputStream()" e)))
      (error e 0)))
  (do
    (self.streamUtil:close outputStream)
    (self.streamUtil:close inputStream)))
(java_overload BasicTransformer "setEncryptedTemplateAsInputStream" 0)
(fn BasicTransformer.setTemplateAsInputStream [self]
  (var inputStream nil)
  (var outputStream nil)
  (var (try_ok try_error try_value) (pcall (fn []
      (if (LogConfigTypes.LOGGING:contains (. (LogConfigTypeFactory.getInstance) "TAGHELPERFACTORY"))
        (do
          (self.logUtil:putF (: (self:getTransformInfoInterface) "log") self "setTemplateAsInputStream()")))
      (var transformInfoTemplateData (TransformInfoTemplateData.getInstance))
      (var pathUtil (PathUtil.getInstance))
      (if (not (rawequal (: (self:getTransformInfoInterface) "getTemplateFilePath") nil))
        (do
          (var extension (pathUtil:getExtensionWithAbPath (: (self:getTransformInfoInterface) "getTemplateFilePath")))
          (var filePath (pathUtil:getWithoutExtensionWithAbPath (: (self:getTransformInfoInterface) "getTemplateFilePath")))
          (if (LogConfigTypes.LOGGING:contains (. (LogConfigTypeFactory.getInstance) "TAGHELPERFACTORY"))
            (do
              (self.logUtil:putF (: (self:getTransformInfoInterface) "log") self "setTemplateAsInputStream()")))
          (if (rawequal (or (or (and (< extension transformInfoTemplateData.UNCRYPTED_EXTENSION) (- 1)) (and (> extension transformInfoTemplateData.UNCRYPTED_EXTENSION) 1)) 0) 0)
            (do
              (var stringBuffer (StringMaker.new))
              (stringBuffer:append filePath)
              (stringBuffer:append (. (AbPathData.getInstance) "EXTENSION_SEP"))
              (stringBuffer:append transformInfoTemplateData.ENCRYPTED_EXTENSION)
              (var encFile (AbFile.createAbFile (tostring stringBuffer)))
              (if (LogConfigTypes.LOGGING:contains (. (LogConfigTypeFactory.getInstance) "TAGHELPERFACTORY"))
                (do
                  (self.logUtil:putF (: (self:getTransformInfoInterface) "log") self "setTemplateAsInputStream()")))
              (if (LogConfigTypes.LOGGING:contains (. (LogConfigTypeFactory.getInstance) "TAGHELPERFACTORY"))
                (do
                  (set stringBuffer (StringMaker.new))
                  (stringBuffer:append "Encrypted Template File isFile=")
                  (stringBuffer:appendboolean (encFile:isFile))
                  (stringBuffer:append "\nEncTemplateFilePath: ")
                  (stringBuffer:append (encFile:getPath))
                  (self.logUtil:putF (tostring stringBuffer) self "setTemplateAsInputStream()")))
              (if (encFile:isFile)
                (do
                  (self:setEncryptedTemplateFileAsInputStream encFile)
                  (do
                    "__jreturn"))
                (do
                  (var file (AbFile.createAbFileFromAbPath (: (self:getTransformInfoInterface) "getTemplateFilePath")))
                  (if (LogConfigTypes.LOGGING:contains (. (LogConfigTypeFactory.getInstance) "TAGHELPERFACTORY"))
                    (do
                      (self.logUtil:putF (: (self:getTransformInfoInterface) "log") self "setTemplateAsInputStream()")))
                  (if (LogConfigTypes.LOGGING:contains (. (LogConfigTypeFactory.getInstance) "TAGHELPERFACTORY"))
                    (do
                      (self.logUtil:putF (.. ((. (require "allbinary_java") "to_string") "Template File isFile=") ((. (require "allbinary_java") "to_string") (file:isFile))) self "setTemplateAsInputStream()")))
                  (if (file:isFile)
                    (do
                      (set inputStream (AbFileInputStream.createFromAbFile file))
                      (set outputStream ((. (require "java.io.ByteArrayOutputStream") "new")))
                      (set outputStream (self.streamUtil:get inputStream outputStream (java_typed_array "B" (java_new_array 0 16384))))
                      (if (LogConfigTypes.LOGGING:contains (. (LogConfigTypeFactory.getInstance) "TAGHELPERFACTORY"))
                        (do
                          (self.logUtil:putF (.. ((. (require "allbinary_java") "to_string") "Template: ") ((. (require "allbinary_java") "to_string") (tostring outputStream))) self "getTemplateAsInputStream()")))
                      (self:setInputStream (ByteArrayInputStream.new (outputStream:toByteArray)))
                      (self:setURIResolver (BasicUriResolver.new transformInfoTemplateData.UNCRYPTED_EXTENSION))
                      (do
                        "__jreturn"))
                    (values))))) (rawequal (or (or (and (< extension transformInfoTemplateData.ENCRYPTED_EXTENSION) (- 1)) (and (> extension transformInfoTemplateData.ENCRYPTED_EXTENSION) 1)) 0) 0)
            (do
              (var stringBuffer (StringMaker.new))
              (stringBuffer:append filePath)
              (stringBuffer:append (. (AbPathData.getInstance) "EXTENSION_SEP"))
              (stringBuffer:append transformInfoTemplateData.ENCRYPTED_EXTENSION)
              (var file (AbFile.createAbFile (tostring stringBuffer)))
              (if (file:isFile)
                (do
                  (self:setEncryptedTemplateFileAsInputStream file))))
            (do
              (error ((. (require "java.lang.Exception") "new") (.. ((. (require "allbinary_java") "to_string") "View Template File Type Is Not Recognized: ") ((. (require "allbinary_java") "to_string") (: (self:getTransformInfoInterface) "getTemplateFilePath")))) 0)
              (values))))
        (do
          (self:setEncryptedTemplateAsInputStream)
          (values))))))
  (if (not try_ok)
    (do
      (var e try_error)
      (if (not= (type e) "table")
        (do
          (set e ((. (require "java.lang.RuntimeException") "new") (tostring e)))))
      (if (LogConfigTypes.LOGGING:contains (. (LogConfigTypeFactory.getInstance) "TAGHELPERFACTORYERROR"))
        (do
          (self.logUtil:put "Failed to get Template Data" self "setTemplateAsInputStream()" e)))
      (error e 0)))
  (do
    (self.streamUtil:close outputStream)
    (self.streamUtil:close inputStream))
  (if (and try_ok (= try_error "__jreturn"))
    (do
      try_value)
    (do
      (error ((. (require "java.lang.Exception") "new") "Error setTemplateAsInputStream()") 0)
      (values))))
(java_overload BasicTransformer "setTemplateAsInputStream" 0)
BasicTransformer

