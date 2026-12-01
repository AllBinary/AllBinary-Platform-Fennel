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
;; package org.allbinary.input.automation.module.generic
(var GenericConfigData {})
(tset package.loaded "org.allbinary.input.automation.module.generic.GenericConfigData" GenericConfigData)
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
(set GenericConfigData.__index GenericConfigData)
(set GenericConfigData.className "GenericConfigData")
(set GenericConfigData.javaClassName "org.allbinary.input.automation.module.generic.GenericConfigData")
(fn GenericConfigData._jinit [self]
  self)
(fn GenericConfigData.new [...]
  (var self (setmetatable {} GenericConfigData))
  (GenericConfigData._jinit self ...)
  self)
(set GenericConfigData.RELATIVE_PATH "./")
(set GenericConfigData.CONFIG_PATH "modules/configs/")
(set GenericConfigData.MODULE_RELATIVE_PATH (.. ((. (require "allbinary_java") "to_string") (+ GenericConfigData.RELATIVE_PATH GenericConfigData.CONFIG_PATH)) ((. (require "allbinary_java") "to_string") "allbinary/input/automation/module/")))
(set GenericConfigData.GAME_MODULE_RELATIVE_PATH (.. ((. (require "allbinary_java") "to_string") GenericConfigData.MODULE_RELATIVE_PATH) ((. (require "allbinary_java") "to_string") "game/")))
(set GenericConfigData.MMO_GAME_MODULE_RELATIVE_PATH (.. ((. (require "allbinary_java") "to_string") GenericConfigData.GAME_MODULE_RELATIVE_PATH) ((. (require "allbinary_java") "to_string") "mmog/")))
(set GenericConfigData.FREE_MMO_GAME_MODULE_RELATIVE_PATH "free/")
GenericConfigData

