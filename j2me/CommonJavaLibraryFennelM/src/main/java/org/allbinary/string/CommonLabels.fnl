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
;; package org.allbinary.string
(var CommonLabels {})
(tset package.loaded "org.allbinary.string.CommonLabels" CommonLabels)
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
(var JsType (java_lazy "jsinterop.annotations.JsType"))
(var JsMethod (java_lazy "jsinterop.annotations.JsMethod"))
(var JsProperty (java_lazy "jsinterop.annotations.JsProperty"))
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
(set CommonLabels.__index CommonLabels)
(set CommonLabels.className "CommonLabels")
(set CommonLabels.javaClassName "org.allbinary.string.CommonLabels")
(fn CommonLabels._init_fields [self]
  (set self.WIDTH_LABEL " Width: ")
  (set self.HEIGHT_LABEL " Height: ")
  (set self.END_LABEL "End: ")
  (set self.TOTAL_LABEL "Total: ")
  (set self.INDEX_LABEL "index: ")
  (set self.START_LABEL "Start: ")
  (set self.COMMAND_LABEL "Command: ")
  (set self.NAME_LABEL "Name: ")
  (set self.START self.START_LABEL)
  (set self.ELAPSED " Elapsed: ")
  (set self.CURRENT " Current: ")
  (set self.NEXT "Next")
  (set self.ITEM_LABEL "Item: ")
  (set self.RESULT_ "Result: ")
  (set self.COLON_SEP ": "))
(fn CommonLabels._jinit [self]
  (CommonLabels._init_fields self)
  self)
(fn CommonLabels.new []
  (CommonLabels._jinit (setmetatable {} CommonLabels)))
(fn CommonLabels.getInstance []
  CommonLabels.instance_f)
(set CommonLabels.instance_f (CommonLabels.new))
CommonLabels

