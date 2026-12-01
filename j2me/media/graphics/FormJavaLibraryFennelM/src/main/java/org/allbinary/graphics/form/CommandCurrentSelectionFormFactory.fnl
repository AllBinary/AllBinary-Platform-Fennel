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
(var CommandCurrentSelectionFormFactory {})
(tset package.loaded "org.allbinary.graphics.form.CommandCurrentSelectionFormFactory" CommandCurrentSelectionFormFactory)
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
(var Features (java_lazy "org.allbinary.game.configuration.feature.Features"))
(var TouchFeatureFactory (java_lazy "org.allbinary.game.configuration.feature.TouchFeatureFactory"))
(var Rectangle (java_lazy "org.allbinary.graphics.Rectangle"))
(var BasicColor (java_lazy "org.allbinary.graphics.color.BasicColor"))
(var ABCustomItem (java_lazy "org.allbinary.graphics.form.item.ABCustomItem"))
(var CommandCurrentSelectionForm (java_lazy "org.allbinary.graphics.form.CommandCurrentSelectionForm"))
(var FormType (java_lazy "org.allbinary.graphics.form.FormType"))
(var ScrollSelectionForm (java_lazy "org.allbinary.graphics.form.ScrollSelectionForm"))
(var ScrollSelectionFormNoneFactory (java_lazy "org.allbinary.graphics.form.ScrollSelectionFormNoneFactory"))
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
(set CommandCurrentSelectionFormFactory.__index CommandCurrentSelectionFormFactory)
(set CommandCurrentSelectionFormFactory.className "CommandCurrentSelectionFormFactory")
(set CommandCurrentSelectionFormFactory.javaClassName "org.allbinary.graphics.form.CommandCurrentSelectionFormFactory")
(fn CommandCurrentSelectionFormFactory._jinit [self]
  self)
(fn CommandCurrentSelectionFormFactory.new []
  (CommandCurrentSelectionFormFactory._jinit (setmetatable {} CommandCurrentSelectionFormFactory)))
(fn CommandCurrentSelectionFormFactory.getInstance [title items rectangle formType border moveForSmallScreen backgroundBasicColor foregroundBasicColor]
  (if (: (Features.getInstance) "isFeature" (. (TouchFeatureFactory.getInstance) "TOUCH_ENABLED"))
    (do
      (var scrollSelectionForm (CommandCurrentSelectionForm.new title items border moveForSmallScreen backgroundBasicColor foregroundBasicColor))
      (scrollSelectionForm:init rectangle formType)
      scrollSelectionForm)
    (do
      (ScrollSelectionFormNoneFactory.getInstance))))
CommandCurrentSelectionFormFactory

