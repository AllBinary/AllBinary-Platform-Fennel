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
  (for [index 1 size]
    (if (> (select "#" ...) 0)
      (do
        (tset array index (java_new_array default ...)))
      (do
        (tset array index default))))
  array)
(fn java_typed_array [code array]
  (set array.jt code)
  array)
(fn java_is_interface [interface name depth]
  (var jf_ret_9 false)
  (var jf_val_9 nil)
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
              (each [_ each_jf (pairs (interfaces)) &until jf_ret_9]
                (if (java_is_interface each_jf name (+ depth 1))
                  (do
                    (set jf_ret_9 true) (set jf_val_9 true))))))
          (if jf_ret_9 jf_val_9
            (do
            (var parent (getmetatable interface))
            (and (and (not= parent nil) (not= parent.__index interface)) (java_is_interface parent.__index name (+ depth 1))))))))))
(fn java_class_matches [class name]
  (var jf_ret_11 false)
  (var jf_val_11 nil)
  (var class class)
  (while (and (not jf_ret_11) (= (type class) "table"))
    (set class (java_real class))
    (if (= (rawget class "className") name)
      (do
        (set jf_ret_11 true) (set jf_val_11 true)))
    (when (not jf_ret_11)
      (var implements (rawget class "java_implements"))
      (if (and (not= implements nil) (string.find implements (.. " " (.. name " ")) 1 true))
        (do
          (set jf_ret_11 true) (set jf_val_11 true)))
      (when (not jf_ret_11)
        (var interfaces (rawget class "java_interfaces"))
        (if (not= interfaces nil)
          (do
            (each [_ each_jf (pairs (interfaces)) &until jf_ret_11]
              (if (java_is_interface each_jf name 0)
                (do
                  (set jf_ret_11 true) (set jf_val_11 true))))))
        (when (not jf_ret_11)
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
  (if jf_ret_11 jf_val_11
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
(set AlwaysActionScriptConditionJPanel.__index AlwaysActionScriptConditionJPanel)
(set AlwaysActionScriptConditionJPanel.className "AlwaysActionScriptConditionJPanel")
(set AlwaysActionScriptConditionJPanel.javaClassName "org.allbinary.input.automation.actions.script.condition.AlwaysActionScriptConditionJPanel")
(setmetatable AlwaysActionScriptConditionJPanel {"__index" JPanel})
(fn AlwaysActionScriptConditionJPanel._init_fields [self]
  (set self.logUtil (LogUtil.getInstance))
  (set self.commonStrings (CommonStrings.getInstance))
  (if (= self.alwaysActionScriptConditionInterface nil)
    (do
      (set self.alwaysActionScriptConditionInterface nil)))
  (if (= self.alwaysActionJButton nil)
    (do
      (set self.alwaysActionJButton nil)))
  (if (= self.alwaysActionJDialog nil)
    (do
      (set self.alwaysActionJDialog nil)))
  (if (= self.alwaysJComboBox nil)
    (do
      (set self.alwaysJComboBox nil)))
  (if (= self.jLabel1 nil)
    (do
      (set self.jLabel1 nil)))
  (if (= self.jLabel2 nil)
    (do
      (set self.jLabel2 nil)))
  (if (= self.okJButton nil)
    (do
      (set self.okJButton nil)))
  (if (= self.titleJLabel nil)
    (do
      (set self.titleJLabel nil))))
(fn AlwaysActionScriptConditionJPanel._jinit [self alwaysActionScriptConditionInterface]
  (java_super_init JPanel self)
  (AlwaysActionScriptConditionJPanel._init_fields self)
  (self.logUtil:putF self.commonStrings.START self self.commonStrings.CONSTRUCTOR)
  (self:initComponents)
  (set self.alwaysActionScriptConditionInterface alwaysActionScriptConditionInterface)
  (: self "set")
  self)
(fn AlwaysActionScriptConditionJPanel.new [...]
  (var self (setmetatable {} AlwaysActionScriptConditionJPanel))
  (AlwaysActionScriptConditionJPanel._jinit self ...)
  self)
(tset AlwaysActionScriptConditionJPanel "set" (fn [self]
  (if (self.alwaysActionScriptConditionInterface:isIsOn)
    (do
      (self.alwaysJComboBox:setSelectedIndex 0))
    (do
      (self.alwaysJComboBox:setSelectedIndex 1)))
  (self.alwaysActionScriptConditionInterface:log)
  (values)))
(java_overload AlwaysActionScriptConditionJPanel "set" 0)
(fn AlwaysActionScriptConditionJPanel.update [self]
  (if (rawequal (self.alwaysJComboBox:getSelectedIndex) 0)
    (do
      (self.alwaysActionScriptConditionInterface:setIsOn true))
    (do
      (self.alwaysActionScriptConditionInterface:setIsOn false)))
  (self.alwaysActionScriptConditionInterface:log)
  (values))
(java_overload AlwaysActionScriptConditionJPanel "update" 0)
(fn AlwaysActionScriptConditionJPanel.getAlwaysActionJDialog [self]
  self.alwaysActionJDialog)
(java_overload AlwaysActionScriptConditionJPanel "getAlwaysActionJDialog" 0)
(fn AlwaysActionScriptConditionJPanel.setAlwaysActionJDialog [self alwaysActionJDialog]
  (set self.alwaysActionJDialog alwaysActionJDialog))
(do
  (java_overload AlwaysActionScriptConditionJPanel "setAlwaysActionJDialog" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "JDialog"))))))
(fn AlwaysActionScriptConditionJPanel.initComponents [self]
  (set self.alwaysActionJDialog (JDialog.new))
  (set self.titleJLabel (JLabel.new))
  (set self.okJButton (JButton.new))
  (set self.jLabel2 (JLabel.new))
  (set self.alwaysJComboBox (JComboBox.new))
  (set self.alwaysActionJButton (JButton.new))
  (set self.jLabel1 (JLabel.new))
  (self.alwaysActionJDialog:setMinimumSize (Dimension.new 250 150))
  (self.titleJLabel:setText "Always Condition Options")
  (self.okJButton:setText "OK")
  (self.okJButton:addActionListener ((fn []
      (var java_outer_self self)
      (var o (or (and ActionListener.new (ActionListener.new)) (setmetatable {} {"__index" ActionListener})))
      (fn o.actionPerformed [self evt]
        (: (or (and self.okJButtonActionPerformed self) java_outer_self) "okJButtonActionPerformed" evt)
        (values))
      (java_overload o "actionPerformed" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "ActionEvent")))))
      o)))
  (self.jLabel2:setText "On:")
  (self.alwaysJComboBox:setModel (DefaultComboBoxModel.new ["true" "false"]))
  (var alwaysActionJDialogLayout (GroupLayout.new (self.alwaysActionJDialog:getContentPane)))
  (: (self.alwaysActionJDialog:getContentPane) "setLayout" alwaysActionJDialogLayout)
  (alwaysActionJDialogLayout:setHorizontalGroup (: (alwaysActionJDialogLayout:createParallelGroup GroupLayout.Alignment.LEADING) "addGroup" (: (: (alwaysActionJDialogLayout:createSequentialGroup) "addGroup" (: (: (alwaysActionJDialogLayout:createParallelGroup GroupLayout.Alignment.LEADING) "addGroup" (: (: (alwaysActionJDialogLayout:createSequentialGroup) "addGap" 47 47 47) "addGroup" (: (: (alwaysActionJDialogLayout:createParallelGroup GroupLayout.Alignment.LEADING false) "addGroup" GroupLayout.Alignment.TRAILING (: (: (: (alwaysActionJDialogLayout:createSequentialGroup) "addComponent" self.jLabel2) "addPreferredGap" LayoutStyle.ComponentPlacement.RELATED GroupLayout.DEFAULT_SIZE (. (require "java.lang.Short") "MAX_VALUE")) "addComponent" self.alwaysJComboBox GroupLayout.PREFERRED_SIZE GroupLayout.DEFAULT_SIZE GroupLayout.PREFERRED_SIZE)) "addComponent" self.titleJLabel))) "addGroup" (: (: (alwaysActionJDialogLayout:createSequentialGroup) "addGap" 79 79 79) "addComponent" self.okJButton))) "addContainerGap" 45 (. (require "java.lang.Short") "MAX_VALUE"))))
  (alwaysActionJDialogLayout:setVerticalGroup (: (alwaysActionJDialogLayout:createParallelGroup GroupLayout.Alignment.LEADING) "addGroup" (: (: (: (: (: (: (: (alwaysActionJDialogLayout:createSequentialGroup) "addContainerGap") "addComponent" self.titleJLabel) "addGap" 20 20 20) "addGroup" (: (: (alwaysActionJDialogLayout:createParallelGroup GroupLayout.Alignment.BASELINE) "addComponent" self.alwaysJComboBox GroupLayout.PREFERRED_SIZE GroupLayout.DEFAULT_SIZE GroupLayout.PREFERRED_SIZE) "addComponent" self.jLabel2)) "addGap" 15 15 15) "addComponent" self.okJButton) "addContainerGap")))
  (self:setMinimumSize (Dimension.new 100 0))
  (self.alwaysActionJButton:setText "Edit")
  (self.alwaysActionJButton:addActionListener ((fn []
      (var java_outer_self self)
      (var o (or (and ActionListener.new (ActionListener.new)) (setmetatable {} {"__index" ActionListener})))
      (fn o.actionPerformed [self evt]
        (: (or (and self.alwaysActionJButtonActionPerformed self) java_outer_self) "alwaysActionJButtonActionPerformed" evt)
        (values))
      (java_overload o "actionPerformed" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "ActionEvent")))))
      o)))
  (self.jLabel1:setText "Always:")
  (var layout (GroupLayout.new self))
  (self:setLayout layout)
  (layout:setHorizontalGroup (: (layout:createParallelGroup GroupLayout.Alignment.LEADING) "addGroup" (: (: (: (layout:createSequentialGroup) "addComponent" self.jLabel1) "addPreferredGap" LayoutStyle.ComponentPlacement.RELATED 33 (. (require "java.lang.Short") "MAX_VALUE")) "addComponent" self.alwaysActionJButton)))
  (layout:setVerticalGroup (: (layout:createParallelGroup GroupLayout.Alignment.LEADING) "addGroup" (: (: (layout:createParallelGroup GroupLayout.Alignment.BASELINE) "addComponent" self.jLabel1) "addComponent" self.alwaysActionJButton)))
  (values))
(java_overload AlwaysActionScriptConditionJPanel "initComponents" 0)
(fn AlwaysActionScriptConditionJPanel.okJButtonActionPerformed [self evt]
  (self:update)
  (: (self:getAlwaysActionJDialog) "setVisible" false)
  (values))
(do
  (java_overload AlwaysActionScriptConditionJPanel "okJButtonActionPerformed" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "ActionEvent"))))))
(fn AlwaysActionScriptConditionJPanel.alwaysActionJButtonActionPerformed [self evt]
  (: (self:getAlwaysActionJDialog) "setVisible" true)
  (values))
(do
  (java_overload AlwaysActionScriptConditionJPanel "alwaysActionJButtonActionPerformed" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "ActionEvent"))))))
AlwaysActionScriptConditionJPanel

