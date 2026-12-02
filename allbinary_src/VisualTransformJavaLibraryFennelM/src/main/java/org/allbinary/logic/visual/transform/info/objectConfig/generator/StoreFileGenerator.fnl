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
;; package org.allbinary.logic.visual.transform.info.objectConfig.generator
(var jf_ret_1 false)
(var jf_val_1 nil)
(var jf_pack_1 nil)
(var StoreFileGenerator {})
(tset package.loaded "org.allbinary.logic.visual.transform.info.objectConfig.generator.StoreFileGenerator" StoreFileGenerator)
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
(var InputStream (java_lazy "java.io.InputStream"))
(var HashMap (java_lazy "java.util.HashMap"))
(var URLGLOBALS (java_lazy "org.allbinary.globals.URLGLOBALS"))
(var StdUtil (java_lazy "org.allbinary.logic.StdUtil"))
(var WeblisketSession (java_lazy "org.allbinary.logic.communication.http.request.session.WeblisketSession"))
(var LogUtil (java_lazy "org.allbinary.logic.communication.log.LogUtil"))
(var InputOutputTypeData (java_lazy "org.allbinary.logic.io.InputOutputTypeData"))
(var AbFile (java_lazy "org.allbinary.logic.io.file.AbFile"))
(var FileUtil (java_lazy "org.allbinary.logic.io.file.FileUtil"))
(var AbPath (java_lazy "org.allbinary.logic.io.path.AbPath"))
(var AbPathData (java_lazy "org.allbinary.logic.io.path.AbPathData"))
(var StringMaker (java_lazy "org.allbinary.logic.string.StringMaker"))
(var StringUtil (java_lazy "org.allbinary.logic.string.StringUtil"))
(var StringValidationUtil (java_lazy "org.allbinary.logic.string.StringValidationUtil"))
(var Replace (java_lazy "org.allbinary.logic.string.regex.replace.Replace"))
(var TransformInfoHttpInterface (java_lazy "org.allbinary.logic.visual.transform.info.TransformInfoHttpInterface"))
(var TransformInfoHttpStoreInterface (java_lazy "org.allbinary.logic.visual.transform.info.TransformInfoHttpStoreInterface"))
(var TransformInfoInterface (java_lazy "org.allbinary.logic.visual.transform.info.TransformInfoInterface"))
(var TransformInfosData (java_lazy "org.allbinary.logic.visual.transform.info.TransformInfosData"))
(var CommonSeps (java_lazy "org.allbinary.string.CommonSeps"))
(var CommonStrings (java_lazy "org.allbinary.string.CommonStrings"))
(var LogConfigTypeFactory (java_lazy "org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory"))
(var LogConfigTypes (java_lazy "org.allbinary.logic.communication.log.config.type.LogConfigTypes"))
(var TransformInfoObjectConfigGenerator (require "org.allbinary.logic.visual.transform.info.objectConfig.generator.TransformInfoObjectConfigGenerator"))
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
(fn java_is_interface [interface name depth]
  (var jf_ret_11 false)
  (var jf_val_11 nil)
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
              (each [_ each_jf (pairs (interfaces)) &until jf_ret_11]
                (if (java_is_interface each_jf name (+ depth 1))
                  (do
                    (set jf_ret_11 true) (set jf_val_11 true))))))
          (if jf_ret_11 jf_val_11
            (do
            (var parent (getmetatable interface))
            (and (and (not= parent nil) (not= parent.__index interface)) (java_is_interface parent.__index name (+ depth 1))))))))))
(fn java_class_matches [class name]
  (var jf_ret_13 false)
  (var jf_val_13 nil)
  (var class class)
  (while (and (not jf_ret_13) (= (type class) "table"))
    (set class (java_real class))
    (if (= (rawget class "className") name)
      (do
        (set jf_ret_13 true) (set jf_val_13 true)))
    (when (not jf_ret_13)
      (var implements (rawget class "java_implements"))
      (if (and (not= implements nil) (string.find implements (.. " " (.. name " ")) 1 true))
        (do
          (set jf_ret_13 true) (set jf_val_13 true)))
      (when (not jf_ret_13)
        (var interfaces (rawget class "java_interfaces"))
        (if (not= interfaces nil)
          (do
            (each [_ each_jf (pairs (interfaces)) &until jf_ret_13]
              (if (java_is_interface each_jf name 0)
                (do
                  (set jf_ret_13 true) (set jf_val_13 true))))))
        (when (not jf_ret_13)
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
  (if jf_ret_13 jf_val_13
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
(set StoreFileGenerator.__index StoreFileGenerator)
(set StoreFileGenerator.className "StoreFileGenerator")
(set StoreFileGenerator.javaClassName "org.allbinary.logic.visual.transform.info.objectConfig.generator.StoreFileGenerator")
(setmetatable StoreFileGenerator {"__index" TransformInfoObjectConfigGenerator})
(fn StoreFileGenerator._init_fields [self]
  (set self.logUtil (LogUtil.getInstance))
  (set self.commonStrings (CommonStrings.getInstance))
  (if (= self.output nil)
    (do
      (set self.output nil)))
  (if (= self.fileAbPath nil)
    (do
      (set self.fileAbPath nil)))
  (if (= self.file nil)
    (do
      (set self.file nil))))
(fn StoreFileGenerator._jinit [self transformInfoInterface]
  (java_super_init TransformInfoObjectConfigGenerator self)
  (StoreFileGenerator._init_fields self)
  (var httpTransformInfoInterface transformInfoInterface)
  (var weblisketSession (WeblisketSession.new (httpTransformInfoInterface:getPropertiesHashMap) (httpTransformInfoInterface:getPageContext)))
  (var stringBuffer (StringMaker.new))
  (stringBuffer:append (URLGLOBALS.getWebappPath))
  (stringBuffer:append (weblisketSession:getStoreName))
  (stringBuffer:append (. (AbPathData.getInstance) "SEPARATOR"))
  (var abPath (AbPath.new (tostring stringBuffer) (. (StringUtil.getInstance) "EMPTY_STRING")))
  (var fileName (: (httpTransformInfoInterface:getPropertiesHashMap) "get" (. (InputOutputTypeData.getInstance) "FILE")))
  (var stringValidationUtil (StringValidationUtil.getInstance))
  (if (stringValidationUtil:isEmpty fileName)
    (do
      (var transformInfoHttpStoreInterface transformInfoInterface)
      (set fileName (: (transformInfoInterface:getName) "substring" (+ (: (transformInfoHttpStoreInterface:getStoreName) "length") 1)))
      (var outputMappingHashMap (: (StdUtil.getInstance) "createHashMap"))
      (outputMappingHashMap:put (. (TransformInfosData.getInstance) "PREVIEW") "Preview")
      (outputMappingHashMap:put (. (TransformInfosData.getInstance) "SMALL_PREVIEW") "SmallPreview")
      (outputMappingHashMap:put (. (CommonSeps.getInstance) "SPACE") (. (StringUtil.getInstance) "EMPTY_STRING"))
      (var replace (Replace.new outputMappingHashMap))
      (set fileName (replace:all fileName))))
  (if (stringValidationUtil:isEmpty fileName)
    (do
      (error ((. (require "java.lang.Exception") "new") "TransformInfoObjectConfigGenerator FileName Not Specified") 0)))
  (var tempOutput (: (httpTransformInfoInterface:getPropertiesHashMap) "get" (. (InputOutputTypeData.getInstance) "NAME")))
  (if (stringValidationUtil:isEmpty tempOutput)
    (do
      (set tempOutput (. (InputOutputTypeData.getInstance) "DEFAULT"))))
  (set self.output tempOutput)
  (if (stringValidationUtil:isEmpty self.output)
    (do
      (error ((. (require "java.lang.Exception") "new") "TransformInfoObjectConfigGenerator Output=extension Not Specified") 0)))
  (set stringBuffer (StringMaker.new))
  (stringBuffer:append fileName)
  (stringBuffer:append (. (AbPathData.getInstance) "EXTENSION_SEP"))
  (stringBuffer:append self.output)
  (set abPath (AbPath.new (tostring abPath) (tostring stringBuffer)))
  (set self.fileAbPath abPath)
  (set self.file (AbFile.createAbFileFromAbPath self.fileAbPath))
  (if (LogConfigTypes.LOGGING:contains (. (LogConfigTypeFactory.getInstance) "VIEW"))
    (do
      (self.logUtil:putF (.. ((. (require "allbinary_java") "to_string") "File: ") ((. (require "allbinary_java") "to_string") (tostring self.fileAbPath))) self self.commonStrings.CONSTRUCTOR)))
  self)
(fn StoreFileGenerator.new [...]
  (var self (setmetatable {} StoreFileGenerator))
  (StoreFileGenerator._jinit self ...)
  self)
(fn StoreFileGenerator.process [self input]
  (if (LogConfigTypes.LOGGING:contains (. (LogConfigTypeFactory.getInstance) "VIEW"))
    (do
      (self.logUtil:putF "Processing" self self.commonStrings.PROCESS)))
  (if (not (pick-values 1 (self.file:exists)))
    (do
      (self.file:createNewFile)))
  (if (self.file:exists)
    (do
      (var inputStream (ByteArrayInputStream.new [(string.byte input 1 (- 1))]))
      (: (FileUtil.getInstance) "write" inputStream self.file))
    (do
      (error ((. (require "java.lang.Exception") "new") (.. ((. (require "allbinary_java") "to_string") "Could Not Create: ") ((. (require "allbinary_java") "to_string") (tostring self.fileAbPath)))) 0)))
  (if (LogConfigTypes.LOGGING:contains (. (LogConfigTypeFactory.getInstance) "VIEW"))
    (do
      (self.logUtil:putF "Processed" self self.commonStrings.PROCESS)))
  (. (StringUtil.getInstance) "EMPTY_STRING"))
(do
  (java_overload StoreFileGenerator "process" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (= (type java_a1) "string"))))))
StoreFileGenerator

