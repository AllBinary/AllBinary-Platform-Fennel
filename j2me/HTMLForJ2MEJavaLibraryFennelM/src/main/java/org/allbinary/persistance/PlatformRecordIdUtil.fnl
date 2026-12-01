;; 
;; AllBinary Open License Version 1
;; Copyright (c) 2022 AllBinary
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
;; package org.allbinary.persistance
(var PlatformRecordIdUtil {})
(tset package.loaded "org.allbinary.persistance.PlatformRecordIdUtil" PlatformRecordIdUtil)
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
(var CommonSeps (java_lazy "org.allbinary.string.CommonSeps"))
(var StringMaker (java_lazy "org.allbinary.logic.string.StringMaker"))
(var AbeClientInformationInterface (java_lazy "org.allbinary.logic.system.security.licensing.AbeClientInformationInterface"))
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
(set PlatformRecordIdUtil.__index PlatformRecordIdUtil)
(set PlatformRecordIdUtil.className "PlatformRecordIdUtil")
(set PlatformRecordIdUtil.javaClassName "org.allbinary.persistance.PlatformRecordIdUtil")
(fn PlatformRecordIdUtil._init_fields [self]
  (set self.PLATFORM_SHORT_NAME "HTML"))
(fn PlatformRecordIdUtil._jinit [self]
  (PlatformRecordIdUtil._init_fields self)
  self)
(fn PlatformRecordIdUtil.new []
  (PlatformRecordIdUtil._jinit (setmetatable {} PlatformRecordIdUtil)))
(fn PlatformRecordIdUtil.getInstance []
  PlatformRecordIdUtil.instance_f)
(fn PlatformRecordIdUtil.getRecordId [self abeClientInformation baseRecordId]
  (tostring (: (: (: (: (StringMaker.new) "append" (abeClientInformation:toShortString)) "append" (. (CommonSeps.getInstance) "UNDERSCORE")) "append" self.PLATFORM_SHORT_NAME) "append" baseRecordId)))
(set PlatformRecordIdUtil.instance_f (PlatformRecordIdUtil.new))
PlatformRecordIdUtil

