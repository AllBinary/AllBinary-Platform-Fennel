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
;; package org.allbinary.input.automation.actions.script.condition
(var jf_ret_1 false)
(var jf_val_1 nil)
(var jf_pack_1 nil)
(var AlwaysActionScriptConditionJPanel {})
(tset package.loaded "org.allbinary.input.automation.actions.script.condition.AlwaysActionScriptConditionJPanel" AlwaysActionScriptConditionJPanel)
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
(var LogUtil (java_lazy "org.allbinary.logic.communication.log.LogUtil"))
(var CommonStrings (java_lazy "org.allbinary.string.CommonStrings"))
(var Dimension (java_lazy "java.awt.Dimension"))
(var ActionEvent (java_lazy "java.awt.event.ActionEvent"))
(var ActionListener (java_lazy "java.awt.event.ActionListener"))
(var DefaultComboBoxModel (java_lazy "javax.swing.DefaultComboBoxModel"))
(var GroupLayout (java_lazy "javax.swing.GroupLayout"))
(var JButton (java_lazy "javax.swing.JButton"))
(var JComboBox (java_lazy "javax.swing.JComboBox"))
(var JDialog (java_lazy "javax.swing.JDialog"))
(var JLabel (java_lazy "javax.swing.JLabel"))
(var JPanel (java_lazy "javax.swing.JPanel"))
(var LayoutStyle (java_lazy "javax.swing.LayoutStyle"))
(var AlwaysActionScriptConditionInterface (java_lazy "org.allbinary.input.automation.actions.script.condition.AlwaysActionScriptConditionInterface"))
(fn java_new_array [default size ...]
  (var array {"n" size})
  (if (> (select "#" ...) 0)
    (do
      (for [index 1 size]
        (tset array index (java_new_array default ...))))
    (do
      (for [index 1 size]
        (tset array index default))))
  array)
(fn java_typed_array [code array]
  (set array.jt code)
  array)
(fn java_is_interface [interface name depth]
  (var jf_ret_10 false)
  (var jf_val_10 nil)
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
              (each [_ each_jf (pairs (interfaces)) &until jf_ret_10]
                (if (java_is_interface each_jf name (+ depth 1))
                  (do
                    (set jf_ret_10 true) (set jf_val_10 true))))))
          (if jf_ret_10 jf_val_10
            (do
            (var parent (getmetatable interface))
            (and (and (not= parent nil) (not= parent.__index interface)) (java_is_interface parent.__index name (+ depth 1))))))))))
(fn java_class_matches [class name]
  (var jf_ret_12 false)
  (var jf_val_12 nil)
  (var class class)
  (while (and (not jf_ret_12) (= (type class) "table"))
    (set class (java_real class))
    (if (= (rawget class "className") name)
      (do
        (set jf_ret_12 true) (set jf_val_12 true)))
    (when (not jf_ret_12)
      (var implements (rawget class "java_implements"))
      (if (and (not= implements nil) (string.find implements (.. " " (.. name " ")) 1 true))
        (do
          (set jf_ret_12 true) (set jf_val_12 true)))
      (when (not jf_ret_12)
        (var interfaces (rawget class "java_interfaces"))
        (if (not= interfaces nil)
          (do
            (each [_ each_jf (pairs (interfaces)) &until jf_ret_12]
              (if (java_is_interface each_jf name 0)
                (do
                  (set jf_ret_12 true) (set jf_val_12 true))))))
        (when (not jf_ret_12)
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
  (if jf_ret_12 jf_val_12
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
        (var jf_ret_19 false)
        (var jf_val_19 nil)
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
                (var jf_brk_20 false)
                (while (and (not (or jf_brk_20 jf_ret_19)) (= (type current) "table"))
                  (if (not= (rawget current mangled) nil)
                    (do
                      (if (= (rawget current signatureKey) signature)
                        (do
                          (set jf_ret_19 true) (set jf_val_19 false)))
                      (when (not jf_ret_19)
                        (set jf_brk_20 true))))
                  (when (not (or jf_brk_20 jf_ret_19))
                    (var up (getmetatable current))
                    (set up (and up up.__index))
                    (if (= up current)
                      (do
                        (set up nil)))
                    (set current up)))))
            (if jf_ret_19 jf_val_19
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
(set AlwaysActionScriptConditionJPanel.__index AlwaysActionScriptConditionJPanel)
(set AlwaysActionScriptConditionJPanel.className "AlwaysActionScriptConditionJPanel")
(set AlwaysActionScriptConditionJPanel.javaClassName "org.allbinary.input.automation.actions.script.condition.AlwaysActionScriptConditionJPanel")
(setmetatable AlwaysActionScriptConditionJPanel {"__index" JPanel})
(fn AlwaysActionScriptConditionJPanel._init_fields [self]
  (set self.logUtil (LogUtil.getInstance))
  (set self.commonStrings (CommonStrings.getInstance))
  (if (= self.alwaysActionScriptConditionInterface_pAlwaysActionScriptConditionJPanel nil)
    (do
      (set self.alwaysActionScriptConditionInterface_pAlwaysActionScriptConditionJPanel nil)))
  (if (= self.alwaysActionJButton_pAlwaysActionScriptConditionJPanel nil)
    (do
      (set self.alwaysActionJButton_pAlwaysActionScriptConditionJPanel nil)))
  (if (= self.alwaysActionJDialog_pAlwaysActionScriptConditionJPanel nil)
    (do
      (set self.alwaysActionJDialog_pAlwaysActionScriptConditionJPanel nil)))
  (if (= self.alwaysJComboBox_pAlwaysActionScriptConditionJPanel nil)
    (do
      (set self.alwaysJComboBox_pAlwaysActionScriptConditionJPanel nil)))
  (if (= self.jLabel1_pAlwaysActionScriptConditionJPanel nil)
    (do
      (set self.jLabel1_pAlwaysActionScriptConditionJPanel nil)))
  (if (= self.jLabel2_pAlwaysActionScriptConditionJPanel nil)
    (do
      (set self.jLabel2_pAlwaysActionScriptConditionJPanel nil)))
  (if (= self.okJButton_pAlwaysActionScriptConditionJPanel nil)
    (do
      (set self.okJButton_pAlwaysActionScriptConditionJPanel nil)))
  (if (= self.titleJLabel_pAlwaysActionScriptConditionJPanel nil)
    (do
      (set self.titleJLabel_pAlwaysActionScriptConditionJPanel nil))))
(fn AlwaysActionScriptConditionJPanel._jinit [self alwaysActionScriptConditionInterface]
  (java_super_init JPanel self)
  (AlwaysActionScriptConditionJPanel._init_fields self)
  (self.logUtil:putF self.commonStrings.START self self.commonStrings.CONSTRUCTOR)
  (self:initComponents)
  (set self.alwaysActionScriptConditionInterface_pAlwaysActionScriptConditionJPanel alwaysActionScriptConditionInterface)
  (: self "set")
  self)
(fn AlwaysActionScriptConditionJPanel.new [...]
  (var self (setmetatable {} AlwaysActionScriptConditionJPanel))
  (AlwaysActionScriptConditionJPanel._jinit self ...)
  self)
(tset AlwaysActionScriptConditionJPanel "set" (fn [self]
  (if (self.alwaysActionScriptConditionInterface_pAlwaysActionScriptConditionJPanel:isIsOn)
    (do
      (self.alwaysJComboBox_pAlwaysActionScriptConditionJPanel:setSelectedIndex 0))
    (do
      (self.alwaysJComboBox_pAlwaysActionScriptConditionJPanel:setSelectedIndex 1)))
  (self.alwaysActionScriptConditionInterface_pAlwaysActionScriptConditionJPanel:log)
  (values)))
(java_overload AlwaysActionScriptConditionJPanel "set" 0 nil "")
(fn AlwaysActionScriptConditionJPanel.update [self]
  (if (rawequal (self.alwaysJComboBox_pAlwaysActionScriptConditionJPanel:getSelectedIndex) 0)
    (do
      (self.alwaysActionScriptConditionInterface_pAlwaysActionScriptConditionJPanel:setIsOn true))
    (do
      (self.alwaysActionScriptConditionInterface_pAlwaysActionScriptConditionJPanel:setIsOn false)))
  (self.alwaysActionScriptConditionInterface_pAlwaysActionScriptConditionJPanel:log)
  (values))
(java_overload AlwaysActionScriptConditionJPanel "update" 0 nil "")
(fn AlwaysActionScriptConditionJPanel.getAlwaysActionJDialog [self]
  self.alwaysActionJDialog_pAlwaysActionScriptConditionJPanel)
(java_overload AlwaysActionScriptConditionJPanel "getAlwaysActionJDialog" 0 nil "")
(fn AlwaysActionScriptConditionJPanel.setAlwaysActionJDialog [self alwaysActionJDialog]
  (set self.alwaysActionJDialog_pAlwaysActionScriptConditionJPanel alwaysActionJDialog))
(do
  (java_overload AlwaysActionScriptConditionJPanel "setAlwaysActionJDialog" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "JDialog")))) "ClassOrInterfaceType:JDialog"))
(fn AlwaysActionScriptConditionJPanel.initComponents [self]
  (set self.alwaysActionJDialog_pAlwaysActionScriptConditionJPanel (JDialog.new))
  (set self.titleJLabel_pAlwaysActionScriptConditionJPanel (JLabel.new))
  (set self.okJButton_pAlwaysActionScriptConditionJPanel (JButton.new))
  (set self.jLabel2_pAlwaysActionScriptConditionJPanel (JLabel.new))
  (set self.alwaysJComboBox_pAlwaysActionScriptConditionJPanel (JComboBox.new))
  (set self.alwaysActionJButton_pAlwaysActionScriptConditionJPanel (JButton.new))
  (set self.jLabel1_pAlwaysActionScriptConditionJPanel (JLabel.new))
  (self.alwaysActionJDialog_pAlwaysActionScriptConditionJPanel:setMinimumSize (Dimension.new 250 150))
  (self.titleJLabel_pAlwaysActionScriptConditionJPanel:setText "Always Condition Options")
  (self.okJButton_pAlwaysActionScriptConditionJPanel:setText "OK")
  (self.okJButton_pAlwaysActionScriptConditionJPanel:addActionListener ((fn []
      (var java_outer_self self)
      (var o (or (and ActionListener.new (ActionListener.new)) (setmetatable {} {"__index" ActionListener})))
      (fn o.actionPerformed [self evt]
        (: (or (and self.okJButtonActionPerformed self) java_outer_self) "okJButtonActionPerformed" evt)
        (values))
      (java_overload o "actionPerformed" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "ActionEvent")))) "ClassOrInterfaceType:ActionEvent")
      o)))
  (self.jLabel2_pAlwaysActionScriptConditionJPanel:setText "On:")
  (self.alwaysJComboBox_pAlwaysActionScriptConditionJPanel:setModel (DefaultComboBoxModel.new ["true" "false"]))
  (var alwaysActionJDialogLayout (GroupLayout.new (self.alwaysActionJDialog_pAlwaysActionScriptConditionJPanel:getContentPane)))
  (: (self.alwaysActionJDialog_pAlwaysActionScriptConditionJPanel:getContentPane) "setLayout" alwaysActionJDialogLayout)
  (alwaysActionJDialogLayout:setHorizontalGroup (: (alwaysActionJDialogLayout:createParallelGroup GroupLayout.Alignment.LEADING) "addGroup" (: (: (alwaysActionJDialogLayout:createSequentialGroup) "addGroup" (: (: (alwaysActionJDialogLayout:createParallelGroup GroupLayout.Alignment.LEADING) "addGroup" (: (: (alwaysActionJDialogLayout:createSequentialGroup) "addGap" 47 47 47) "addGroup" (: (: (alwaysActionJDialogLayout:createParallelGroup GroupLayout.Alignment.LEADING false) "addGroup" GroupLayout.Alignment.TRAILING (: (: (: (alwaysActionJDialogLayout:createSequentialGroup) "addComponent" self.jLabel2_pAlwaysActionScriptConditionJPanel) "addPreferredGap" LayoutStyle.ComponentPlacement.RELATED GroupLayout.DEFAULT_SIZE (. (require "java.lang.Short") "MAX_VALUE")) "addComponent" self.alwaysJComboBox_pAlwaysActionScriptConditionJPanel GroupLayout.PREFERRED_SIZE GroupLayout.DEFAULT_SIZE GroupLayout.PREFERRED_SIZE)) "addComponent" self.titleJLabel_pAlwaysActionScriptConditionJPanel))) "addGroup" (: (: (alwaysActionJDialogLayout:createSequentialGroup) "addGap" 79 79 79) "addComponent" self.okJButton_pAlwaysActionScriptConditionJPanel))) "addContainerGap" 45 (. (require "java.lang.Short") "MAX_VALUE"))))
  (alwaysActionJDialogLayout:setVerticalGroup (: (alwaysActionJDialogLayout:createParallelGroup GroupLayout.Alignment.LEADING) "addGroup" (: (: (: (: (: (: (: (alwaysActionJDialogLayout:createSequentialGroup) "addContainerGap") "addComponent" self.titleJLabel_pAlwaysActionScriptConditionJPanel) "addGap" 20 20 20) "addGroup" (: (: (alwaysActionJDialogLayout:createParallelGroup GroupLayout.Alignment.BASELINE) "addComponent" self.alwaysJComboBox_pAlwaysActionScriptConditionJPanel GroupLayout.PREFERRED_SIZE GroupLayout.DEFAULT_SIZE GroupLayout.PREFERRED_SIZE) "addComponent" self.jLabel2_pAlwaysActionScriptConditionJPanel)) "addGap" 15 15 15) "addComponent" self.okJButton_pAlwaysActionScriptConditionJPanel) "addContainerGap")))
  (self:setMinimumSize (Dimension.new 100 0))
  (self.alwaysActionJButton_pAlwaysActionScriptConditionJPanel:setText "Edit")
  (self.alwaysActionJButton_pAlwaysActionScriptConditionJPanel:addActionListener ((fn []
      (var java_outer_self self)
      (var o (or (and ActionListener.new (ActionListener.new)) (setmetatable {} {"__index" ActionListener})))
      (fn o.actionPerformed [self evt]
        (: (or (and self.alwaysActionJButtonActionPerformed self) java_outer_self) "alwaysActionJButtonActionPerformed" evt)
        (values))
      (java_overload o "actionPerformed" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "ActionEvent")))) "ClassOrInterfaceType:ActionEvent")
      o)))
  (self.jLabel1_pAlwaysActionScriptConditionJPanel:setText "Always:")
  (var layout (GroupLayout.new self))
  (self:setLayout layout)
  (layout:setHorizontalGroup (: (layout:createParallelGroup GroupLayout.Alignment.LEADING) "addGroup" (: (: (: (layout:createSequentialGroup) "addComponent" self.jLabel1_pAlwaysActionScriptConditionJPanel) "addPreferredGap" LayoutStyle.ComponentPlacement.RELATED 33 (. (require "java.lang.Short") "MAX_VALUE")) "addComponent" self.alwaysActionJButton_pAlwaysActionScriptConditionJPanel)))
  (layout:setVerticalGroup (: (layout:createParallelGroup GroupLayout.Alignment.LEADING) "addGroup" (: (: (layout:createParallelGroup GroupLayout.Alignment.BASELINE) "addComponent" self.jLabel1_pAlwaysActionScriptConditionJPanel) "addComponent" self.alwaysActionJButton_pAlwaysActionScriptConditionJPanel)))
  (values))
(java_overload AlwaysActionScriptConditionJPanel "initComponents" 0 nil "")
(fn AlwaysActionScriptConditionJPanel.okJButtonActionPerformed [self evt]
  (self:update)
  (: (self:getAlwaysActionJDialog) "setVisible" false)
  (values))
(do
  (java_overload AlwaysActionScriptConditionJPanel "okJButtonActionPerformed" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "ActionEvent")))) "ClassOrInterfaceType:ActionEvent"))
(fn AlwaysActionScriptConditionJPanel.alwaysActionJButtonActionPerformed [self evt]
  (: (self:getAlwaysActionJDialog) "setVisible" true)
  (values))
(do
  (java_overload AlwaysActionScriptConditionJPanel "alwaysActionJButtonActionPerformed" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "ActionEvent")))) "ClassOrInterfaceType:ActionEvent"))
AlwaysActionScriptConditionJPanel

