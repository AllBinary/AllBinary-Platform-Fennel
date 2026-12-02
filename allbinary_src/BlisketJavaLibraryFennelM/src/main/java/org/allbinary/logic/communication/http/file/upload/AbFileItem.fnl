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
(var jf_ret_1 false)
(var jf_val_1 nil)
(var jf_pack_1 nil)
(var AbFileItem {})
(tset package.loaded "org.allbinary.logic.communication.http.file.upload.AbFileItem" AbFileItem)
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
(var File (java_lazy "java.io.File"))
(var IOException (java_lazy "java.io.IOException"))
(var InputStream (java_lazy "java.io.InputStream"))
(var OutputStream (java_lazy "java.io.OutputStream"))
(var UnsupportedEncodingException (java_lazy "java.io.UnsupportedEncodingException"))
(var ForcedLogUtil (java_lazy "org.allbinary.logic.communication.log.ForcedLogUtil"))
(var LogUtil (java_lazy "org.allbinary.logic.communication.log.LogUtil"))
(var AbFile (java_lazy "org.allbinary.logic.io.file.AbFile"))
(var StringUtil (java_lazy "org.allbinary.logic.string.StringUtil"))
(var StringValidationUtil (java_lazy "org.allbinary.logic.string.StringValidationUtil"))
(var CommonStrings (java_lazy "org.allbinary.string.CommonStrings"))
(var FileItem (java_lazy "org.apache.commons.fileupload.FileItem"))
(var FileItemHeaders (java_lazy "org.apache.commons.fileupload.FileItemHeaders"))
(var FileItemUtil (java_lazy "org.apache.commons.fileupload.FileItemUtil"))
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
(set AbFileItem.__index AbFileItem)
(set AbFileItem.className "AbFileItem")
(set AbFileItem.javaClassName "org.allbinary.logic.communication.http.file.upload.AbFileItem")
(set AbFileItem.java_implements " FileItem ")
(do
  (set AbFileItem.java_interfaces (fn []
      [FileItem])))
(fn AbFileItem._init_fields [self]
  (set self.logUtil (LogUtil.getInstance))
  (set self.commonStrings (CommonStrings.getInstance))
  (if (= self.name_f nil)
    (do
      (set self.name_f nil)))
  (if (= self.fieldName nil)
    (do
      (set self.fieldName nil)))
  (if (= self.byteArray nil)
    (do
      (set self.byteArray nil))))
(fn AbFileItem._jinit [self name fieldName byteArray]
  (AbFileItem._init_fields self)
  (set self.name_f name)
  (set self.fieldName fieldName)
  (set self.byteArray byteArray)
  self)
(fn AbFileItem.new [...]
  (var self (setmetatable {} AbFileItem))
  (AbFileItem._jinit self ...)
  self)
(fn AbFileItem.getInputStream [self]
  (error (java_exception "IOException" self.commonStrings.NOT_IMPLEMENTED) 0)
  (values))
(fn AbFileItem.getContentType [self]
  nil)
(fn AbFileItem.getName [self]
  self.name_f)
(fn AbFileItem.isInMemory [self]
  true)
(fn AbFileItem.getSize [self]
  (or self.byteArray.n (length self.byteArray)))
(fn AbFileItem.get [self]
  self.byteArray)
(fn AbFileItem.getString_j1 [self encoding]
  ((fn [value]
      (var parts {})
      (for [index 1 (or value.n (length value))]
        (tset parts index (string.char (band (. value index) 0xFF))))
      (table.concat parts)) self.byteArray encoding))
(fn AbFileItem.getString_j0 [self]
  (var (try_ok try_error try_value) (pcall (fn []
      (do
        (values "__jreturn" (: (FileItemUtil.getInstance) "getString" self.byteArray))))))
  (if (not try_ok)
    (do
      (var e try_error)
      (if (not= (type e) "table")
        (do
          (set e ((. (require "java.lang.RuntimeException") "new") (tostring e)))))
      (if (LogConfigTypes.LOGGING:contains (. (LogConfigTypeFactory.getInstance) "HTTPERROR"))
        (do
          (self.logUtil:put self.commonStrings.EXCEPTION self "getString" e)))
      (. (StringUtil.getInstance) "EMPTY_STRING"))
    (do
      (if (and try_ok (= try_error "__jreturn"))
        (do
          try_value)
        (values)))))
(fn AbFileItem.getString [self ...]
  (var count (select "#" ...))
  (if (= count 1)
    (do
      (self:getString_j1 ...))
    (do
      (if (= count 0)
        (do
          (self:getString_j0 ...))
        (do
          (error (.. "No method getString takes " (.. count " arguments")))
          (values))))))
(set AbFileItem.getString__jdispatcher AbFileItem.getString)
(fn AbFileItem.write_j1_1 [self file]
  (error ((. (require "java.lang.Exception") "new") self.commonStrings.NOT_IMPLEMENTED) 0)
  (values))
(fn AbFileItem.write_j1_2 [self file]
  (error ((. (require "java.lang.Exception") "new") self.commonStrings.NOT_IMPLEMENTED) 0)
  (values))
(fn AbFileItem.write [self ...]
  (var count (select "#" ...))
  (if (= count 1)
    (do
      (self:write_j1 ...))
    (do
      (error (.. "No method write takes " (.. count " arguments")))
      (values))))
(set AbFileItem.write__jdispatcher AbFileItem.write)
(fn AbFileItem.write_j1 [self ...]
  (var java_a1 ...)
  (if (and true (or (= java_a1 nil) (java_is java_a1 "File")))
    (do
      (AbFileItem.write_j1_1 self ...))
    (do
      (AbFileItem.write_j1_2 self ...))))
(fn AbFileItem.delete [self]
  (ForcedLogUtil.log self.commonStrings.NOT_IMPLEMENTED "delete()")
  (values))
(fn AbFileItem.getFieldName [self]
  self.fieldName)
(fn AbFileItem.setFieldName [self name]
  (set self.fieldName name))
(fn AbFileItem.isFormField [self]
  (if (: (StringValidationUtil.getInstance) "isEmpty" self.fieldName)
    (do
      false)
    (do
      true)))
(fn AbFileItem.setFormField [self state] nil)
(fn AbFileItem.getOutputStream [self]
  (error (java_exception "IOException" self.commonStrings.NOT_IMPLEMENTED) 0)
  (values))
(fn AbFileItem.getHeaders [self]
  (error ((. (require "java.lang.RuntimeException") "new") self.commonStrings.NOT_IMPLEMENTED) 0)
  (values))
(fn AbFileItem.setHeaders [self fih]
  (error ((. (require "java.lang.RuntimeException") "new") self.commonStrings.NOT_IMPLEMENTED) 0)
  (values))
AbFileItem

