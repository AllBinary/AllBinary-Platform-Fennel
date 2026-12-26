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
;; package org.allbinary.input.automation.module.generic.configuration.profile.actions
(var jf_ret_1 false)
(var jf_val_1 nil)
(var jf_pack_1 nil)
(var GenericProfileActionJPanel {})
(tset package.loaded "org.allbinary.input.automation.module.generic.configuration.profile.actions.GenericProfileActionJPanel" GenericProfileActionJPanel)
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
(var JTreeInterfaceFactory (java_lazy "org.allbinary.input.automation.actions.script.JTreeInterfaceFactory"))
(var AlwaysActionScriptCondition (java_lazy "org.allbinary.input.automation.actions.script.condition.AlwaysActionScriptCondition"))
(var ColorAtActionScriptCondition (java_lazy "org.allbinary.input.automation.actions.script.condition.ColorAtActionScriptCondition"))
(var ProfileActionScriptConditionInterface (java_lazy "org.allbinary.input.automation.actions.script.condition.ProfileActionScriptConditionInterface"))
(var TimeIntervalActionScriptCondition (java_lazy "org.allbinary.input.automation.actions.script.condition.TimeIntervalActionScriptCondition"))
(var GenericProfileActionScriptJPanel (java_lazy "org.allbinary.input.automation.module.generic.configuration.profile.actions.script.GenericProfileActionScriptJPanel"))
(var LogUtil (java_lazy "org.allbinary.logic.communication.log.LogUtil"))
(var Dimension (java_lazy "java.awt.Dimension"))
(var ActionEvent (java_lazy "java.awt.event.ActionEvent"))
(var ActionListener (java_lazy "java.awt.event.ActionListener"))
(var GroupLayout (java_lazy "javax.swing.GroupLayout"))
(var JButton (java_lazy "javax.swing.JButton"))
(var JLabel (java_lazy "javax.swing.JLabel"))
(var JPanel (java_lazy "javax.swing.JPanel"))
(var JScrollPane (java_lazy "javax.swing.JScrollPane"))
(var LayoutStyle (java_lazy "javax.swing.LayoutStyle"))
(var GenericProfileAction (java_lazy "org.allbinary.input.automation.module.generic.configuration.profile.actions.GenericProfileAction"))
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
(set GenericProfileActionJPanel.__index GenericProfileActionJPanel)
(set GenericProfileActionJPanel.className "GenericProfileActionJPanel")
(set GenericProfileActionJPanel.javaClassName "org.allbinary.input.automation.module.generic.configuration.profile.actions.GenericProfileActionJPanel")
(setmetatable GenericProfileActionJPanel {"__index" JPanel})
(fn GenericProfileActionJPanel._init_fields [self]
  (set self.logUtil (LogUtil.getInstance))
  (if (= self.genericProfileAction_pGenericProfileActionJPanel nil)
    (do
      (set self.genericProfileAction_pGenericProfileActionJPanel nil)))
  (if (= self.genericProfileActionScriptJPanel_pGenericProfileActionJPanel nil)
    (do
      (set self.genericProfileActionScriptJPanel_pGenericProfileActionJPanel nil)))
  (if (= self.blankProfileActionScriptJPanel_pGenericProfileActionJPanel nil)
    (do
      (set self.blankProfileActionScriptJPanel_pGenericProfileActionJPanel nil)))
  (if (= self.genericProfileActionScriptJScrollPane_pGenericProfileActionJPanel nil)
    (do
      (set self.genericProfileActionScriptJScrollPane_pGenericProfileActionJPanel nil)))
  (if (= self.ifJLabel_pGenericProfileActionJPanel nil)
    (do
      (set self.ifJLabel_pGenericProfileActionJPanel nil)))
  (if (= self.newAlwaysJButton_pGenericProfileActionJPanel nil)
    (do
      (set self.newAlwaysJButton_pGenericProfileActionJPanel nil)))
  (if (= self.newColorAtJButton_pGenericProfileActionJPanel nil)
    (do
      (set self.newColorAtJButton_pGenericProfileActionJPanel nil)))
  (if (= self.newTimeIntervalJButton_pGenericProfileActionJPanel nil)
    (do
      (set self.newTimeIntervalJButton_pGenericProfileActionJPanel nil))))
(fn GenericProfileActionJPanel._jinit [self]
  (java_super_init JPanel self)
  (GenericProfileActionJPanel._init_fields self)
  (self:initComponents)
  self)
(fn GenericProfileActionJPanel.new [...]
  (var self (setmetatable {} GenericProfileActionJPanel))
  (GenericProfileActionJPanel._jinit self ...)
  self)
(fn GenericProfileActionJPanel.updateProfileActionUI [self]
  (self.blankProfileActionScriptJPanel_pGenericProfileActionJPanel:removeAll)
  (var genericProfileActionScriptJPanel (GenericProfileActionScriptJPanel.new))
  (: (JTreeInterfaceFactory.getInstance) "set" genericProfileActionScriptJPanel)
  (self:setGenericProfileActionScriptJPanel genericProfileActionScriptJPanel)
  (: (self:getGenericProfileActionScriptJPanel) "setGenericProfileActionScript" (: (self:getGenericProfileAction) "getGenericProfileActionScript"))
  (: (self:getGenericProfileActionScriptJPanel) "updateJTree")
  (var layout (self.blankProfileActionScriptJPanel_pGenericProfileActionJPanel:getLayout))
  (layout:setHorizontalGroup (: (: (layout:createParallelGroup GroupLayout.Alignment.LEADING) "addGap" 0 395 (. (require "java.lang.Short") "MAX_VALUE")) "addComponent" (self:getGenericProfileActionScriptJPanel) GroupLayout.PREFERRED_SIZE GroupLayout.DEFAULT_SIZE GroupLayout.PREFERRED_SIZE))
  (layout:setVerticalGroup (: (: (layout:createParallelGroup GroupLayout.Alignment.LEADING) "addGap" 0 256 (. (require "java.lang.Short") "MAX_VALUE")) "addComponent" (self:getGenericProfileActionScriptJPanel) GroupLayout.PREFERRED_SIZE GroupLayout.DEFAULT_SIZE GroupLayout.PREFERRED_SIZE))
  (self.logUtil:putF "Updated UI" self "updateUI")
  (values))
(java_overload GenericProfileActionJPanel "updateProfileActionUI" 0 nil "")
(fn GenericProfileActionJPanel.getGenericProfileAction [self]
  self.genericProfileAction_pGenericProfileActionJPanel)
(java_overload GenericProfileActionJPanel "getGenericProfileAction" 0 nil "")
(fn GenericProfileActionJPanel.setGenericProfileAction [self genericProfileAction]
  (set self.genericProfileAction_pGenericProfileActionJPanel genericProfileAction))
(do
  (java_overload GenericProfileActionJPanel "setGenericProfileAction" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "GenericProfileAction")))) "ClassOrInterfaceType:GenericProfileAction"))
(fn GenericProfileActionJPanel.getGenericProfileActionScriptJPanel [self]
  self.genericProfileActionScriptJPanel_pGenericProfileActionJPanel)
(java_overload GenericProfileActionJPanel "getGenericProfileActionScriptJPanel" 0 nil "")
(fn GenericProfileActionJPanel.setGenericProfileActionScriptJPanel [self genericProfileActionScriptJPanel]
  (set self.genericProfileActionScriptJPanel_pGenericProfileActionJPanel genericProfileActionScriptJPanel))
(do
  (java_overload GenericProfileActionJPanel "setGenericProfileActionScriptJPanel" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "GenericProfileActionScriptJPanel")))) "ClassOrInterfaceType:GenericProfileActionScriptJPanel"))
(fn GenericProfileActionJPanel.initComponents [self]
  (set self.genericProfileActionScriptJScrollPane_pGenericProfileActionJPanel (JScrollPane.new))
  (set self.blankProfileActionScriptJPanel_pGenericProfileActionJPanel (JPanel.new))
  (set self.ifJLabel_pGenericProfileActionJPanel (JLabel.new))
  (set self.newColorAtJButton_pGenericProfileActionJPanel (JButton.new))
  (set self.newTimeIntervalJButton_pGenericProfileActionJPanel (JButton.new))
  (set self.newAlwaysJButton_pGenericProfileActionJPanel (JButton.new))
  (self:setMinimumSize (Dimension.new 440 275))
  (self:setPreferredSize (Dimension.new 440 275))
  (self.genericProfileActionScriptJScrollPane_pGenericProfileActionJPanel:setPreferredSize (Dimension.new 474 270))
  (self.blankProfileActionScriptJPanel_pGenericProfileActionJPanel:setMinimumSize (Dimension.new 400 200))
  (var blankProfileActionScriptJPanelLayout (GroupLayout.new self.blankProfileActionScriptJPanel_pGenericProfileActionJPanel))
  (self.blankProfileActionScriptJPanel_pGenericProfileActionJPanel:setLayout blankProfileActionScriptJPanelLayout)
  (blankProfileActionScriptJPanelLayout:setHorizontalGroup (: (blankProfileActionScriptJPanelLayout:createParallelGroup GroupLayout.Alignment.LEADING) "addGap" 0 9996 (. (require "java.lang.Short") "MAX_VALUE")))
  (blankProfileActionScriptJPanelLayout:setVerticalGroup (: (blankProfileActionScriptJPanelLayout:createParallelGroup GroupLayout.Alignment.LEADING) "addGap" 0 9967 (. (require "java.lang.Short") "MAX_VALUE")))
  (self.genericProfileActionScriptJScrollPane_pGenericProfileActionJPanel:setViewportView self.blankProfileActionScriptJPanel_pGenericProfileActionJPanel)
  (self.ifJLabel_pGenericProfileActionJPanel:setText "Conditions:")
  (self.newColorAtJButton_pGenericProfileActionJPanel:setText "Color Range At")
  (self.newColorAtJButton_pGenericProfileActionJPanel:addActionListener ((fn []
      (var java_outer_self self)
      (var o (or (and ActionListener.new (ActionListener.new)) (setmetatable {} {"__index" ActionListener})))
      (fn o.actionPerformed [self evt]
        (: (or (and self.newColorAtJButtonActionPerformed self) java_outer_self) "newColorAtJButtonActionPerformed" evt)
        (values))
      (java_overload o "actionPerformed" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "ActionEvent")))) "ClassOrInterfaceType:ActionEvent")
      o)))
  (self.newTimeIntervalJButton_pGenericProfileActionJPanel:setText "Time Interval")
  (self.newTimeIntervalJButton_pGenericProfileActionJPanel:addActionListener ((fn []
      (var java_outer_self self)
      (var o (or (and ActionListener.new (ActionListener.new)) (setmetatable {} {"__index" ActionListener})))
      (fn o.actionPerformed [self evt]
        (: (or (and self.newTimeIntervalJButtonActionPerformed self) java_outer_self) "newTimeIntervalJButtonActionPerformed" evt)
        (values))
      (java_overload o "actionPerformed" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "ActionEvent")))) "ClassOrInterfaceType:ActionEvent")
      o)))
  (self.newAlwaysJButton_pGenericProfileActionJPanel:setText "Always On/Off")
  (self.newAlwaysJButton_pGenericProfileActionJPanel:addActionListener ((fn []
      (var java_outer_self self)
      (var o (or (and ActionListener.new (ActionListener.new)) (setmetatable {} {"__index" ActionListener})))
      (fn o.actionPerformed [self evt]
        (: (or (and self.newAlwaysJButtonActionPerformed self) java_outer_self) "newAlwaysJButtonActionPerformed" evt)
        (values))
      (java_overload o "actionPerformed" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "ActionEvent")))) "ClassOrInterfaceType:ActionEvent")
      o)))
  (var layout (GroupLayout.new self))
  (self:setLayout layout)
  (layout:setHorizontalGroup (: (: (layout:createParallelGroup GroupLayout.Alignment.LEADING) "addGroup" (: (: (: (: (: (: (: (: (layout:createSequentialGroup) "addComponent" self.ifJLabel_pGenericProfileActionJPanel) "addPreferredGap" LayoutStyle.ComponentPlacement.RELATED) "addComponent" self.newColorAtJButton_pGenericProfileActionJPanel) "addPreferredGap" LayoutStyle.ComponentPlacement.RELATED) "addComponent" self.newTimeIntervalJButton_pGenericProfileActionJPanel) "addPreferredGap" LayoutStyle.ComponentPlacement.RELATED) "addComponent" self.newAlwaysJButton_pGenericProfileActionJPanel) "addContainerGap" 61 (. (require "java.lang.Short") "MAX_VALUE"))) "addComponent" self.genericProfileActionScriptJScrollPane_pGenericProfileActionJPanel GroupLayout.DEFAULT_SIZE 440 (. (require "java.lang.Short") "MAX_VALUE")))
  (layout:setVerticalGroup (: (layout:createParallelGroup GroupLayout.Alignment.LEADING) "addGroup" (: (: (: (layout:createSequentialGroup) "addGroup" (: (: (: (: (layout:createParallelGroup GroupLayout.Alignment.BASELINE) "addComponent" self.ifJLabel_pGenericProfileActionJPanel GroupLayout.PREFERRED_SIZE 14 GroupLayout.PREFERRED_SIZE) "addComponent" self.newColorAtJButton_pGenericProfileActionJPanel) "addComponent" self.newTimeIntervalJButton_pGenericProfileActionJPanel) "addComponent" self.newAlwaysJButton_pGenericProfileActionJPanel)) "addPreferredGap" LayoutStyle.ComponentPlacement.RELATED) "addComponent" self.genericProfileActionScriptJScrollPane_pGenericProfileActionJPanel GroupLayout.DEFAULT_SIZE 246 (. (require "java.lang.Short") "MAX_VALUE"))))
  (values))
(java_overload GenericProfileActionJPanel "initComponents" 0 nil "")
(fn GenericProfileActionJPanel.newTimeIntervalJButtonActionPerformed [self evt]
  (self.logUtil:putF "New Time Interval Action Condition" self "newTimeIntervalJButtonActionPerformed")
  (: (: (self:getGenericProfileAction) "getGenericProfileActionScript") "addCondition" (TimeIntervalActionScriptCondition.new))
  (self:updateProfileActionUI)
  (values))
(do
  (java_overload GenericProfileActionJPanel "newTimeIntervalJButtonActionPerformed" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "ActionEvent")))) "ClassOrInterfaceType:ActionEvent"))
(fn GenericProfileActionJPanel.newAlwaysJButtonActionPerformed [self evt]
  (self.logUtil:putF "New EveryTime Action Condition" self "newEveryTimeJButtonActionPerformed")
  (: (: (self:getGenericProfileAction) "getGenericProfileActionScript") "addCondition" (AlwaysActionScriptCondition.new))
  (self:updateProfileActionUI)
  (values))
(do
  (java_overload GenericProfileActionJPanel "newAlwaysJButtonActionPerformed" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "ActionEvent")))) "ClassOrInterfaceType:ActionEvent"))
(fn GenericProfileActionJPanel.newColorAtJButtonActionPerformed [self evt]
  (self.logUtil:putF "New Color At Action Condition" self "newColorAtJButtonActionPerformed")
  (: (: (self:getGenericProfileAction) "getGenericProfileActionScript") "addCondition" (ColorAtActionScriptCondition.new))
  (self:updateProfileActionUI)
  (values))
(do
  (java_overload GenericProfileActionJPanel "newColorAtJButtonActionPerformed" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "ActionEvent")))) "ClassOrInterfaceType:ActionEvent"))
GenericProfileActionJPanel

