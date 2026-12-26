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
  (var module nil)
  (setmetatable {} {"__jmodule" name "__index" (fn [_ key]
      (set module (or module (require name)))
      (. module key)) "__newindex" (fn [_ key value]
      (set module (or module (require name)))
      (tset module key value))}))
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
(var java_fmod math.fmod)
(fn java_div_zero []
  (error ((. (require "java.lang.ArithmeticException") "new") "/ by zero") 0)
  (values))
(fn java_idiv [a b]
  (if (= b 0)
    (do
      (java_div_zero)))
  (var q (// a b))
  (if (and (< q 0) (not= (* q b) a))
    (do
      (set q (+ q 1))))
  (if (= q 0x80000000)
    (do
      (- 0x80000000))
    (do
      (bor q 0))))
(fn java_ldiv [a b]
  (if (= b 0)
    (do
      (java_div_zero)))
  (var q (// a b))
  (if (and (< q 0) (not= (* q b) a))
    (do
      (set q (+ q 1))))
  (bor q 0))
(fn java_irem [a b]
  (if (= b 0)
    (do
      (java_div_zero)))
  (java_fmod a b))
(fn java_div [a b]
  (if (and (= (math.type a) "integer") (= (math.type b) "integer"))
    (do
      (if (= b 0)
        (do
          (java_div_zero)))
      (var q (// a b))
      (if (and (< q 0) (not= (* q b) a))
        (do
          (set q (+ q 1))))
      q)
    (do
      (/ a b))))
(fn java_rem [a b]
  (if (and (and (= b 0) (= (math.type a) "integer")) (= (math.type b) "integer"))
    (do
      (java_div_zero)))
  (java_fmod a b))
(fn java_lsar [a n]
  (var n n)
  (set n (band n 63))
  (if (= n 63)
    (do
      (if (< a 0)
        (do
          (- 1))
        (do
          0)))
    (do
      (// a (lshift 1 n)))))
(fn java_int [value]
  (if (= (math.type value) "integer")
    (do
      (- (band (+ value 0x80000000) 0xFFFFFFFF) 0x80000000))
    (do
      (if (= (type value) "string")
        (do
          (var (ok code) (pcall utf8.codepoint value))
          (if (and ok (not= code nil))
            (do
              code)
            (do
              (or (string.byte value) 0))))
        (do
          (if (not= value value)
            (do
              0)
            (do
              (if (>= value 2147483647)
                (do
                  2147483647)
                (do
                  (if (<= value (- 2147483648))
                    (do
                      (- 2147483648))
                    (do
                      (if (< value 0)
                        (do
                          (bor (- (// (- value) 1)) 0))
                        (do
                          (bor (// value 1) 0))))))))))))))
(fn java_long [value]
  (if (= (math.type value) "integer")
    (do
      value)
    (do
      (if (= (type value) "string")
        (do
          (java_int value))
        (do
          (if (not= value value)
            (do
              0)
            (do
              (if (>= value (lua nil "9.2233720368547758e18"))
                (do
                  math.maxinteger)
                (do
                  (if (<= value (- (lua nil "9.2233720368547758e18")))
                    (do
                      math.mininteger)
                    (do
                      (if (< value 0)
                        (do
                          (bor (- (// (- value) 1)) 0))
                        (do
                          (bor (// value 1) 0))))))))))))))
(set PlatformFormInputMappingFactory.__index PlatformFormInputMappingFactory)
(set PlatformFormInputMappingFactory.className "PlatformFormInputMappingFactory")
(set PlatformFormInputMappingFactory.javaClassName "org.allbinary.game.input.PlatformFormInputMappingFactory")
(fn PlatformFormInputMappingFactory._init_fields [self]
  (set self.logUtil (LogUtil.getInstance))
  (set self.inputToGameKeyMapping_pPlatformFormInputMappingFactory (InputToGameKeyMapping.getNullInstance)))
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
      (if (rawequal self.inputToGameKeyMapping_pPlatformFormInputMappingFactory (InputToGameKeyMapping.getNullInstance))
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
          (set self.inputToGameKeyMapping_pPlatformFormInputMappingFactory inputToGameKeyMapping))))))
  (if (not try_ok)
    (do
      (set try_error ((. (require "allbinary_java") "throwable") try_error))
      (if ((. (require "allbinary_java") "catches") try_error "Exception")
        (do
          (set try_ok true)
          (var e try_error)
          (var commonStrings (CommonStrings.getInstance))
          (self.logUtil:put commonStrings.EXCEPTION self commonStrings.GET_INSTANCE e)))))
  (if (not try_ok)
    (do
      (error try_error 0)))
  self.inputToGameKeyMapping_pPlatformFormInputMappingFactory)
(set PlatformFormInputMappingFactory.instance_f (. (NullUtil.getInstance) "NULL_OBJECT"))
PlatformFormInputMappingFactory

