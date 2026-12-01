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
;; package org.allbinary.graphics.form
(var FormTypeFactory {})
(tset package.loaded "org.allbinary.graphics.form.FormTypeFactory" FormTypeFactory)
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
(var DisplayInfoSingleton (java_lazy "org.allbinary.graphics.displayable.DisplayInfoSingleton"))
(var StringUtil (java_lazy "org.allbinary.logic.string.StringUtil"))
(var FormType (java_lazy "org.allbinary.graphics.form.FormType"))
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
(set FormTypeFactory.__index FormTypeFactory)
(set FormTypeFactory.className "FormTypeFactory")
(set FormTypeFactory.javaClassName "org.allbinary.graphics.form.FormTypeFactory")
(fn FormTypeFactory._init_fields [self]
  (set self.UNK "Unknown FormType")
  (set self.NULL_FORM_TYPE (FormType.new (. (StringUtil.getInstance) "NULL_STRING")))
  (set self.TEMP_HORIZONTAL_FORM (FormType.new "TempHorizontal"))
  (set self.HORIZONTAL_FORM (FormType.new "Horizontal"))
  (set self.VERTICAL_CENTER_FORM (FormType.new "Vertical")))
(fn FormTypeFactory._jinit [self]
  (FormTypeFactory._init_fields self)
  self)
(fn FormTypeFactory.new []
  (FormTypeFactory._jinit (setmetatable {} FormTypeFactory)))
(fn FormTypeFactory.getInstance []
  FormTypeFactory.instance_f)
(fn FormTypeFactory.getFormType [self]
  (var displayInfo (DisplayInfoSingleton.getInstance))
  (var formType nil)
  (if (displayInfo:isPortrait)
    (do
      (set formType self.VERTICAL_CENTER_FORM))
    (do
      (set formType self.HORIZONTAL_FORM)))
  formType)
(set FormTypeFactory.instance_f (FormTypeFactory.new))
FormTypeFactory

