;; Generated Code Do Not Modify
;; package org.apache.commons.fileupload
(var jf_ret_1 false)
(var jf_val_1 nil)
(var jf_pack_1 nil)
(var FileItemUtil {})
(tset package.loaded "org.apache.commons.fileupload.FileItemUtil" FileItemUtil)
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
(var ByteArrayOutputStream (java_lazy "java.io.ByteArrayOutputStream"))
(var InputStream (java_lazy "java.io.InputStream"))
(var LogUtil (java_lazy "org.allbinary.logic.communication.log.LogUtil"))
(var StreamUtil (java_lazy "org.allbinary.logic.io.StreamUtil"))
(var AbFile (java_lazy "org.allbinary.logic.io.file.AbFile"))
(var AbFileNativeUtil (java_lazy "org.allbinary.logic.io.file.AbFileNativeUtil"))
(var StringMaker (java_lazy "org.allbinary.logic.string.StringMaker"))
(var FileItem (java_lazy "org.apache.commons.fileupload.FileItem"))
(var FileItemStream (java_lazy "org.apache.commons.fileupload.FileItemStream"))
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
  (var jf_ret_9 false)
  (var jf_val_9 nil)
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
              (each [_ each_jf (pairs (interfaces)) &until jf_ret_9]
                (if (java_is_interface each_jf name (+ depth 1))
                  (do
                    (set jf_ret_9 true) (set jf_val_9 true))))))
          (if jf_ret_9 jf_val_9
            (do
            (var parent (getmetatable interface))
            (and (and (not= parent nil) (not= parent.__index interface)) (java_is_interface parent.__index name (+ depth 1))))))))))
(fn java_class_matches [class name]
  (var jf_ret_11 false)
  (var jf_val_11 nil)
  (var class class)
  (while (and (not jf_ret_11) (= (type class) "table"))
    (set class (java_real class))
    (if (= (rawget class "className") name)
      (do
        (set jf_ret_11 true) (set jf_val_11 true)))
    (when (not jf_ret_11)
      (var implements (rawget class "java_implements"))
      (if (and (not= implements nil) (string.find implements (.. " " (.. name " ")) 1 true))
        (do
          (set jf_ret_11 true) (set jf_val_11 true)))
      (when (not jf_ret_11)
        (var interfaces (rawget class "java_interfaces"))
        (if (not= interfaces nil)
          (do
            (each [_ each_jf (pairs (interfaces)) &until jf_ret_11]
              (if (java_is_interface each_jf name 0)
                (do
                  (set jf_ret_11 true) (set jf_val_11 true))))))
        (when (not jf_ret_11)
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
  (if jf_ret_11 jf_val_11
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
(set FileItemUtil.__index FileItemUtil)
(set FileItemUtil.className "FileItemUtil")
(set FileItemUtil.javaClassName "org.apache.commons.fileupload.FileItemUtil")
(fn FileItemUtil._init_fields [self]
  (set self.logUtil (LogUtil.getInstance))
  (set self.DEFAULT_CHARSET "ISO-8859-1"))
(fn FileItemUtil._jinit [self]
  (FileItemUtil._init_fields self)
  self)
(fn FileItemUtil.new []
  (FileItemUtil._jinit (setmetatable {} FileItemUtil)))
(fn FileItemUtil.getInstance []
  FileItemUtil.instance_f)
(fn FileItemUtil.getString_j1_1 [self byteArray]
  ((fn [value]
      (var parts {})
      (for [index 1 (or value.n (length value))]
        (tset parts index (string.char (band (. value index) 0xFF))))
      (table.concat parts)) byteArray self.DEFAULT_CHARSET))
(fn FileItemUtil.getString_j1_2 [self fileItem]
  (String.new (self:getBytes fileItem) self.DEFAULT_CHARSET))
(fn FileItemUtil.getString [self ...]
  (var count (select "#" ...))
  (if (= count 1)
    (do
      (self:getString_j1 ...))
    (do
      (error (.. "No method getString takes " (.. count " arguments")))
      (values))))
(set FileItemUtil.getString__jdispatcher FileItemUtil.getString)
(fn FileItemUtil.getString_j1 [self ...]
  (var java_a1 ...)
  (if (and true (or (= java_a1 nil) (and (and (and (= (type java_a1) "table") (= (getmetatable java_a1) nil)) (or (= java_a1.jt nil) (= java_a1.jt "B"))) (or (= (. java_a1 1) nil) (= (math.type (. java_a1 1)) "integer")))))
    (do
      (FileItemUtil.getString_j1_1 self ...))
    (do
      (FileItemUtil.getString_j1_2 self ...))))
(fn FileItemUtil.getBytes [self fileItem]
  (var streamUtil (StreamUtil.getInstance))
  (var inputStream nil)
  (var outputStream nil)
  (var (try_ok try_error try_value) (pcall (fn []
      (set inputStream (fileItem:openStream))
      (set outputStream ((. (require "java.io.ByteArrayOutputStream") "new")))
      (if (fileItem:isFormField)
        (do
          (self.logUtil:putF (.. ((. (require "allbinary_java") "to_string") "FileItemStream FieldName: ") ((. (require "allbinary_java") "to_string") (fileItem:getFieldName))) self "write()"))
        (do
          (var stringBuffer (StringMaker.new))
          (stringBuffer:append "Uploaded File FieldName: ")
          (stringBuffer:append (fileItem:getFieldName))
          (stringBuffer:append " name = ")
          (stringBuffer:append (fileItem:getName))
          (self.logUtil:putF (tostring stringBuffer) self "write()")))
      (set outputStream (streamUtil:get inputStream outputStream (java_typed_array "B" (java_new_array 0 16384))))
      (do
        (values "__jreturn" (outputStream:toByteArray))))))
  (do
    (streamUtil:close outputStream)
    (streamUtil:close inputStream))
  (if (not try_ok)
    (do
      (error try_error 0)))
  (if (and try_ok (= try_error "__jreturn"))
    (do
      try_value)
    (values)))
(fn FileItemUtil.write [self fileItem file]
  (fileItem:write (AbFileNativeUtil.get file))
  (values))
(set FileItemUtil.instance_f (FileItemUtil.new))
FileItemUtil

