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
;; package org.allbinary.input.automation.module.generic.configuration.profile.actions.script
(var jf_ret_1 false)
(var jf_val_1 nil)
(var jf_pack_1 nil)
(var ActionScriptItemJPanel {})
(tset package.loaded "org.allbinary.input.automation.module.generic.configuration.profile.actions.script.ActionScriptItemJPanel" ActionScriptItemJPanel)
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
(var Dimension (java_lazy "java.awt.Dimension"))
(var GridLayout (java_lazy "java.awt.GridLayout"))
(var GroupLayout (java_lazy "javax.swing.GroupLayout"))
(var JPanel (java_lazy "javax.swing.JPanel"))
(var LayoutStyle (java_lazy "javax.swing.LayoutStyle"))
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
  (var base base)
  (var proxy (getmetatable base))
  (if (and (= (type proxy) "table") (rawget proxy "__jmodule"))
    (do
      (set base (require proxy.__jmodule))))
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
(fn java_overload [class name count test signature]
  (var parent (getmetatable class))
  (var base (and parent parent.__index))
  (if (or (not= (type base) "table") (= base class))
    (do
      (values))
    (do
      (var override (rawget class name))
      (var mangled (.. name (.. "_j" count)))
      (var signatureKey (.. mangled "__jsignature"))
      (var resolved nil)
      (fn resolve []
        (var jf_ret_15 false)
        (var jf_val_15 nil)
        (var inherited (. base mangled))
        (if (= inherited nil)
          (do
            (var plain (. base name))
            (if (and (not= plain nil) (not= plain (. base (.. name "__jdispatcher"))))
              (do
                (set inherited plain)))))
        (if (or (= inherited nil) (= inherited override))
          (do
            false)
          (do
            (if (not= signature nil)
              (do
                (var current base)
                (var jf_brk_16 false)
                (while (and (not (or jf_brk_16 jf_ret_15)) (= (type current) "table"))
                  (if (not= (rawget current mangled) nil)
                    (do
                      (if (= (rawget current signatureKey) signature)
                        (do
                          (set jf_ret_15 true) (set jf_val_15 false)))
                      (when (not jf_ret_15)
                        (set jf_brk_16 true))))
                  (when (not (or jf_brk_16 jf_ret_15))
                    (var up (getmetatable current))
                    (set up (and up up.__index))
                    (if (= up current)
                      (do
                        (set up nil)))
                    (set current up)))))
            (if jf_ret_15 jf_val_15
              (do
              inherited)))))
      (var typed (fn [self ...]
      (if (= resolved nil)
        (do
          (set resolved (resolve))))
      (if (or (or (= resolved false) (= test nil)) (test ...))
        (do
          (override self ...))
        (do
          (resolved self ...)))))
      (tset class mangled typed)
      (if (not= signature nil)
        (do
          (tset class signatureKey signature)))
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
(set ActionScriptItemJPanel.__index ActionScriptItemJPanel)
(set ActionScriptItemJPanel.className "ActionScriptItemJPanel")
(set ActionScriptItemJPanel.javaClassName "org.allbinary.input.automation.module.generic.configuration.profile.actions.script.ActionScriptItemJPanel")
(setmetatable ActionScriptItemJPanel {"__index" JPanel})
(fn ActionScriptItemJPanel._init_fields [self]
  (if (= self.childActionScriptConditionJPanel_pActionScriptItemJPanel nil)
    (do
      (set self.childActionScriptConditionJPanel_pActionScriptItemJPanel nil)))
  (if (= self.newActionScriptConditionJPanel_pActionScriptItemJPanel nil)
    (do
      (set self.newActionScriptConditionJPanel_pActionScriptItemJPanel nil)))
  (if (= self.newActionScriptInputJPanel_pActionScriptItemJPanel nil)
    (do
      (set self.newActionScriptInputJPanel_pActionScriptItemJPanel nil)))
  (if (= self.removeJPanel_pActionScriptItemJPanel nil)
    (do
      (set self.removeJPanel_pActionScriptItemJPanel nil)))
  (if (= self.scriptItemJPanel_pActionScriptItemJPanel nil)
    (do
      (set self.scriptItemJPanel_pActionScriptItemJPanel nil))))
(fn ActionScriptItemJPanel._jinit [self]
  (java_super_init JPanel self)
  (ActionScriptItemJPanel._init_fields self)
  (self:initComponents)
  self)
(fn ActionScriptItemJPanel.new [...]
  (var self (setmetatable {} ActionScriptItemJPanel))
  (ActionScriptItemJPanel._jinit self ...)
  self)
(fn ActionScriptItemJPanel.getNewActionScriptInputJPanel [self]
  self.newActionScriptInputJPanel_pActionScriptItemJPanel)
(java_overload ActionScriptItemJPanel "getNewActionScriptInputJPanel" 0 nil "")
(fn ActionScriptItemJPanel.setNewActionScriptInputJPanel [self newActionScriptInputJPanel]
  (set self.newActionScriptInputJPanel_pActionScriptItemJPanel newActionScriptInputJPanel))
(do
  (java_overload ActionScriptItemJPanel "setNewActionScriptInputJPanel" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "JPanel")))) "ClassOrInterfaceType:JPanel"))
(fn ActionScriptItemJPanel.getRemoveJPanel [self]
  self.removeJPanel_pActionScriptItemJPanel)
(java_overload ActionScriptItemJPanel "getRemoveJPanel" 0 nil "")
(fn ActionScriptItemJPanel.setRemoveJPanel [self removeJPanel]
  (set self.removeJPanel_pActionScriptItemJPanel removeJPanel))
(do
  (java_overload ActionScriptItemJPanel "setRemoveJPanel" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "JPanel")))) "ClassOrInterfaceType:JPanel"))
(fn ActionScriptItemJPanel.getScriptItemJPanel [self]
  self.scriptItemJPanel_pActionScriptItemJPanel)
(java_overload ActionScriptItemJPanel "getScriptItemJPanel" 0 nil "")
(fn ActionScriptItemJPanel.setScriptItemJPanel [self scriptItemJPanel]
  (set self.scriptItemJPanel_pActionScriptItemJPanel scriptItemJPanel))
(do
  (java_overload ActionScriptItemJPanel "setScriptItemJPanel" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "JPanel")))) "ClassOrInterfaceType:JPanel"))
(fn ActionScriptItemJPanel.getNewActionScriptConditionJPanel [self]
  self.newActionScriptConditionJPanel_pActionScriptItemJPanel)
(java_overload ActionScriptItemJPanel "getNewActionScriptConditionJPanel" 0 nil "")
(fn ActionScriptItemJPanel.setNewActionScriptConditionJPanel [self newActionScriptConditionJPanel]
  (set self.newActionScriptConditionJPanel_pActionScriptItemJPanel newActionScriptConditionJPanel))
(do
  (java_overload ActionScriptItemJPanel "setNewActionScriptConditionJPanel" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "JPanel")))) "ClassOrInterfaceType:JPanel"))
(fn ActionScriptItemJPanel.getChildActionScriptConditionJPanel [self]
  self.childActionScriptConditionJPanel_pActionScriptItemJPanel)
(java_overload ActionScriptItemJPanel "getChildActionScriptConditionJPanel" 0 nil "")
(fn ActionScriptItemJPanel.setChildActionScriptConditionJPanel [self childActionScriptConditionJPanel]
  (set self.childActionScriptConditionJPanel_pActionScriptItemJPanel childActionScriptConditionJPanel))
(do
  (java_overload ActionScriptItemJPanel "setChildActionScriptConditionJPanel" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "JPanel")))) "ClassOrInterfaceType:JPanel"))
(fn ActionScriptItemJPanel.initComponents [self]
  (set self.newActionScriptInputJPanel_pActionScriptItemJPanel (JPanel.new))
  (set self.childActionScriptConditionJPanel_pActionScriptItemJPanel (JPanel.new))
  (set self.newActionScriptConditionJPanel_pActionScriptItemJPanel (JPanel.new))
  (set self.scriptItemJPanel_pActionScriptItemJPanel (JPanel.new))
  (set self.removeJPanel_pActionScriptItemJPanel (JPanel.new))
  (self.newActionScriptInputJPanel_pActionScriptItemJPanel:setLayout (GridLayout.new 1 0))
  (var childActionScriptConditionJPanelLayout (GroupLayout.new self.childActionScriptConditionJPanel_pActionScriptItemJPanel))
  (self.childActionScriptConditionJPanel_pActionScriptItemJPanel:setLayout childActionScriptConditionJPanelLayout)
  (childActionScriptConditionJPanelLayout:setHorizontalGroup (: (childActionScriptConditionJPanelLayout:createParallelGroup GroupLayout.Alignment.LEADING) "addGap" 0 229 (. (require "java.lang.Short") "MAX_VALUE")))
  (childActionScriptConditionJPanelLayout:setVerticalGroup (: (childActionScriptConditionJPanelLayout:createParallelGroup GroupLayout.Alignment.LEADING) "addGap" 0 8 (. (require "java.lang.Short") "MAX_VALUE")))
  (self.newActionScriptConditionJPanel_pActionScriptItemJPanel:setLayout (GridLayout.new 1 0))
  (self.scriptItemJPanel_pActionScriptItemJPanel:setLayout (GridLayout.new 1 1))
  (self.removeJPanel_pActionScriptItemJPanel:setLayout (GridLayout.new 1 1))
  (self.removeJPanel_pActionScriptItemJPanel:setMinimumSize (Dimension.new 30 20))
  (var layout (GroupLayout.new self))
  (self:setLayout layout)
  (layout:setHorizontalGroup (: (: (: (: (layout:createParallelGroup GroupLayout.Alignment.LEADING) "addGroup" (: (: (: (layout:createSequentialGroup) "addComponent" self.scriptItemJPanel_pActionScriptItemJPanel GroupLayout.PREFERRED_SIZE 167 GroupLayout.PREFERRED_SIZE) "addPreferredGap" LayoutStyle.ComponentPlacement.RELATED) "addComponent" self.removeJPanel_pActionScriptItemJPanel GroupLayout.DEFAULT_SIZE 56 (. (require "java.lang.Short") "MAX_VALUE"))) "addComponent" self.newActionScriptInputJPanel_pActionScriptItemJPanel GroupLayout.DEFAULT_SIZE 229 (. (require "java.lang.Short") "MAX_VALUE")) "addComponent" self.newActionScriptConditionJPanel_pActionScriptItemJPanel GroupLayout.DEFAULT_SIZE 229 (. (require "java.lang.Short") "MAX_VALUE")) "addComponent" self.childActionScriptConditionJPanel_pActionScriptItemJPanel GroupLayout.DEFAULT_SIZE GroupLayout.DEFAULT_SIZE (. (require "java.lang.Short") "MAX_VALUE")))
  (layout:setVerticalGroup (: (layout:createParallelGroup GroupLayout.Alignment.LEADING) "addGroup" (: (: (: (: (: (: (: (layout:createSequentialGroup) "addGroup" (: (: (layout:createParallelGroup GroupLayout.Alignment.LEADING) "addComponent" self.scriptItemJPanel_pActionScriptItemJPanel GroupLayout.DEFAULT_SIZE 31 (. (require "java.lang.Short") "MAX_VALUE")) "addComponent" self.removeJPanel_pActionScriptItemJPanel GroupLayout.Alignment.TRAILING GroupLayout.DEFAULT_SIZE 31 (. (require "java.lang.Short") "MAX_VALUE"))) "addPreferredGap" LayoutStyle.ComponentPlacement.RELATED) "addComponent" self.childActionScriptConditionJPanel_pActionScriptItemJPanel GroupLayout.PREFERRED_SIZE GroupLayout.DEFAULT_SIZE GroupLayout.PREFERRED_SIZE) "addPreferredGap" LayoutStyle.ComponentPlacement.RELATED) "addComponent" self.newActionScriptConditionJPanel_pActionScriptItemJPanel GroupLayout.PREFERRED_SIZE 28 GroupLayout.PREFERRED_SIZE) "addPreferredGap" LayoutStyle.ComponentPlacement.RELATED) "addComponent" self.newActionScriptInputJPanel_pActionScriptItemJPanel GroupLayout.PREFERRED_SIZE 30 GroupLayout.PREFERRED_SIZE)))
  (values))
(java_overload ActionScriptItemJPanel "initComponents" 0 nil "")
ActionScriptItemJPanel

