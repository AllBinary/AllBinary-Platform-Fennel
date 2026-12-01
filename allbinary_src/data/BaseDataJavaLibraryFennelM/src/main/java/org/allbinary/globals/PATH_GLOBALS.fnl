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
;; package org.allbinary.globals
(var PATH_GLOBALS {})
(tset package.loaded "org.allbinary.globals.PATH_GLOBALS" PATH_GLOBALS)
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
(var AbPathData (java_lazy "org.allbinary.logic.io.path.AbPathData"))
(var StringMaker (java_lazy "org.allbinary.logic.string.StringMaker"))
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
(set PATH_GLOBALS.__index PATH_GLOBALS)
(set PATH_GLOBALS.className "PATH_GLOBALS")
(set PATH_GLOBALS.javaClassName "org.allbinary.globals.PATH_GLOBALS")
(fn PATH_GLOBALS._init_fields [self]
  (if (= self.DATA_PATH nil)
    (do
      (set self.DATA_PATH nil)))
  (if (= self.INIT_PATH nil)
    (do
      (set self.INIT_PATH nil)))
  (if (= self.VIEWS_PATH nil)
    (do
      (set self.VIEWS_PATH nil)))
  (if (= self.LOG_PATH nil)
    (do
      (set self.LOG_PATH nil)))
  (if (= self.BACKUP_PATH nil)
    (do
      (set self.BACKUP_PATH nil))))
(fn PATH_GLOBALS.getInstance []
  PATH_GLOBALS.instance_f)
(fn PATH_GLOBALS._jinit [self]
  (PATH_GLOBALS._init_fields self)
  (var stringBuffer (StringMaker.new))
  (var abPathData (AbPathData.getInstance))
  (stringBuffer:append "data")
  (stringBuffer:append abPathData.SEPARATOR)
  (set self.DATA_PATH (tostring stringBuffer))
  (stringBuffer:delete 0 (: stringBuffer "length"))
  (stringBuffer:append self.DATA_PATH)
  (stringBuffer:append (. (CommonStrings.getInstance) "INIT"))
  (stringBuffer:append abPathData.SEPARATOR)
  (set self.INIT_PATH (tostring stringBuffer))
  (stringBuffer:delete 0 (: stringBuffer "length"))
  (stringBuffer:append self.DATA_PATH)
  (stringBuffer:append "log")
  (stringBuffer:append abPathData.SEPARATOR)
  (set self.LOG_PATH (tostring stringBuffer))
  (stringBuffer:delete 0 (: stringBuffer "length"))
  (stringBuffer:append self.DATA_PATH)
  (stringBuffer:append "backup")
  (stringBuffer:append abPathData.SEPARATOR)
  (set self.BACKUP_PATH (tostring stringBuffer))
  (stringBuffer:delete 0 (: stringBuffer "length"))
  (stringBuffer:append self.INIT_PATH)
  (stringBuffer:append "views")
  (stringBuffer:append abPathData.SEPARATOR)
  (set self.VIEWS_PATH (tostring stringBuffer))
  self)
(fn PATH_GLOBALS.new [...]
  (var self (setmetatable {} PATH_GLOBALS))
  (PATH_GLOBALS._jinit self ...)
  self)
(set PATH_GLOBALS.instance_f (PATH_GLOBALS.new))
PATH_GLOBALS

