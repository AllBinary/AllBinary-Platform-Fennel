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
(var GenericProfileActionsJPanel {})
(tset package.loaded "org.allbinary.input.automation.module.generic.configuration.profile.actions.GenericProfileActionsJPanel" GenericProfileActionsJPanel)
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
(var DefaultListModelHelper (java_lazy "org.allbinary.input.automation.module.DefaultListModelHelper"))
(var LogUtil (java_lazy "org.allbinary.logic.communication.log.LogUtil"))
(var CommonStrings (java_lazy "org.allbinary.string.CommonStrings"))
(var Dimension (java_lazy "java.awt.Dimension"))
(var ActionEvent (java_lazy "java.awt.event.ActionEvent"))
(var ActionListener (java_lazy "java.awt.event.ActionListener"))
(var GroupLayout (java_lazy "javax.swing.GroupLayout"))
(var JButton (java_lazy "javax.swing.JButton"))
(var JDialog (java_lazy "javax.swing.JDialog"))
(var JLabel (java_lazy "javax.swing.JLabel"))
(var JList (java_lazy "javax.swing.JList"))
(var JPanel (java_lazy "javax.swing.JPanel"))
(var JScrollPane (java_lazy "javax.swing.JScrollPane"))
(var JTextField (java_lazy "javax.swing.JTextField"))
(var LayoutStyle (java_lazy "javax.swing.LayoutStyle"))
(var ListSelectionEvent (java_lazy "javax.swing.event.ListSelectionEvent"))
(var ListSelectionListener (java_lazy "javax.swing.event.ListSelectionListener"))
(var GenericProfileAction (java_lazy "org.allbinary.input.automation.module.generic.configuration.profile.actions.GenericProfileAction"))
(var GenericProfileActionJPanel (java_lazy "org.allbinary.input.automation.module.generic.configuration.profile.actions.GenericProfileActionJPanel"))
(var GenericProfileActions (java_lazy "org.allbinary.input.automation.module.generic.configuration.profile.actions.GenericProfileActions"))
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
(set GenericProfileActionsJPanel.__index GenericProfileActionsJPanel)
(set GenericProfileActionsJPanel.className "GenericProfileActionsJPanel")
(set GenericProfileActionsJPanel.javaClassName "org.allbinary.input.automation.module.generic.configuration.profile.actions.GenericProfileActionsJPanel")
(setmetatable GenericProfileActionsJPanel {"__index" JPanel})
(fn GenericProfileActionsJPanel._init_fields [self]
  (set self.logUtil (LogUtil.getInstance))
  (set self.commonStrings_pGenericProfileActionsJPanel (CommonStrings.getInstance))
  (if (= self.genericProfileActions_pGenericProfileActionsJPanel nil)
    (do
      (set self.genericProfileActions_pGenericProfileActionsJPanel nil)))
  (if (= self.genericProfileActionJPanel_pGenericProfileActionsJPanel nil)
    (do
      (set self.genericProfileActionJPanel_pGenericProfileActionsJPanel nil)))
  (if (= self.blankGenericProfileActionJPanel_pGenericProfileActionsJPanel nil)
    (do
      (set self.blankGenericProfileActionJPanel_pGenericProfileActionsJPanel nil)))
  (if (= self.deleteActionJButton_pGenericProfileActionsJPanel nil)
    (do
      (set self.deleteActionJButton_pGenericProfileActionsJPanel nil)))
  (if (= self.genericProfileActionsJList_pGenericProfileActionsJPanel nil)
    (do
      (set self.genericProfileActionsJList_pGenericProfileActionsJPanel nil)))
  (if (= self.genericProfileActionsJPanel_pGenericProfileActionsJPanel nil)
    (do
      (set self.genericProfileActionsJPanel_pGenericProfileActionsJPanel nil)))
  (if (= self.genericProfileActionsJScrollPane_pGenericProfileActionsJPanel nil)
    (do
      (set self.genericProfileActionsJScrollPane_pGenericProfileActionsJPanel nil)))
  (if (= self.newActionJButton_pGenericProfileActionsJPanel nil)
    (do
      (set self.newActionJButton_pGenericProfileActionsJPanel nil)))
  (if (= self.newProfileActionJDialog_pGenericProfileActionsJPanel nil)
    (do
      (set self.newProfileActionJDialog_pGenericProfileActionsJPanel nil)))
  (if (= self.newProfileActionJLabel_pGenericProfileActionsJPanel nil)
    (do
      (set self.newProfileActionJLabel_pGenericProfileActionsJPanel nil)))
  (if (= self.newProfileActionJTextField_pGenericProfileActionsJPanel nil)
    (do
      (set self.newProfileActionJTextField_pGenericProfileActionsJPanel nil)))
  (if (= self.okNewProfileActionJButton_pGenericProfileActionsJPanel nil)
    (do
      (set self.okNewProfileActionJButton_pGenericProfileActionsJPanel nil)))
  (if (= self.saveJButton_pGenericProfileActionsJPanel nil)
    (do
      (set self.saveJButton_pGenericProfileActionsJPanel nil))))
(fn GenericProfileActionsJPanel._jinit [self]
  (java_super_init JPanel self)
  (GenericProfileActionsJPanel._init_fields self)
  (self:initComponents)
  self)
(fn GenericProfileActionsJPanel.new [...]
  (var self (setmetatable {} GenericProfileActionsJPanel))
  (GenericProfileActionsJPanel._jinit self ...)
  self)
(fn GenericProfileActionsJPanel.initComponents [self]
  (set self.newProfileActionJDialog_pGenericProfileActionsJPanel (JDialog.new))
  (set self.newProfileActionJLabel_pGenericProfileActionsJPanel (JLabel.new))
  (set self.okNewProfileActionJButton_pGenericProfileActionsJPanel (JButton.new))
  (set self.newProfileActionJTextField_pGenericProfileActionsJPanel (JTextField.new))
  (set self.genericProfileActionsJPanel_pGenericProfileActionsJPanel (JPanel.new))
  (set self.genericProfileActionsJScrollPane_pGenericProfileActionsJPanel (JScrollPane.new))
  (set self.genericProfileActionsJList_pGenericProfileActionsJPanel (JList.new))
  (set self.newActionJButton_pGenericProfileActionsJPanel (JButton.new))
  (set self.deleteActionJButton_pGenericProfileActionsJPanel (JButton.new))
  (set self.saveJButton_pGenericProfileActionsJPanel (JButton.new))
  (set self.blankGenericProfileActionJPanel_pGenericProfileActionsJPanel (JPanel.new))
  (self.newProfileActionJDialog_pGenericProfileActionsJPanel:setMinimumSize (Dimension.new 250 150))
  (self.newProfileActionJDialog_pGenericProfileActionsJPanel:setResizable false)
  (self.newProfileActionJLabel_pGenericProfileActionsJPanel:setText "New Action Name")
  (self.okNewProfileActionJButton_pGenericProfileActionsJPanel:setText "Ok")
  (self.okNewProfileActionJButton_pGenericProfileActionsJPanel:addActionListener ((fn []
      (var java_outer_self self)
      (var o (or (and ActionListener.new (ActionListener.new)) (setmetatable {} {"__index" ActionListener})))
      (fn o.actionPerformed [self evt]
        (: (or (and self.okNewProfileActionJButtonActionPerformed self) java_outer_self) "okNewProfileActionJButtonActionPerformed" evt)
        (values))
      (java_overload o "actionPerformed" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "ActionEvent")))) "ClassOrInterfaceType:ActionEvent")
      o)))
  (var newProfileActionJDialogLayout (GroupLayout.new (self.newProfileActionJDialog_pGenericProfileActionsJPanel:getContentPane)))
  (: (self.newProfileActionJDialog_pGenericProfileActionsJPanel:getContentPane) "setLayout" newProfileActionJDialogLayout)
  (newProfileActionJDialogLayout:setHorizontalGroup (: (newProfileActionJDialogLayout:createParallelGroup GroupLayout.Alignment.LEADING) "addGroup" (: (: (newProfileActionJDialogLayout:createSequentialGroup) "addGroup" (: (: (: (newProfileActionJDialogLayout:createParallelGroup GroupLayout.Alignment.LEADING) "addGroup" (: (: (newProfileActionJDialogLayout:createSequentialGroup) "addGap" 93 93 93) "addComponent" self.okNewProfileActionJButton_pGenericProfileActionsJPanel)) "addGroup" (: (: (newProfileActionJDialogLayout:createSequentialGroup) "addGap" 75 75 75) "addComponent" self.newProfileActionJLabel_pGenericProfileActionsJPanel)) "addGroup" (: (: (newProfileActionJDialogLayout:createSequentialGroup) "addGap" 29 29 29) "addComponent" self.newProfileActionJTextField_pGenericProfileActionsJPanel GroupLayout.PREFERRED_SIZE 178 GroupLayout.PREFERRED_SIZE))) "addContainerGap" 34 (. (require "java.lang.Short") "MAX_VALUE"))))
  (newProfileActionJDialogLayout:setVerticalGroup (: (newProfileActionJDialogLayout:createParallelGroup GroupLayout.Alignment.LEADING) "addGroup" GroupLayout.Alignment.TRAILING (: (: (: (: (: (: (: (newProfileActionJDialogLayout:createSequentialGroup) "addContainerGap") "addComponent" self.newProfileActionJLabel_pGenericProfileActionsJPanel) "addGap" 21 21 21) "addComponent" self.newProfileActionJTextField_pGenericProfileActionsJPanel GroupLayout.PREFERRED_SIZE GroupLayout.DEFAULT_SIZE GroupLayout.PREFERRED_SIZE) "addPreferredGap" LayoutStyle.ComponentPlacement.RELATED 20 (. (require "java.lang.Short") "MAX_VALUE")) "addComponent" self.okNewProfileActionJButton_pGenericProfileActionsJPanel) "addContainerGap")))
  (self.genericProfileActionsJPanel_pGenericProfileActionsJPanel:setPreferredSize (Dimension.new 10000 10000))
  (self.genericProfileActionsJList_pGenericProfileActionsJPanel:addListSelectionListener ((fn []
      (var java_outer_self self)
      (var o (or (and ListSelectionListener.new (ListSelectionListener.new)) (setmetatable {} {"__index" ListSelectionListener})))
      (fn o.valueChanged [self evt]
        (: (or (and self.genericProfileActionsJListValueChanged self) java_outer_self) "genericProfileActionsJListValueChanged" evt)
        (values))
      (java_overload o "valueChanged" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "ListSelectionEvent")))) "ClassOrInterfaceType:ListSelectionEvent")
      o)))
  (self.genericProfileActionsJScrollPane_pGenericProfileActionsJPanel:setViewportView self.genericProfileActionsJList_pGenericProfileActionsJPanel)
  (self.newActionJButton_pGenericProfileActionsJPanel:setText "New")
  (self.newActionJButton_pGenericProfileActionsJPanel:addActionListener ((fn []
      (var java_outer_self self)
      (var o (or (and ActionListener.new (ActionListener.new)) (setmetatable {} {"__index" ActionListener})))
      (fn o.actionPerformed [self evt]
        (: (or (and self.newActionJButtonActionPerformed self) java_outer_self) "newActionJButtonActionPerformed" evt)
        (values))
      (java_overload o "actionPerformed" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "ActionEvent")))) "ClassOrInterfaceType:ActionEvent")
      o)))
  (self.deleteActionJButton_pGenericProfileActionsJPanel:setText "Delete")
  (self.deleteActionJButton_pGenericProfileActionsJPanel:addActionListener ((fn []
      (var java_outer_self self)
      (var o (or (and ActionListener.new (ActionListener.new)) (setmetatable {} {"__index" ActionListener})))
      (fn o.actionPerformed [self evt]
        (: (or (and self.deleteActionJButtonActionPerformed self) java_outer_self) "deleteActionJButtonActionPerformed" evt)
        (values))
      (java_overload o "actionPerformed" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "ActionEvent")))) "ClassOrInterfaceType:ActionEvent")
      o)))
  (self.saveJButton_pGenericProfileActionsJPanel:setText "Save")
  (self.saveJButton_pGenericProfileActionsJPanel:addActionListener ((fn []
      (var java_outer_self self)
      (var o (or (and ActionListener.new (ActionListener.new)) (setmetatable {} {"__index" ActionListener})))
      (fn o.actionPerformed [self evt]
        (: (or (and self.saveJButtonActionPerformed self) java_outer_self) "saveJButtonActionPerformed" evt)
        (values))
      (java_overload o "actionPerformed" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "ActionEvent")))) "ClassOrInterfaceType:ActionEvent")
      o)))
  (self.blankGenericProfileActionJPanel_pGenericProfileActionsJPanel:setMinimumSize (Dimension.new 500 300))
  (var blankGenericProfileActionJPanelLayout (GroupLayout.new self.blankGenericProfileActionJPanel_pGenericProfileActionsJPanel))
  (self.blankGenericProfileActionJPanel_pGenericProfileActionsJPanel:setLayout blankGenericProfileActionJPanelLayout)
  (blankGenericProfileActionJPanelLayout:setHorizontalGroup (: (blankGenericProfileActionJPanelLayout:createParallelGroup GroupLayout.Alignment.LEADING) "addGap" 0 500 (. (require "java.lang.Short") "MAX_VALUE")))
  (blankGenericProfileActionJPanelLayout:setVerticalGroup (: (blankGenericProfileActionJPanelLayout:createParallelGroup GroupLayout.Alignment.LEADING) "addGap" 0 296 (. (require "java.lang.Short") "MAX_VALUE")))
  (var genericProfileActionsJPanelLayout (GroupLayout.new self.genericProfileActionsJPanel_pGenericProfileActionsJPanel))
  (self.genericProfileActionsJPanel_pGenericProfileActionsJPanel:setLayout genericProfileActionsJPanelLayout)
  (genericProfileActionsJPanelLayout:setHorizontalGroup (: (: (genericProfileActionsJPanelLayout:createParallelGroup GroupLayout.Alignment.LEADING) "addGroup" (: (: (: (genericProfileActionsJPanelLayout:createSequentialGroup) "addComponent" self.genericProfileActionsJScrollPane_pGenericProfileActionsJPanel GroupLayout.PREFERRED_SIZE 95 GroupLayout.PREFERRED_SIZE) "addPreferredGap" LayoutStyle.ComponentPlacement.RELATED) "addComponent" self.blankGenericProfileActionJPanel_pGenericProfileActionsJPanel GroupLayout.DEFAULT_SIZE GroupLayout.DEFAULT_SIZE (. (require "java.lang.Short") "MAX_VALUE"))) "addGroup" (: (: (: (: (: (: (genericProfileActionsJPanelLayout:createSequentialGroup) "addComponent" self.newActionJButton_pGenericProfileActionsJPanel) "addPreferredGap" LayoutStyle.ComponentPlacement.RELATED) "addComponent" self.deleteActionJButton_pGenericProfileActionsJPanel) "addPreferredGap" LayoutStyle.ComponentPlacement.RELATED) "addComponent" self.saveJButton_pGenericProfileActionsJPanel) "addContainerGap")))
  (genericProfileActionsJPanelLayout:setVerticalGroup (: (genericProfileActionsJPanelLayout:createParallelGroup GroupLayout.Alignment.LEADING) "addGroup" (: (: (: (: (genericProfileActionsJPanelLayout:createSequentialGroup) "addGroup" (: (: (: (genericProfileActionsJPanelLayout:createParallelGroup GroupLayout.Alignment.BASELINE) "addComponent" self.newActionJButton_pGenericProfileActionsJPanel) "addComponent" self.deleteActionJButton_pGenericProfileActionsJPanel) "addComponent" self.saveJButton_pGenericProfileActionsJPanel)) "addPreferredGap" LayoutStyle.ComponentPlacement.RELATED) "addGroup" (: (: (genericProfileActionsJPanelLayout:createParallelGroup GroupLayout.Alignment.LEADING false) "addComponent" self.blankGenericProfileActionJPanel_pGenericProfileActionsJPanel 0 296 (. (require "java.lang.Short") "MAX_VALUE")) "addComponent" self.genericProfileActionsJScrollPane_pGenericProfileActionsJPanel GroupLayout.DEFAULT_SIZE 296 (. (require "java.lang.Short") "MAX_VALUE"))) "addContainerGap" GroupLayout.DEFAULT_SIZE (. (require "java.lang.Short") "MAX_VALUE"))))
  (var layout (GroupLayout.new self))
  (self:setLayout layout)
  (layout:setHorizontalGroup (: (layout:createParallelGroup GroupLayout.Alignment.LEADING) "addGroup" (: (: (layout:createSequentialGroup) "addComponent" self.genericProfileActionsJPanel_pGenericProfileActionsJPanel GroupLayout.PREFERRED_SIZE 596 GroupLayout.PREFERRED_SIZE) "addContainerGap" GroupLayout.DEFAULT_SIZE (. (require "java.lang.Short") "MAX_VALUE"))))
  (layout:setVerticalGroup (: (layout:createParallelGroup GroupLayout.Alignment.LEADING) "addComponent" self.genericProfileActionsJPanel_pGenericProfileActionsJPanel GroupLayout.PREFERRED_SIZE 336 GroupLayout.PREFERRED_SIZE))
  (values))
(java_overload GenericProfileActionsJPanel "initComponents" 0 nil "")
(fn GenericProfileActionsJPanel.setModel [self]
  (var defaultListModelHelper (: (self:getGenericProfileActions) "getDefaultListModelHelper"))
  (if (> (: (defaultListModelHelper:getListModel) "getSize") 0)
    (do
      (self.genericProfileActionsJList_pGenericProfileActionsJPanel:setModel (defaultListModelHelper:getListModel)))))
(java_overload GenericProfileActionsJPanel "setModel" 0 nil "")
(fn GenericProfileActionsJPanel.saveJButtonActionPerformed [self evt]
  (var (try_ok try_error try_value) (pcall (fn []
      (: (self:getGenericProfileActions) "save")
      (values))))
  (if (not try_ok)
    (do
      (set try_error ((. (require "allbinary_java") "throwable") try_error))
      (if ((. (require "allbinary_java") "catches") try_error "Exception")
        (do
          (set try_ok true)
          (var e try_error)
          (self.logUtil:put self.commonStrings_pGenericProfileActionsJPanel.EXCEPTION self "saveJButtonActionPerformed" e)))))
  (if (not try_ok)
    (do
      (error try_error 0))))
(do
  (java_overload GenericProfileActionsJPanel "saveJButtonActionPerformed" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "ActionEvent")))) "ClassOrInterfaceType:ActionEvent"))
(fn GenericProfileActionsJPanel.updateProfileActionUI [self profileActionNameString]
  (self.blankGenericProfileActionJPanel_pGenericProfileActionsJPanel:removeAll)
  (if (not (rawequal profileActionNameString nil))
    (do
      (var genericProfileAction (: (self:getGenericProfileActions) "getAction" profileActionNameString))
      (self:setGenericProfileActionJPanel (GenericProfileActionJPanel.new))
      (: (self:getGenericProfileActionJPanel) "setGenericProfileAction" genericProfileAction)
      (: (self:getGenericProfileActionJPanel) "updateProfileActionUI")
      (var layout (self.blankGenericProfileActionJPanel_pGenericProfileActionsJPanel:getLayout))
      (layout:setHorizontalGroup (: (: (layout:createParallelGroup GroupLayout.Alignment.LEADING) "addGap" 0 395 (. (require "java.lang.Short") "MAX_VALUE")) "addComponent" (self:getGenericProfileActionJPanel) GroupLayout.PREFERRED_SIZE GroupLayout.DEFAULT_SIZE GroupLayout.PREFERRED_SIZE))
      (layout:setVerticalGroup (: (: (layout:createParallelGroup GroupLayout.Alignment.LEADING) "addGap" 0 256 (. (require "java.lang.Short") "MAX_VALUE")) "addComponent" (self:getGenericProfileActionJPanel) GroupLayout.PREFERRED_SIZE GroupLayout.DEFAULT_SIZE GroupLayout.PREFERRED_SIZE))
      (self.logUtil:putF "Setting Configuration Profile Actions JPanel" self "genericProfileActionsJListValueChanged"))))
(do
  (java_overload GenericProfileActionsJPanel "updateProfileActionUI" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (= (type java_a1) "string")))) "ClassOrInterfaceType:String"))
(fn GenericProfileActionsJPanel.genericProfileActionsJListValueChanged [self evt]
  (var (try_ok try_error try_value) (pcall (fn []
      (var profileActionNameString (self.genericProfileActionsJList_pGenericProfileActionsJPanel:getSelectedValue))
      (self:updateProfileActionUI profileActionNameString)
      (values))))
  (if (not try_ok)
    (do
      (set try_error ((. (require "allbinary_java") "throwable") try_error))
      (if ((. (require "allbinary_java") "catches") try_error "Exception")
        (do
          (set try_ok true)
          (var e try_error)
          (self.logUtil:put self.commonStrings_pGenericProfileActionsJPanel.EXCEPTION self "genericProfileActionsJListValueChanged" e)))))
  (if (not try_ok)
    (do
      (error try_error 0))))
(do
  (java_overload GenericProfileActionsJPanel "genericProfileActionsJListValueChanged" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "ListSelectionEvent")))) "ClassOrInterfaceType:ListSelectionEvent"))
(fn GenericProfileActionsJPanel.okNewProfileActionJButtonActionPerformed [self evt]
  (var (try_ok try_error try_value) (pcall (fn []
      (var newActionName (self.newProfileActionJTextField_pGenericProfileActionsJPanel:getText))
      (: (self:getGenericProfileActions) "add" newActionName)
      (self:setModel)
      (self.genericProfileActionsJList_pGenericProfileActionsJPanel:setSelectedValue newActionName true)
      (self.newProfileActionJDialog_pGenericProfileActionsJPanel:setVisible false)
      (self:updateProfileActionUI newActionName)
      (values))))
  (if (not try_ok)
    (do
      (set try_error ((. (require "allbinary_java") "throwable") try_error))
      (if ((. (require "allbinary_java") "catches") try_error "Exception")
        (do
          (set try_ok true)
          (var e try_error)
          (self.logUtil:put self.commonStrings_pGenericProfileActionsJPanel.EXCEPTION self "okNewProfileActionJButtonActionPerformed" e)))))
  (if (not try_ok)
    (do
      (error try_error 0))))
(do
  (java_overload GenericProfileActionsJPanel "okNewProfileActionJButtonActionPerformed" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "ActionEvent")))) "ClassOrInterfaceType:ActionEvent"))
(fn GenericProfileActionsJPanel.deleteActionJButtonActionPerformed [self evt]
  (var (try_ok try_error try_value) (pcall (fn []
      (var anyType (self.genericProfileActionsJList_pGenericProfileActionsJPanel:getSelectedValues))
      (for [index 0 (- (or anyType.n (length anyType)) 1)]
        (var nextSelectedValueString (. anyType (+ index 1)))
        (: (self:getGenericProfileActions) "remove" nextSelectedValueString))
      (self:selectFirstElement)
      (values))))
  (if (not try_ok)
    (do
      (set try_error ((. (require "allbinary_java") "throwable") try_error))
      (if ((. (require "allbinary_java") "catches") try_error "Exception")
        (do
          (set try_ok true)
          (var e try_error)
          (self.logUtil:put self.commonStrings_pGenericProfileActionsJPanel.EXCEPTION self "deleteActionJButtonActionPerformed" e)))))
  (if (not try_ok)
    (do
      (error try_error 0))))
(do
  (java_overload GenericProfileActionsJPanel "deleteActionJButtonActionPerformed" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "ActionEvent")))) "ClassOrInterfaceType:ActionEvent"))
(fn GenericProfileActionsJPanel.selectFirstElement [self]
  (self:setModel)
  (if (> (: (self.genericProfileActionsJList_pGenericProfileActionsJPanel:getModel) "getSize") 0)
    (do
      (self.genericProfileActionsJList_pGenericProfileActionsJPanel:setSelectedValue (: (self.genericProfileActionsJList_pGenericProfileActionsJPanel:getModel) "getElementAt" 0) true)
      (self:updateProfileActionUI (: (self.genericProfileActionsJList_pGenericProfileActionsJPanel:getModel) "getElementAt" 0)))
    (do
      (self.blankGenericProfileActionJPanel_pGenericProfileActionsJPanel:removeAll)
      (self.blankGenericProfileActionJPanel_pGenericProfileActionsJPanel:repaint))))
(java_overload GenericProfileActionsJPanel "selectFirstElement" 0 nil "")
(fn GenericProfileActionsJPanel.getGenericProfileActionJPanel [self]
  self.genericProfileActionJPanel_pGenericProfileActionsJPanel)
(java_overload GenericProfileActionsJPanel "getGenericProfileActionJPanel" 0 nil "")
(fn GenericProfileActionsJPanel.setGenericProfileActionJPanel [self genericProfileActionJPanel]
  (set self.genericProfileActionJPanel_pGenericProfileActionsJPanel genericProfileActionJPanel))
(do
  (java_overload GenericProfileActionsJPanel "setGenericProfileActionJPanel" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "GenericProfileActionJPanel")))) "ClassOrInterfaceType:GenericProfileActionJPanel"))
(fn GenericProfileActionsJPanel.getGenericProfileActions [self]
  self.genericProfileActions_pGenericProfileActionsJPanel)
(java_overload GenericProfileActionsJPanel "getGenericProfileActions" 0 nil "")
(fn GenericProfileActionsJPanel.setGenericProfileActions [self genericProfileActions]
  (set self.genericProfileActions_pGenericProfileActionsJPanel genericProfileActions))
(do
  (java_overload GenericProfileActionsJPanel "setGenericProfileActions" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "GenericProfileActions")))) "ClassOrInterfaceType:GenericProfileActions"))
(fn GenericProfileActionsJPanel.newActionJButtonActionPerformed [self evt]
  (self.newProfileActionJDialog_pGenericProfileActionsJPanel:setVisible true)
  (values))
(do
  (java_overload GenericProfileActionsJPanel "newActionJButtonActionPerformed" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "ActionEvent")))) "ClassOrInterfaceType:ActionEvent"))
GenericProfileActionsJPanel

