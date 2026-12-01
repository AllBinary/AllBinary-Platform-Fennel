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
;; package org.allbinary.media.audio
(var AllBinaryMediaManagerShutdown {})
(tset package.loaded "org.allbinary.media.audio.AllBinaryMediaManagerShutdown" AllBinaryMediaManagerShutdown)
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
(var LogUtil (java_lazy "org.allbinary.logic.communication.log.LogUtil"))
(var CommonStrings (java_lazy "org.allbinary.string.CommonStrings"))
(var AllBinaryMediaManager (java_lazy "org.allbinary.media.audio.AllBinaryMediaManager"))
(var SoundsFactoryInterface (java_lazy "org.allbinary.media.audio.SoundsFactoryInterface"))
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
(set AllBinaryMediaManagerShutdown.__index AllBinaryMediaManagerShutdown)
(set AllBinaryMediaManagerShutdown.className "AllBinaryMediaManagerShutdown")
(set AllBinaryMediaManagerShutdown.javaClassName "org.allbinary.media.audio.AllBinaryMediaManagerShutdown")
(fn AllBinaryMediaManagerShutdown._jinit [self]
  self)
(fn AllBinaryMediaManagerShutdown.new []
  (AllBinaryMediaManagerShutdown._jinit (setmetatable {} AllBinaryMediaManagerShutdown)))
(fn AllBinaryMediaManagerShutdown.shutdown [soundsFactoryInterface]
  (var logUtil (LogUtil.getInstance))
  (var commonStrings (CommonStrings.getInstance))
  (logUtil:putF commonStrings.START AllBinaryMediaManagerShutdown.instance_f "shutdown")
  (AllBinaryMediaManager.shutdown soundsFactoryInterface)
  (values))
(set AllBinaryMediaManagerShutdown.instance_f (AllBinaryMediaManagerShutdown.new))
AllBinaryMediaManagerShutdown

