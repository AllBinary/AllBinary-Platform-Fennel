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
;; package org.allbinary.logic.system.security.licensing
(var PartnerIdentifierFileUtil {})
(tset package.loaded "org.allbinary.logic.system.security.licensing.PartnerIdentifierFileUtil" PartnerIdentifierFileUtil)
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
(var InputStreamReader (java_lazy "java.io.InputStreamReader"))
(var ResourceUtil (java_lazy "org.allbinary.data.resource.ResourceUtil"))
(var LogUtil (java_lazy "org.allbinary.logic.communication.log.LogUtil"))
(var StringUtil (java_lazy "org.allbinary.logic.string.StringUtil"))
(var CommonStrings (java_lazy "org.allbinary.string.CommonStrings"))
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
(set PartnerIdentifierFileUtil.__index PartnerIdentifierFileUtil)
(set PartnerIdentifierFileUtil.className "PartnerIdentifierFileUtil")
(set PartnerIdentifierFileUtil.javaClassName "org.allbinary.logic.system.security.licensing.PartnerIdentifierFileUtil")
(fn PartnerIdentifierFileUtil._init_fields [self]
  (set self.logUtil (LogUtil.getInstance))
  (set self.FILE_NAME "partner.txt"))
(fn PartnerIdentifierFileUtil._jinit [self]
  (PartnerIdentifierFileUtil._init_fields self)
  self)
(fn PartnerIdentifierFileUtil.new []
  (PartnerIdentifierFileUtil._jinit (setmetatable {} PartnerIdentifierFileUtil)))
(fn PartnerIdentifierFileUtil.getInstance []
  PartnerIdentifierFileUtil.instance_f)
(fn PartnerIdentifierFileUtil.get [self]
  (var (try_ok try_error try_value) (pcall (fn []
      (var resourceUtil (ResourceUtil.getInstance))
      (var inputStream (resourceUtil:getResourceAsStream self.FILE_NAME))
      (var inputStreamReader (InputStreamReader.new inputStream))
      (var chars (java_new_array "\0" 30))
      (var size (inputStreamReader:read chars))
      (var partnerString (. (StringUtil.getInstance) "EMPTY_STRING"))
      (if (> size 0)
        (do
          (set partnerString ((fn [value offset count]
      (var parts {})
      (for [index (+ offset 1) (+ offset count)]
        (var item (. value index))
        (if (= (type item) "string")
          (do
            (tset parts (+ (length parts) 1) item))
          (do
            (tset parts (+ (length parts) 1) (string.char (band item 0xFF))))))
      (table.concat parts)) chars 0 size))))
      (inputStreamReader:close)
      (do
        (values "__jreturn" partnerString)))))
  (if (not try_ok)
    (do
      (var e try_error)
      (if (not= (type e) "table")
        (do
          (set e ((. (require "java.lang.RuntimeException") "new") (tostring e)))))
      (var commonStrings (CommonStrings.getInstance))
      (self.logUtil:put commonStrings.EXCEPTION self commonStrings.GET e)
      (. (StringUtil.getInstance) "NULL_STRING"))
    (do
      (if (and try_ok (= try_error "__jreturn"))
        (do
          try_value)
        (values)))))
(set PartnerIdentifierFileUtil.instance_f (PartnerIdentifierFileUtil.new))
PartnerIdentifierFileUtil

