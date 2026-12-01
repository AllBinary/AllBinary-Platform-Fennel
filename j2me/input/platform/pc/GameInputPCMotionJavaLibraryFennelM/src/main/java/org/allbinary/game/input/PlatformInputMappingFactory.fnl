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
;; package org.allbinary.game.input
(var PlatformInputMappingFactory {})
(tset package.loaded "org.allbinary.game.input.PlatformInputMappingFactory" PlatformInputMappingFactory)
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
(var PersistentInputMapping (java_lazy "org.allbinary.game.input.mapping.PersistentInputMapping"))
(var LogUtil (java_lazy "org.allbinary.logic.communication.log.LogUtil"))
(var CommonStrings (java_lazy "org.allbinary.string.CommonStrings"))
(var MotionLaptopGameInputMapping (java_lazy "org.allbinary.game.input.MotionLaptopGameInputMapping"))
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
(set PlatformInputMappingFactory.__index PlatformInputMappingFactory)
(set PlatformInputMappingFactory.className "PlatformInputMappingFactory")
(set PlatformInputMappingFactory.javaClassName "org.allbinary.game.input.PlatformInputMappingFactory")
(fn PlatformInputMappingFactory._init_fields [self]
  (set self.logUtil (LogUtil.getInstance))
  (set self.inputToGameKeyMapping (PersistentInputMapping.getNullInstance)))
(fn PlatformInputMappingFactory._jinit [self]
  (PlatformInputMappingFactory._init_fields self)
  self)
(fn PlatformInputMappingFactory.new []
  (PlatformInputMappingFactory._jinit (setmetatable {} PlatformInputMappingFactory)))
(fn PlatformInputMappingFactory.getInstance []
  PlatformInputMappingFactory.instance_f)
(fn PlatformInputMappingFactory.getPersistentInputMappingInstance [self]
  (var (try_ok try_error try_value) (pcall (fn []
      (if (rawequal self.inputToGameKeyMapping (PersistentInputMapping.getNullInstance))
        (do
          (set self.inputToGameKeyMapping (MotionLaptopGameInputMapping.new)))))))
  (if (not try_ok)
    (do
      (var e try_error)
      (if (not= (type e) "table")
        (do
          (set e ((. (require "java.lang.RuntimeException") "new") (tostring e)))))
      (var commonStrings (CommonStrings.getInstance))
      (self.logUtil:put commonStrings.EXCEPTION self commonStrings.GET_INSTANCE e)))
  self.inputToGameKeyMapping)
(set PlatformInputMappingFactory.instance_f (PlatformInputMappingFactory.new))
PlatformInputMappingFactory

