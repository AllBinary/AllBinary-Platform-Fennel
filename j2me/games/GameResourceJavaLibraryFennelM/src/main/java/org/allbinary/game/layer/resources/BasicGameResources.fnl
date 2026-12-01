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
(var BasicGameResources {})
(tset package.loaded "org.allbinary.game.layer.resources.BasicGameResources" BasicGameResources)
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
(var GameConfigurationCentral (java_lazy "org.allbinary.game.configuration.GameConfigurationCentral"))
(var LogUtil (java_lazy "org.allbinary.logic.communication.log.LogUtil"))
(var StringMaker (java_lazy "org.allbinary.logic.string.StringMaker"))
(var StringUtil (java_lazy "org.allbinary.logic.string.StringUtil"))
(var CommonStrings (java_lazy "org.allbinary.string.CommonStrings"))
(var GameGraphicsResourceUtil (java_lazy "org.allbinary.game.layer.resources.GameGraphicsResourceUtil"))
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
(set BasicGameResources.__index BasicGameResources)
(set BasicGameResources.className "BasicGameResources")
(set BasicGameResources.javaClassName "org.allbinary.game.layer.resources.BasicGameResources")
(fn BasicGameResources._init_fields [self]
  (set self.logUtil (LogUtil.getInstance))
  (set self.RESOURCE (. (StringUtil.getInstance) "EMPTY_STRING"))
  (set self.RESOURCE_DESTROY (. (StringUtil.getInstance) "EMPTY_STRING")))
(fn BasicGameResources._jinit [self]
  (BasicGameResources._init_fields self)
  self)
(fn BasicGameResources.new [...]
  (var self (setmetatable {} BasicGameResources))
  (BasicGameResources._jinit self ...)
  self)
(fn BasicGameResources.init [self ROOT SIZE]
  (var (try_ok try_error try_value) (pcall (fn []
      (var scale ((. (require "allbinary_java") "number_value") (: (. (GameConfigurationCentral.getInstance) "SCALE") "getValue") "intValue"))
      (if (and (> scale 1) (< (- scale 1) (or SIZE.n (length SIZE))))
        (do
          (self:append ROOT (. SIZE (+ (- scale 1) 1))))
        (do
          (error ((. (require "java.lang.Exception") "new") (tostring (: (: (StringMaker.new) "append" "Invalid Value: ") "appendint" scale))) 0))))))
  (if (not try_ok)
    (do
      (var e try_error)
      (if (not= (type e) "table")
        (do
          (set e ((. (require "java.lang.RuntimeException") "new") (tostring e)))))
      (var commonStrings (CommonStrings.getInstance))
      (self.logUtil:put commonStrings.EXCEPTION self commonStrings.INIT e))))
(fn BasicGameResources.append [self ROOT sizeString]
  (var DESTROY "_destroy")
  (var string_ (self:getString))
  (BasicGameResources.stringBuffer:delete 0 (: BasicGameResources.stringBuffer "length"))
  (BasicGameResources.stringBuffer:append ROOT)
  (BasicGameResources.stringBuffer:append string_)
  (BasicGameResources.stringBuffer:append sizeString)
  (set self.RESOURCE (tostring BasicGameResources.stringBuffer))
  (BasicGameResources.stringBuffer:delete 0 (: BasicGameResources.stringBuffer "length"))
  (BasicGameResources.stringBuffer:append ROOT)
  (BasicGameResources.stringBuffer:append DESTROY)
  (BasicGameResources.stringBuffer:append string_)
  (BasicGameResources.stringBuffer:append sizeString)
  (set self.RESOURCE_DESTROY (tostring BasicGameResources.stringBuffer)))
(fn BasicGameResources.getString [self]
  (: (GameGraphicsResourceUtil.getInstance) "getName"))
(set BasicGameResources.stringBuffer (StringMaker.new))
BasicGameResources

