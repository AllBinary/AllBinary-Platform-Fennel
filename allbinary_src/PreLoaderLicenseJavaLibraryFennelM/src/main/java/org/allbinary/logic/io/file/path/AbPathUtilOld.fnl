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
;; package org.allbinary.logic.io.file.path
(var jf_ret_1 false)
(var jf_val_1 nil)
(var jf_pack_1 nil)
(var AbPathUtilOld {})
(tset package.loaded "org.allbinary.logic.io.file.path.AbPathUtilOld" AbPathUtilOld)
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
(var LogUtil (java_lazy "org.allbinary.logic.communication.log.LogUtil"))
(var FilePathData (java_lazy "org.allbinary.logic.io.file.FilePathData"))
(var AbFilePath (java_lazy "org.allbinary.logic.io.path.AbFilePath"))
(var AbPath (java_lazy "org.allbinary.logic.io.path.AbPath"))
(var AbPathData (java_lazy "org.allbinary.logic.io.path.AbPathData"))
(var StringUtil (java_lazy "org.allbinary.logic.string.StringUtil"))
(var StringValidationUtil (java_lazy "org.allbinary.logic.string.StringValidationUtil"))
(var LogConfigTypeFactory (java_lazy "org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory"))
(var LogConfigTypes (java_lazy "org.allbinary.logic.communication.log.config.type.LogConfigTypes"))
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
(set AbPathUtilOld.__index AbPathUtilOld)
(set AbPathUtilOld.className "AbPathUtilOld")
(set AbPathUtilOld.javaClassName "org.allbinary.logic.io.file.path.AbPathUtilOld")
(fn AbPathUtilOld._init_fields [self]
  (set self.logUtil (LogUtil.getInstance))
  (set self.abPathData (AbPathData.getInstance))
  (set self.filePathData (FilePathData.getInstance)))
(fn AbPathUtilOld.getInstance []
  AbPathUtilOld.instance_f)
(fn AbPathUtilOld._jinit [self]
  (AbPathUtilOld._init_fields self)
  self)
(fn AbPathUtilOld.new [...]
  (var self (setmetatable {} AbPathUtilOld))
  (AbPathUtilOld._jinit self ...)
  self)
(fn AbPathUtilOld.getExtension_j1_1 [self abFilePath]
  (self:getExtension (tostring abFilePath)))
(fn AbPathUtilOld.getExtension_j1_2 [self abPath]
  (self:getExtension (tostring abPath)))
(fn AbPathUtilOld.getExtension_j1_3 [self filePath]
  (if (< (length filePath) AbPathUtilOld.MIN)
    (do
      (error ((. (require "java.lang.Exception") "new") "Could not be a file path since its less that 4 characters") 0)))
  (var beginIndex (- (length filePath) AbPathUtilOld.MIN))
  (var extension (string.sub filePath (+ (+ beginIndex 1) 1)))
  (if (LogConfigTypes.LOGGING:contains (. (LogConfigTypeFactory.getInstance) "VIEW"))
    (do
      (self.logUtil:putF (.. ((. (require "allbinary_java") "to_string") "FileExtension: ") ((. (require "allbinary_java") "to_string") extension)) self "getExtension()")))
  extension)
(fn AbPathUtilOld.getExtension [self ...]
  (var count (select "#" ...))
  (if (= count 1)
    (do
      (self:getExtension_j1 ...))
    (do
      (error (.. "No method getExtension takes " (.. count " arguments")))
      (values))))
(set AbPathUtilOld.getExtension__jdispatcher AbPathUtilOld.getExtension)
(fn AbPathUtilOld.getExtension_j1 [self ...]
  (var java_a1 ...)
  (if (and true (or (= java_a1 nil) (java_is java_a1 "AbFilePath")))
    (do
      (AbPathUtilOld.getExtension_j1_1 self ...))
    (do
      (if (and true (or (= java_a1 nil) (java_is java_a1 "AbPath")))
        (do
          (AbPathUtilOld.getExtension_j1_2 self ...))
        (do
          (AbPathUtilOld.getExtension_j1_3 self ...))))))
(fn AbPathUtilOld.getWithoutExtension_j1_1 [self abFilePath]
  (self:getWithoutExtension (tostring abFilePath)))
(fn AbPathUtilOld.getWithoutExtension_j1_2 [self abPath]
  (self:getWithoutExtension (tostring abPath)))
(fn AbPathUtilOld.getWithoutExtension_j1_3 [self filePath]
  (if (< (length filePath) AbPathUtilOld.MIN)
    (do
      (error ((. (require "java.lang.Exception") "new") "Could not be a file path since its less that 4 characters") 0)))
  (var endIndex (- (length filePath) AbPathUtilOld.MIN))
  (var pathWithoutExtension (string.sub filePath (+ 0 1) endIndex))
  (if (LogConfigTypes.LOGGING:contains (. (LogConfigTypeFactory.getInstance) "VIEW"))
    (do
      (self.logUtil:putF (.. ((. (require "allbinary_java") "to_string") "FileWithoutExtension: ") ((. (require "allbinary_java") "to_string") pathWithoutExtension)) self "getWithoutExtension()")))
  pathWithoutExtension)
(fn AbPathUtilOld.getWithoutExtension [self ...]
  (var count (select "#" ...))
  (if (= count 1)
    (do
      (self:getWithoutExtension_j1 ...))
    (do
      (error (.. "No method getWithoutExtension takes " (.. count " arguments")))
      (values))))
(set AbPathUtilOld.getWithoutExtension__jdispatcher AbPathUtilOld.getWithoutExtension)
(fn AbPathUtilOld.getWithoutExtension_j1 [self ...]
  (var java_a1 ...)
  (if (and true (or (= java_a1 nil) (java_is java_a1 "AbFilePath")))
    (do
      (AbPathUtilOld.getWithoutExtension_j1_1 self ...))
    (do
      (if (and true (or (= java_a1 nil) (java_is java_a1 "AbPath")))
        (do
          (AbPathUtilOld.getWithoutExtension_j1_2 self ...))
        (do
          (AbPathUtilOld.getWithoutExtension_j1_3 self ...))))))
(fn AbPathUtilOld.isValid [self path]
  (var jf_ret_33 false)
  (var jf_val_33 nil)
  (if (self:isValidStart path)
    (do
      (if (self:isValidEnd path)
        (do
          (set jf_ret_33 true) (set jf_val_33 true)))))
  (if jf_ret_33 jf_val_33
    (do
    false)))
(fn AbPathUtilOld.isValidStart [self path]
  (if (rawequal (string.sub path (+ 0 1) (+ 0 1)) self.abPathData.SEPARATORCHAR)
    (do
      true)
    (do
      false)))
(fn AbPathUtilOld.isValidEnd [self path]
  (if (: (StringValidationUtil.getInstance) "isEmpty" path)
    (do
      false)
    (do
      (if (rawequal (string.sub path (+ (- (length path) 1) 1) (+ (- (length path) 1) 1)) self.abPathData.SEPARATORCHAR)
        (do
          true)
        (do
          false)))))
(fn AbPathUtilOld.adjustStart [self path]
  (var path path)
  (if (not (pick-values 1 (self:isValidStart path)))
    (do
      (set path (.. ((. (require "allbinary_java") "to_string") self.abPathData.SEPARATOR) ((. (require "allbinary_java") "to_string") path)))))
  path)
(fn AbPathUtilOld.adjustEnd [self path]
  (var path path)
  (if (not (pick-values 1 (self:isValidEnd path)))
    (do
      (set path (.. ((. (require "allbinary_java") "to_string") path) ((. (require "allbinary_java") "to_string") self.abPathData.SEPARATOR)))))
  path)
(fn AbPathUtilOld.adjust [self path]
  (var path path)
  (if (: (StringValidationUtil.getInstance) "isEmpty" path)
    (do
      self.abPathData.SEPARATOR)
    (do
      (if (>= (- (or (string.find path "\\" 1 true) 0) 1) 0)
        (do
          (set path (path:replace "\\" self.abPathData.SEPARATORCHAR))))
      path)))
(fn AbPathUtilOld.getNameFromPath [self categoryPath]
  (var endIndex (categoryPath:lastIndexOf self.abPathData.SEPARATOR))
  (if (< endIndex 0)
    (do
      (set endIndex (categoryPath:lastIndexOf self.filePathData.SEPARATORCHAR))))
  (if (< endIndex 0)
    (do
      categoryPath)
    (do
      (if (rawequal (length categoryPath) (+ endIndex 1))
        (do
          (var categoryName (string.sub categoryPath (+ 0 1) endIndex))
          (self:getNameFromPath categoryName))
        (do
          (var categoryName (string.sub categoryPath (+ (+ endIndex 1) 1)))
          categoryName)))))
(fn AbPathUtilOld.removeNameFromPath [self categoryPath]
  (var endIndex (categoryPath:lastIndexOf self.abPathData.SEPARATOR))
  (if (< endIndex 0)
    (do
      (set endIndex (categoryPath:lastIndexOf self.filePathData.SEPARATORCHAR))))
  (if (< endIndex 0)
    (do
      (AbPath.createAbPath))
    (do
      (if (rawequal (length categoryPath) (+ endIndex 1))
        (do
          (self:removeNameFromPath (string.sub categoryPath (+ 0 1) (- endIndex 1))))
        (do
          (var categoryName (string.sub categoryPath (+ 0 1) endIndex))
          (AbPath.new categoryName (. (StringUtil.getInstance) "EMPTY_STRING")))))))
(set AbPathUtilOld.instance_f (AbPathUtilOld.new))
(set AbPathUtilOld.MIN 4)
AbPathUtilOld

