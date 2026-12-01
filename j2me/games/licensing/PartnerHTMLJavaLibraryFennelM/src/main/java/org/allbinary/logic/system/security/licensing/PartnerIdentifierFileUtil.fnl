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
(var ResourceUtil (java_lazy "org.allbinary.data.resource.ResourceUtil"))
(var LogUtil (java_lazy "org.allbinary.logic.communication.log.LogUtil"))
(var StringUtil (java_lazy "org.allbinary.logic.string.StringUtil"))
(var CommonStrings (java_lazy "org.allbinary.string.CommonStrings"))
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
      (var partnerString (. (StringUtil.getInstance) "EMPTY_STRING"))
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

