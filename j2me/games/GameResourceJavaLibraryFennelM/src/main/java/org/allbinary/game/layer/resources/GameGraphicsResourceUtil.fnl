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
;; package org.allbinary.game.layer.resources
(var GameGraphicsResourceUtil {})
(tset package.loaded "org.allbinary.game.layer.resources.GameGraphicsResourceUtil" GameGraphicsResourceUtil)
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
(var Features (java_lazy "org.allbinary.game.configuration.feature.Features"))
(var GraphicsFeature (java_lazy "org.allbinary.game.configuration.feature.GraphicsFeature"))
(var GraphicsFeatureFactory (java_lazy "org.allbinary.game.configuration.feature.GraphicsFeatureFactory"))
(var CanvasStrings (java_lazy "org.allbinary.graphics.displayable.CanvasStrings"))
(var OpenGLFeatureUtil (java_lazy "org.allbinary.graphics.opengles.OpenGLFeatureUtil"))
(var NullUtil (java_lazy "org.allbinary.logic.NullUtil"))
(var LogUtil (java_lazy "org.allbinary.logic.communication.log.LogUtil"))
(var StringMaker (java_lazy "org.allbinary.logic.string.StringMaker"))
(var StringUtil (java_lazy "org.allbinary.logic.string.StringUtil"))
(var CommonStrings (java_lazy "org.allbinary.string.CommonStrings"))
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
(set GameGraphicsResourceUtil.__index GameGraphicsResourceUtil)
(set GameGraphicsResourceUtil.className "GameGraphicsResourceUtil")
(set GameGraphicsResourceUtil.javaClassName "org.allbinary.game.layer.resources.GameGraphicsResourceUtil")
(fn GameGraphicsResourceUtil._init_fields [self]
  (set self.logUtil (LogUtil.getInstance))
  (set self.SPRITE "_sprite")
  (set self.QUARTER "_quarter")
  (set self.name_f_pGameGraphicsResourceUtil (. (StringUtil.getInstance) "EMPTY_STRING")))
(fn GameGraphicsResourceUtil.getInstance []
  (if (rawequal GameGraphicsResourceUtil.instance_f (. (NullUtil.getInstance) "NULL_OBJECT"))
    (do
      (set GameGraphicsResourceUtil.instance_f (GameGraphicsResourceUtil.new))))
  GameGraphicsResourceUtil.instance_f)
(fn GameGraphicsResourceUtil._jinit [self]
  (GameGraphicsResourceUtil._init_fields self)
  (var (try_ok try_error try_value) (pcall (fn []
      (set self.name_f_pGameGraphicsResourceUtil (self:getString)))))
  (if (not try_ok)
    (do
      (set try_error ((. (require "allbinary_java") "throwable") try_error))
      (if ((. (require "allbinary_java") "catches") try_error "Exception")
        (do
          (set try_ok true)
          (var e try_error)
          (var commonStrings (CommonStrings.getInstance))
          (self.logUtil:put commonStrings.EXCEPTION self commonStrings.CONSTRUCTOR e)))))
  (if (not try_ok)
    (do
      (error try_error 0)))
  self)
(fn GameGraphicsResourceUtil.new [...]
  (var self (setmetatable {} GameGraphicsResourceUtil))
  (GameGraphicsResourceUtil._jinit self ...)
  self)
(fn GameGraphicsResourceUtil.getString [self]
  (var graphicsFeatureFactory (GraphicsFeatureFactory.getInstance))
  (var graphicsFeature graphicsFeatureFactory.NONE)
  (var features (Features.getInstance))
  (if (features:isFeature graphicsFeatureFactory.IMAGE_TO_ARRAY_GRAPHICS)
    (do
      (set graphicsFeature graphicsFeatureFactory.IMAGE_TO_ARRAY_GRAPHICS)) (features:isFeature graphicsFeatureFactory.SPRITE_FULL_GRAPHICS)
    (do
      (set graphicsFeature graphicsFeatureFactory.SPRITE_FULL_GRAPHICS)) (features:isFeature graphicsFeatureFactory.SPRITE_QUARTER_ROTATION_GRAPHICS)
    (do
      (set graphicsFeature graphicsFeatureFactory.SPRITE_QUARTER_ROTATION_GRAPHICS)) (features:isFeature graphicsFeatureFactory.IMAGE_ROTATION_ON_THE_FLY)
    (do
      (set graphicsFeature graphicsFeatureFactory.IMAGE_ROTATION_ON_THE_FLY)))
  (self:getStringForFeature graphicsFeature))
(fn GameGraphicsResourceUtil.getStringForFeature [self graphicsFeature]
  (var stringBuffer (StringMaker.new))
  (var graphicsFeatureFactory (GraphicsFeatureFactory.getInstance))
  (stringBuffer:delete 0 (: stringBuffer "length"))
  (var features (Features.getInstance))
  (if (features:isFeature graphicsFeatureFactory.VECTOR_GRAPHICS)
    nil (features:isFeature graphicsFeatureFactory.IMAGE_GRAPHICS)
    (do
      (if (or (rawequal graphicsFeature graphicsFeatureFactory.IMAGE_TO_ARRAY_GRAPHICS) (rawequal graphicsFeature graphicsFeatureFactory.IMAGE_ROTATION_ON_THE_FLY))
        nil (rawequal graphicsFeature graphicsFeatureFactory.SPRITE_FULL_GRAPHICS)
        (do
          (stringBuffer:append self.SPRITE)) (rawequal graphicsFeature graphicsFeatureFactory.SPRITE_QUARTER_ROTATION_GRAPHICS)
        (do
          (stringBuffer:append self.QUARTER)
          (stringBuffer:append self.SPRITE))
        (do
          (error ((. (require "java.lang.Exception") "new") "None/Unknown Sub Image Resource Type Specified") 0)))) (: (OpenGLFeatureUtil.getInstance) "isAnyThreed")
    (do
      (stringBuffer:append (. (CanvasStrings.getInstance) "OBJ_MODEL")))
    (do
      (error ((. (require "java.lang.Exception") "new") "None/Unknown Main Image Resource Type Specified") 0)))
  ((. (require "allbinary_java") "to_string") stringBuffer))
(fn GameGraphicsResourceUtil.getName [self]
  self.name_f_pGameGraphicsResourceUtil)
(set GameGraphicsResourceUtil.instance_f (. (NullUtil.getInstance) "NULL_OBJECT"))
GameGraphicsResourceUtil

