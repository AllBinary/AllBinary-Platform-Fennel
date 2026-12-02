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
;; package org.allbinary.logic.visual.transform.template.customizer.includes.style.css.template.retail
(var jf_ret_1 false)
(var jf_val_1 nil)
(var jf_pack_1 nil)
(var EditCssStyleValidation {})
(tset package.loaded "org.allbinary.logic.visual.transform.template.customizer.includes.style.css.template.retail.EditCssStyleValidation" EditCssStyleValidation)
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
(var HashMap (java_lazy "java.util.HashMap"))
(var DomNodeInterface (java_lazy "org.allbinary.data.tree.dom.DomNodeInterface"))
(var ValidationInterface (java_lazy "org.allbinary.logic.control.validate.ValidationInterface"))
(var StyleData (java_lazy "org.allbinary.logic.visual.dhtml.style.StyleData"))
(var StylesData (java_lazy "org.allbinary.logic.visual.dhtml.style.StylesData"))
(var ColorsView (java_lazy "org.allbinary.logic.visual.dhtml.style.color.ColorsView"))
(var Document (java_lazy "org.w3c.dom.Document"))
(var Node (java_lazy "org.w3c.dom.Node"))
(var CssStyleValidation (require "org.allbinary.logic.visual.transform.template.customizer.includes.style.css.template.retail.CssStyleValidation"))
(fn java_is_interface [interface name depth]
  (var jf_ret_6 false)
  (var jf_val_6 nil)
  (var interface interface)
  (set interface (java_real interface))
  (if (or (not= (type interface) "table") (> depth 32))
    (do
      false)
    (do
      (if (= (rawget interface "className") name)
        (do
          true)
        (do
          (var interfaces (rawget interface "java_interfaces"))
          (if (not= interfaces nil)
            (do
              (each [_ each_jf (pairs (interfaces)) &until jf_ret_6]
                (if (java_is_interface each_jf name (+ depth 1))
                  (do
                    (set jf_ret_6 true) (set jf_val_6 true))))))
          (if jf_ret_6 jf_val_6
            (do
            (var parent (getmetatable interface))
            (and (and (not= parent nil) (not= parent.__index interface)) (java_is_interface parent.__index name (+ depth 1))))))))))
(fn java_class_matches [class name]
  (var jf_ret_8 false)
  (var jf_val_8 nil)
  (var class class)
  (while (and (not jf_ret_8) (= (type class) "table"))
    (set class (java_real class))
    (if (= (rawget class "className") name)
      (do
        (set jf_ret_8 true) (set jf_val_8 true)))
    (when (not jf_ret_8)
      (var implements (rawget class "java_implements"))
      (if (and (not= implements nil) (string.find implements (.. " " (.. name " ")) 1 true))
        (do
          (set jf_ret_8 true) (set jf_val_8 true)))
      (when (not jf_ret_8)
        (var interfaces (rawget class "java_interfaces"))
        (if (not= interfaces nil)
          (do
            (each [_ each_jf (pairs (interfaces)) &until jf_ret_8]
              (if (java_is_interface each_jf name 0)
                (do
                  (set jf_ret_8 true) (set jf_val_8 true))))))
        (when (not jf_ret_8)
          (var parent (getmetatable class))
          (if (not= parent nil)
            (do
              (set class parent.__index))
            (do
              (var index (rawget class "__index"))
              (if (not= index class)
                (do
                  (set class index))
                (do
                  (set class nil)))))))))
  (if jf_ret_8 jf_val_8
    (do
    false)))
(var java_type_matches (setmetatable {} {"__mode" "k"}))
(fn java_is [object name]
  (if (not= (type object) "table")
    (do
      false)
    (do
      (var class (getmetatable object))
      (if (not= (type class) "table")
        (do
          false)
        (do
          (var matches (. java_type_matches class))
          (if (and matches (. matches name))
            (do
              true)
            (do
              (if (not (java_class_matches class name))
                (do
                  false)
                (do
                  (if (not matches)
                    (do
                      (set matches {})
                      (tset java_type_matches class matches)))
                  (tset matches name true)
                  true)))))))))
(fn java_super_init [base self ...]
  (var init (rawget base "_jinit"))
  (if (not= init nil)
    (do
      (init self ...))
    (do
      (if (not= base.new nil)
        (do
          (var object (base.new ...))
          (if (= (type object) "table")
            (do
              (each [key value (pairs object)]
                (if (= (rawget self key) nil)
                  (do
                    (tset self key value)))))))))))
(fn java_overload [class name count test]
  (var parent (getmetatable class))
  (var base (and parent parent.__index))
  (if (or (not= (type base) "table") (= base class))
    (do
      (values))
    (do
      (var override (rawget class name))
      (var mangled (.. name (.. "_j" count)))
      (var typed (fn [self ...]
      (if (or (= test nil) (test ...))
        (do
          (override self ...))
        (do
          (var inherited (. base mangled))
          (if (= inherited nil)
            (do
              (var plain (. base name))
              (if (and (not= plain nil) (not= plain (. base (.. name "__jdispatcher"))))
                (do
                  (set inherited plain)))))
          (if (or (= inherited nil) (= inherited override))
            (do
              (override self ...))
            (do
              (inherited self ...)))))))
      (tset class mangled typed)
      (var dispatcher (fn [self ...]
      (if (= (select "#" ...) count)
        (do
          (typed self ...))
        (do
          (var inherited (. base name))
          (if (= inherited nil)
            (do
              (override self ...))
            (do
              (inherited self ...)))))))
      (tset class name dispatcher)
      (tset class (.. name "__jdispatcher") dispatcher))))
(fn java_super [class name count]
  (var jf_ret_17 false)
  (var jf_val_17 nil)
  (var mangled (.. name (.. "_j" count)))
  (var current class)
  (while (and (not jf_ret_17) (= (type current) "table"))
    (var method (rawget current mangled))
    (if (not= method nil)
      (do
        (set jf_ret_17 true) (set jf_val_17 method)))
    (when (not jf_ret_17)
      (set method (rawget current name))
      (if (and (not= method nil) (not= method (rawget current (.. name "__jdispatcher"))))
        (do
          (set jf_ret_17 true) (set jf_val_17 method)))
      (when (not jf_ret_17)
        (var parent (getmetatable current))
        (var index (and parent parent.__index))
        (if (= index current)
          (do
            (set index nil)))
        (set current index))))
  (if jf_ret_17 jf_val_17
    (do
    (. class name))))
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
(set EditCssStyleValidation.__index EditCssStyleValidation)
(set EditCssStyleValidation.className "EditCssStyleValidation")
(set EditCssStyleValidation.javaClassName "org.allbinary.logic.visual.transform.template.customizer.includes.style.css.template.retail.EditCssStyleValidation")
(setmetatable EditCssStyleValidation {"__index" CssStyleValidation})
(set EditCssStyleValidation.java_implements " ValidationInterface DomNodeInterface ")
(do
  (set EditCssStyleValidation.java_interfaces (fn []
      [ValidationInterface DomNodeInterface])))
(fn EditCssStyleValidation._jinit [self ...]
  (var count (select "#" ...))
  (if (= count 0)
    (do
      (EditCssStyleValidation._new0 self ...)) (= count 1)
    (do
      (EditCssStyleValidation._new1 self ...))
    (do
      (error (.. "No constructor of EditCssStyleValidation takes " (.. count " arguments")))
      (values))))
(fn EditCssStyleValidation.new [...]
  (var self (setmetatable {} EditCssStyleValidation))
  (EditCssStyleValidation._jinit self ...)
  self)
(fn EditCssStyleValidation._new1 [self ...]
  (var java_a1 ...)
  (if (and true (or (= java_a1 nil) (java_is java_a1 "Document")))
    (do
      (EditCssStyleValidation._new1_1 self ...))
    (do
      (EditCssStyleValidation._new1_2 self ...))))
(fn EditCssStyleValidation._new0 [self]
  (java_super_init CssStyleValidation self)
  self)
(fn EditCssStyleValidation._new1_1 [self document]
  (java_super_init CssStyleValidation self document)
  self)
(fn EditCssStyleValidation._new1_2 [self hashMap]
  (java_super_init CssStyleValidation self hashMap)
  self)
(fn EditCssStyleValidation.isValid [self]
  ((java_super CssStyleValidation "isValid" 0) self))
(java_overload EditCssStyleValidation "isValid" 0)
(fn EditCssStyleValidation.validationInfo [self]
  ((java_super CssStyleValidation "validationInfo" 0) self))
(java_overload EditCssStyleValidation "validationInfo" 0)
(fn EditCssStyleValidation.toValidationInfoDoc [self]
  nil)
(java_overload EditCssStyleValidation "toValidationInfoDoc" 0)
(fn EditCssStyleValidation.toValidationInfoNode [self document]
  nil)
(do
  (java_overload EditCssStyleValidation "toValidationInfoNode" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "Document"))))))
(fn EditCssStyleValidation.toXmlNode [self document]
  (var node (document:createElement (. (StylesData.getInstance) "NAME")))
  (var styleNode (document:createElement (. (StyleData.getInstance) "NAME")))
  (node:appendChild styleNode)
  (styleNode:appendChild (: (ColorsView.new) "toXmlNode" document))
  (var size (self.cssStyleElementVector:size))
  (for [i 0 (- size 1)]
    (var styleDomNodeInterface (self.cssStyleElementVector:get i))
    (styleNode:appendChild (styleDomNodeInterface:toXmlNode document)))
  node)
(do
  (java_overload EditCssStyleValidation "toXmlNode" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "Document"))))))
EditCssStyleValidation

