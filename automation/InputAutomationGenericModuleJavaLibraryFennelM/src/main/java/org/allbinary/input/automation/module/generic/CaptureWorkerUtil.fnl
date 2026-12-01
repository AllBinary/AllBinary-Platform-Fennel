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
(var CaptureWorkerUtil {})
(tset package.loaded "org.allbinary.input.automation.module.generic.CaptureWorkerUtil" CaptureWorkerUtil)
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
(var BasicArrayList (java_lazy "org.allbinary.util.BasicArrayList"))
(var BasicArrayListD (java_lazy "org.allbinary.util.BasicArrayListD"))
(var ProfileActionScriptConditionInterface (java_lazy "org.allbinary.input.automation.actions.script.condition.ProfileActionScriptConditionInterface"))
(var LogUtil (java_lazy "org.allbinary.logic.communication.log.LogUtil"))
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
(set CaptureWorkerUtil.__index CaptureWorkerUtil)
(set CaptureWorkerUtil.className "CaptureWorkerUtil")
(set CaptureWorkerUtil.javaClassName "org.allbinary.input.automation.module.generic.CaptureWorkerUtil")
(fn CaptureWorkerUtil._init_fields [self]
  (set self.logUtil (LogUtil.getInstance)))
(fn CaptureWorkerUtil._jinit [self]
  (CaptureWorkerUtil._init_fields self)
  self)
(fn CaptureWorkerUtil.new [...]
  (var self (setmetatable {} CaptureWorkerUtil))
  (CaptureWorkerUtil._jinit self ...)
  self)
(fn CaptureWorkerUtil.processProfileActionConditions [vector frame]
  (var logUtil (LogUtil.getInstance))
  (var commonStrings (CommonStrings.getInstance))
  (logUtil:putF commonStrings.START "CaptureWorkerUtil" "processProfileActionConditions")
  (var size (vector:size))
  (for [index 0 (- size 1)]
    (var profileActionConditionInterface (vector:get index))
    (if (profileActionConditionInterface:shouldProcess frame)
      (do
        (profileActionConditionInterface:process frame)))))
CaptureWorkerUtil

