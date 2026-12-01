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
(var PlatformFormInputMappingFactory {})
(tset package.loaded "org.allbinary.game.input.PlatformFormInputMappingFactory" PlatformFormInputMappingFactory)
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
(var InputToGameKeyMapping (java_lazy "org.allbinary.game.input.mapping.InputToGameKeyMapping"))
(var BasicTouchInputFactory (java_lazy "org.allbinary.input.motion.button.BasicTouchInputFactory"))
(var NullUtil (java_lazy "org.allbinary.logic.NullUtil"))
(var LogUtil (java_lazy "org.allbinary.logic.communication.log.LogUtil"))
(var CommonStrings (java_lazy "org.allbinary.string.CommonStrings"))
(var GameKeyFactory (java_lazy "org.allbinary.game.input.GameKeyFactory"))
(var PCKeyFactory (java_lazy "org.allbinary.game.input.PCKeyFactory"))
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
(set PlatformFormInputMappingFactory.__index PlatformFormInputMappingFactory)
(set PlatformFormInputMappingFactory.className "PlatformFormInputMappingFactory")
(set PlatformFormInputMappingFactory.javaClassName "org.allbinary.game.input.PlatformFormInputMappingFactory")
(fn PlatformFormInputMappingFactory._init_fields [self]
  (set self.logUtil (LogUtil.getInstance))
  (set self.inputToGameKeyMapping (InputToGameKeyMapping.getNullInstance)))
(fn PlatformFormInputMappingFactory._jinit [self]
  (PlatformFormInputMappingFactory._init_fields self)
  self)
(fn PlatformFormInputMappingFactory.new []
  (PlatformFormInputMappingFactory._jinit (setmetatable {} PlatformFormInputMappingFactory)))
(fn PlatformFormInputMappingFactory.getInstance []
  (if (rawequal PlatformFormInputMappingFactory.instance_f (. (NullUtil.getInstance) "NULL_OBJECT"))
    (do
      (set PlatformFormInputMappingFactory.instance_f (PlatformFormInputMappingFactory.new))))
  PlatformFormInputMappingFactory.instance_f)
(fn PlatformFormInputMappingFactory.getOrCreate [self]
  (var (try_ok try_error try_value) (pcall (fn []
      (if (rawequal self.inputToGameKeyMapping (InputToGameKeyMapping.getNullInstance))
        (do
          (var pcKeyFactory (PCKeyFactory.getInstance))
          (var inputToGameKeyMapping (InputToGameKeyMapping.new))
          (var gameKeyFactory (GameKeyFactory.getInstance))
          (var basicTouchInputFactory (BasicTouchInputFactory.getInstance))
          (inputToGameKeyMapping:add gameKeyFactory.UP pcKeyFactory.DPAD_UP)
          (inputToGameKeyMapping:add gameKeyFactory.DOWN pcKeyFactory.DPAD_DOWN)
          (inputToGameKeyMapping:add gameKeyFactory.LEFT pcKeyFactory.DPAD_LEFT)
          (inputToGameKeyMapping:add gameKeyFactory.RIGHT pcKeyFactory.DPAD_RIGHT)
          (inputToGameKeyMapping:add gameKeyFactory.KEY_NUM1 pcKeyFactory.ENTER)
          (inputToGameKeyMapping:add gameKeyFactory.UP basicTouchInputFactory.UP)
          (inputToGameKeyMapping:add gameKeyFactory.LEFT basicTouchInputFactory.LEFT)
          (inputToGameKeyMapping:add gameKeyFactory.RIGHT basicTouchInputFactory.RIGHT)
          (inputToGameKeyMapping:add gameKeyFactory.DOWN basicTouchInputFactory.DOWN)
          (set self.inputToGameKeyMapping inputToGameKeyMapping))))))
  (if (not try_ok)
    (do
      (var e try_error)
      (if (not= (type e) "table")
        (do
          (set e ((. (require "java.lang.RuntimeException") "new") (tostring e)))))
      (var commonStrings (CommonStrings.getInstance))
      (self.logUtil:put commonStrings.EXCEPTION self commonStrings.GET_INSTANCE e)))
  self.inputToGameKeyMapping)
(set PlatformFormInputMappingFactory.instance_f (. (NullUtil.getInstance) "NULL_OBJECT"))
PlatformFormInputMappingFactory

