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
;; package org.allbinary.input.automation.module.generic.configuration
(var jf_ret_1 false)
(var jf_val_1 nil)
(var jf_pack_1 nil)
(var GenericModuleConfigurationJPanel {})
(tset package.loaded "org.allbinary.input.automation.module.generic.configuration.GenericModuleConfigurationJPanel" GenericModuleConfigurationJPanel)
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
(var BasicArrayList (java_lazy "org.allbinary.util.BasicArrayList"))
(var BasicArrayListD (java_lazy "org.allbinary.util.BasicArrayListD"))
(var GenericProfile (java_lazy "org.allbinary.input.automation.module.generic.configuration.profile.GenericProfile"))
(var GenericProfileDataWorkerType (java_lazy "org.allbinary.input.automation.module.generic.configuration.profile.GenericProfileDataWorkerType"))
(var GenericProfiles (java_lazy "org.allbinary.input.automation.module.generic.configuration.profile.GenericProfiles"))
(var GenericProfileActions (java_lazy "org.allbinary.input.automation.module.generic.configuration.profile.actions.GenericProfileActions"))
(var GenericProfileActionsJPanel (java_lazy "org.allbinary.input.automation.module.generic.configuration.profile.actions.GenericProfileActionsJPanel"))
(var LogUtil (java_lazy "org.allbinary.logic.communication.log.LogUtil"))
(var StringUtil (java_lazy "org.allbinary.logic.string.StringUtil"))
(var CommonStrings (java_lazy "org.allbinary.string.CommonStrings"))
(var Dimension (java_lazy "java.awt.Dimension"))
(var GridLayout (java_lazy "java.awt.GridLayout"))
(var Insets (java_lazy "java.awt.Insets"))
(var ActionEvent (java_lazy "java.awt.event.ActionEvent"))
(var ActionListener (java_lazy "java.awt.event.ActionListener"))
(var BorderFactory (java_lazy "javax.swing.BorderFactory"))
(var ButtonGroup (java_lazy "javax.swing.ButtonGroup"))
(var GroupLayout (java_lazy "javax.swing.GroupLayout"))
(var JButton (java_lazy "javax.swing.JButton"))
(var JCheckBox (java_lazy "javax.swing.JCheckBox"))
(var JDialog (java_lazy "javax.swing.JDialog"))
(var JLabel (java_lazy "javax.swing.JLabel"))
(var JList (java_lazy "javax.swing.JList"))
(var JPanel (java_lazy "javax.swing.JPanel"))
(var JRadioButton (java_lazy "javax.swing.JRadioButton"))
(var JScrollPane (java_lazy "javax.swing.JScrollPane"))
(var JTabbedPane (java_lazy "javax.swing.JTabbedPane"))
(var JTextField (java_lazy "javax.swing.JTextField"))
(var LayoutStyle (java_lazy "javax.swing.LayoutStyle"))
(var ListSelectionEvent (java_lazy "javax.swing.event.ListSelectionEvent"))
(var ListSelectionListener (java_lazy "javax.swing.event.ListSelectionListener"))
(var GenericModuleConfigurationInterface (require "org.allbinary.input.automation.module.generic.configuration.GenericModuleConfigurationInterface"))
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
(set GenericModuleConfigurationJPanel.__index GenericModuleConfigurationJPanel)
(set GenericModuleConfigurationJPanel.className "GenericModuleConfigurationJPanel")
(set GenericModuleConfigurationJPanel.javaClassName "org.allbinary.input.automation.module.generic.configuration.GenericModuleConfigurationJPanel")
(setmetatable GenericModuleConfigurationJPanel {"__index" JPanel})
(set GenericModuleConfigurationJPanel.java_implements " GenericModuleConfigurationInterface ")
(do
  (set GenericModuleConfigurationJPanel.java_interfaces (fn []
      [GenericModuleConfigurationInterface])))
(fn GenericModuleConfigurationJPanel._init_fields [self]
  (set self.logUtil (LogUtil.getInstance))
  (set self.stringUtil_pGenericModuleConfigurationJPanel (StringUtil.getInstance))
  (set self.commonStrings_pGenericModuleConfigurationJPanel (CommonStrings.getInstance))
  (if (= self.genericProfiles_pGenericModuleConfigurationJPanel nil)
    (do
      (set self.genericProfiles_pGenericModuleConfigurationJPanel nil)))
  (if (= self.selectedGenericProfile_pGenericModuleConfigurationJPanel nil)
    (do
      (set self.selectedGenericProfile_pGenericModuleConfigurationJPanel nil)))
  (if (= self.blankGenericProfileActionsJPanel_pGenericModuleConfigurationJPanel nil)
    (do
      (set self.blankGenericProfileActionsJPanel_pGenericModuleConfigurationJPanel nil)))
  (if (= self.buttonGroup2_pGenericModuleConfigurationJPanel nil)
    (do
      (set self.buttonGroup2_pGenericModuleConfigurationJPanel nil)))
  (if (= self.captureComparisonJCheckBox_pGenericModuleConfigurationJPanel nil)
    (do
      (set self.captureComparisonJCheckBox_pGenericModuleConfigurationJPanel nil)))
  (if (= self.captureMotionAnalysisJCheckBox_pGenericModuleConfigurationJPanel nil)
    (do
      (set self.captureMotionAnalysisJCheckBox_pGenericModuleConfigurationJPanel nil)))
  (if (= self.deleteProfileJButton_pGenericModuleConfigurationJPanel nil)
    (do
      (set self.deleteProfileJButton_pGenericModuleConfigurationJPanel nil)))
  (if (= self.genericJTabbedPane_pGenericModuleConfigurationJPanel nil)
    (do
      (set self.genericJTabbedPane_pGenericModuleConfigurationJPanel nil)))
  (if (= self.genericProfilesJList_pGenericModuleConfigurationJPanel nil)
    (do
      (set self.genericProfilesJList_pGenericModuleConfigurationJPanel nil)))
  (if (= self.genericProfilesJPanel_pGenericModuleConfigurationJPanel nil)
    (do
      (set self.genericProfilesJPanel_pGenericModuleConfigurationJPanel nil)))
  (if (= self.genericProfilesJScrollPane_pGenericModuleConfigurationJPanel nil)
    (do
      (set self.genericProfilesJScrollPane_pGenericModuleConfigurationJPanel nil)))
  (if (= self.jLabel1_pGenericModuleConfigurationJPanel nil)
    (do
      (set self.jLabel1_pGenericModuleConfigurationJPanel nil)))
  (if (= self.jLabel2_pGenericModuleConfigurationJPanel nil)
    (do
      (set self.jLabel2_pGenericModuleConfigurationJPanel nil)))
  (if (= self.jLabel3_pGenericModuleConfigurationJPanel nil)
    (do
      (set self.jLabel3_pGenericModuleConfigurationJPanel nil)))
  (if (= self.jPanel1_pGenericModuleConfigurationJPanel nil)
    (do
      (set self.jPanel1_pGenericModuleConfigurationJPanel nil)))
  (if (= self.newProfileJButton_pGenericModuleConfigurationJPanel nil)
    (do
      (set self.newProfileJButton_pGenericModuleConfigurationJPanel nil)))
  (if (= self.newProfileJDialog_pGenericModuleConfigurationJPanel nil)
    (do
      (set self.newProfileJDialog_pGenericModuleConfigurationJPanel nil)))
  (if (= self.newProfileNameJLabel_pGenericModuleConfigurationJPanel nil)
    (do
      (set self.newProfileNameJLabel_pGenericModuleConfigurationJPanel nil)))
  (if (= self.newProfileNameJTextField_pGenericModuleConfigurationJPanel nil)
    (do
      (set self.newProfileNameJTextField_pGenericModuleConfigurationJPanel nil)))
  (if (= self.okNewProfileJButton_pGenericModuleConfigurationJPanel nil)
    (do
      (set self.okNewProfileJButton_pGenericModuleConfigurationJPanel nil)))
  (if (= self.savedCaptureJRadioButton_pGenericModuleConfigurationJPanel nil)
    (do
      (set self.savedCaptureJRadioButton_pGenericModuleConfigurationJPanel nil)))
  (if (= self.screenCaptureJRadioButton_pGenericModuleConfigurationJPanel nil)
    (do
      (set self.screenCaptureJRadioButton_pGenericModuleConfigurationJPanel nil))))
(fn GenericModuleConfigurationJPanel._jinit [self]
  (java_super_init JPanel self)
  (GenericModuleConfigurationJPanel._init_fields self)
  (self:initComponents)
  (self:setGenericProfiles (GenericProfiles.new GenericProfiles.DEFAULT_FILE))
  (self:selectFirstElement)
  self)
(fn GenericModuleConfigurationJPanel.new [...]
  (var self (setmetatable {} GenericModuleConfigurationJPanel))
  (GenericModuleConfigurationJPanel._jinit self ...)
  self)
(fn GenericModuleConfigurationJPanel.initComponents [self]
  (set self.newProfileJDialog_pGenericModuleConfigurationJPanel (JDialog.new))
  (set self.okNewProfileJButton_pGenericModuleConfigurationJPanel (JButton.new))
  (set self.newProfileNameJLabel_pGenericModuleConfigurationJPanel (JLabel.new))
  (set self.newProfileNameJTextField_pGenericModuleConfigurationJPanel (JTextField.new))
  (set self.buttonGroup2_pGenericModuleConfigurationJPanel (ButtonGroup.new))
  (set self.genericJTabbedPane_pGenericModuleConfigurationJPanel (JTabbedPane.new))
  (set self.genericProfilesJPanel_pGenericModuleConfigurationJPanel (JPanel.new))
  (set self.genericProfilesJScrollPane_pGenericModuleConfigurationJPanel (JScrollPane.new))
  (set self.genericProfilesJList_pGenericModuleConfigurationJPanel (JList.new))
  (set self.newProfileJButton_pGenericModuleConfigurationJPanel (JButton.new))
  (set self.deleteProfileJButton_pGenericModuleConfigurationJPanel (JButton.new))
  (set self.jPanel1_pGenericModuleConfigurationJPanel (JPanel.new))
  (set self.screenCaptureJRadioButton_pGenericModuleConfigurationJPanel (JRadioButton.new))
  (set self.jLabel1_pGenericModuleConfigurationJPanel (JLabel.new))
  (set self.jLabel2_pGenericModuleConfigurationJPanel (JLabel.new))
  (set self.savedCaptureJRadioButton_pGenericModuleConfigurationJPanel (JRadioButton.new))
  (set self.captureMotionAnalysisJCheckBox_pGenericModuleConfigurationJPanel (JCheckBox.new))
  (set self.captureComparisonJCheckBox_pGenericModuleConfigurationJPanel (JCheckBox.new))
  (set self.jLabel3_pGenericModuleConfigurationJPanel (JLabel.new))
  (set self.blankGenericProfileActionsJPanel_pGenericModuleConfigurationJPanel (JPanel.new))
  (self.newProfileJDialog_pGenericModuleConfigurationJPanel:setMinimumSize (Dimension.new 250 150))
  (self.newProfileJDialog_pGenericModuleConfigurationJPanel:setResizable false)
  (self.okNewProfileJButton_pGenericModuleConfigurationJPanel:setText "Ok")
  (self.okNewProfileJButton_pGenericModuleConfigurationJPanel:addActionListener ((fn []
      (var java_outer_self self)
      (var o (or (and ActionListener.new (ActionListener.new)) (setmetatable {} {"__index" ActionListener})))
      (fn o.actionPerformed [self evt]
        (: (or (and self.okNewProfileJButtonActionPerformed self) java_outer_self) "okNewProfileJButtonActionPerformed" evt)
        (values))
      (java_overload o "actionPerformed" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "ActionEvent")))) "ClassOrInterfaceType:ActionEvent")
      o)))
  (self.newProfileNameJLabel_pGenericModuleConfigurationJPanel:setText "New Profile Name")
  (var newProfileJDialogLayout (GroupLayout.new (self.newProfileJDialog_pGenericModuleConfigurationJPanel:getContentPane)))
  (: (self.newProfileJDialog_pGenericModuleConfigurationJPanel:getContentPane) "setLayout" newProfileJDialogLayout)
  (newProfileJDialogLayout:setHorizontalGroup (: (newProfileJDialogLayout:createParallelGroup GroupLayout.Alignment.LEADING) "addGroup" (: (: (newProfileJDialogLayout:createSequentialGroup) "addGroup" (: (: (: (newProfileJDialogLayout:createParallelGroup GroupLayout.Alignment.LEADING) "addGroup" (: (: (newProfileJDialogLayout:createSequentialGroup) "addGap" 80 80 80) "addComponent" self.newProfileNameJLabel_pGenericModuleConfigurationJPanel)) "addGroup" (: (: (newProfileJDialogLayout:createSequentialGroup) "addGap" 30 30 30) "addComponent" self.newProfileNameJTextField_pGenericModuleConfigurationJPanel GroupLayout.PREFERRED_SIZE 180 GroupLayout.PREFERRED_SIZE)) "addGroup" (: (: (newProfileJDialogLayout:createSequentialGroup) "addGap" 100 100 100) "addComponent" self.okNewProfileJButton_pGenericModuleConfigurationJPanel))) "addContainerGap" 35 (. (require "java.lang.Short") "MAX_VALUE"))))
  (newProfileJDialogLayout:setVerticalGroup (: (newProfileJDialogLayout:createParallelGroup GroupLayout.Alignment.LEADING) "addGroup" (: (: (: (: (: (: (newProfileJDialogLayout:createSequentialGroup) "addGap" 10 10 10) "addComponent" self.newProfileNameJLabel_pGenericModuleConfigurationJPanel) "addGap" 16 16 16) "addComponent" self.newProfileNameJTextField_pGenericModuleConfigurationJPanel GroupLayout.PREFERRED_SIZE GroupLayout.DEFAULT_SIZE GroupLayout.PREFERRED_SIZE) "addGap" 20 20 20) "addComponent" self.okNewProfileJButton_pGenericModuleConfigurationJPanel)))
  (self:setLayout (GridLayout.new 1 0))
  (self:setMinimumSize (Dimension.new 400 300))
  (self:setPreferredSize (Dimension.new 700 700))
  (self.genericJTabbedPane_pGenericModuleConfigurationJPanel:setToolTipText self.stringUtil_pGenericModuleConfigurationJPanel.EMPTY_STRING)
  (self.genericJTabbedPane_pGenericModuleConfigurationJPanel:setMinimumSize (Dimension.new 800 600))
  (self.genericProfilesJPanel_pGenericModuleConfigurationJPanel:setMinimumSize (Dimension.new 400 300))
  (self.genericProfilesJPanel_pGenericModuleConfigurationJPanel:setPreferredSize (Dimension.new 0 0))
  (self.genericProfilesJList_pGenericModuleConfigurationJPanel:addListSelectionListener ((fn []
      (var java_outer_self self)
      (var o (or (and ListSelectionListener.new (ListSelectionListener.new)) (setmetatable {} {"__index" ListSelectionListener})))
      (fn o.valueChanged [self evt]
        (: (or (and self.genericProfilesJListValueChanged self) java_outer_self) "genericProfilesJListValueChanged" evt)
        (values))
      (java_overload o "valueChanged" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "ListSelectionEvent")))) "ClassOrInterfaceType:ListSelectionEvent")
      o)))
  (self.genericProfilesJScrollPane_pGenericModuleConfigurationJPanel:setViewportView self.genericProfilesJList_pGenericModuleConfigurationJPanel)
  (self.newProfileJButton_pGenericModuleConfigurationJPanel:setText "New")
  (self.newProfileJButton_pGenericModuleConfigurationJPanel:setToolTipText "Creates a new profile")
  (self.newProfileJButton_pGenericModuleConfigurationJPanel:addActionListener ((fn []
      (var java_outer_self self)
      (var o (or (and ActionListener.new (ActionListener.new)) (setmetatable {} {"__index" ActionListener})))
      (fn o.actionPerformed [self evt]
        (: (or (and self.newProfileJButtonActionPerformed self) java_outer_self) "newProfileJButtonActionPerformed" evt)
        (values))
      (java_overload o "actionPerformed" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "ActionEvent")))) "ClassOrInterfaceType:ActionEvent")
      o)))
  (self.deleteProfileJButton_pGenericModuleConfigurationJPanel:setText "Delete")
  (self.deleteProfileJButton_pGenericModuleConfigurationJPanel:setToolTipText "Deletes the selected profile")
  (self.deleteProfileJButton_pGenericModuleConfigurationJPanel:addActionListener ((fn []
      (var java_outer_self self)
      (var o (or (and ActionListener.new (ActionListener.new)) (setmetatable {} {"__index" ActionListener})))
      (fn o.actionPerformed [self evt]
        (: (or (and self.deleteProfileJButtonActionPerformed self) java_outer_self) "deleteProfileJButtonActionPerformed" evt)
        (values))
      (java_overload o "actionPerformed" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "ActionEvent")))) "ClassOrInterfaceType:ActionEvent")
      o)))
  (self.jPanel1_pGenericModuleConfigurationJPanel:setPreferredSize (Dimension.new 1000 100))
  (self.screenCaptureJRadioButton_pGenericModuleConfigurationJPanel:setText "Screen Captures")
  (self.screenCaptureJRadioButton_pGenericModuleConfigurationJPanel:setToolTipText "Records the screen into memory for logical processing")
  (self.screenCaptureJRadioButton_pGenericModuleConfigurationJPanel:setBorder (BorderFactory.createEmptyBorder 0 0 0 0))
  (self.screenCaptureJRadioButton_pGenericModuleConfigurationJPanel:setMargin (Insets.new 0 0 0 0))
  (self.screenCaptureJRadioButton_pGenericModuleConfigurationJPanel:addActionListener ((fn []
      (var java_outer_self self)
      (var o (or (and ActionListener.new (ActionListener.new)) (setmetatable {} {"__index" ActionListener})))
      (fn o.actionPerformed [self evt]
        (: (or (and self.screenCaptureJRadioButtonActionPerformed self) java_outer_self) "screenCaptureJRadioButtonActionPerformed" evt)
        (values))
      (java_overload o "actionPerformed" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "ActionEvent")))) "ClassOrInterfaceType:ActionEvent")
      o)))
  (self.jLabel1_pGenericModuleConfigurationJPanel:setText "Profile Options")
  (self.jLabel2_pGenericModuleConfigurationJPanel:setText "Process From:")
  (self.savedCaptureJRadioButton_pGenericModuleConfigurationJPanel:setText "Saved Images")
  (self.savedCaptureJRadioButton_pGenericModuleConfigurationJPanel:setToolTipText "Loads images from files for logical processing.  Usually for debugging your profile actions")
  (self.savedCaptureJRadioButton_pGenericModuleConfigurationJPanel:setBorder (BorderFactory.createEmptyBorder 0 0 0 0))
  (self.savedCaptureJRadioButton_pGenericModuleConfigurationJPanel:setMargin (Insets.new 0 0 0 0))
  (self.savedCaptureJRadioButton_pGenericModuleConfigurationJPanel:addActionListener ((fn []
      (var java_outer_self self)
      (var o (or (and ActionListener.new (ActionListener.new)) (setmetatable {} {"__index" ActionListener})))
      (fn o.actionPerformed [self evt]
        (: (or (and self.savedCaptureJRadioButtonActionPerformed self) java_outer_self) "savedCaptureJRadioButtonActionPerformed" evt)
        (values))
      (java_overload o "actionPerformed" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "ActionEvent")))) "ClassOrInterfaceType:ActionEvent")
      o)))
  (self.captureMotionAnalysisJCheckBox_pGenericModuleConfigurationJPanel:setText "Motion Analysis")
  (self.captureMotionAnalysisJCheckBox_pGenericModuleConfigurationJPanel:setToolTipText "Uses image comparison and contraints to locate moving objects")
  (self.captureMotionAnalysisJCheckBox_pGenericModuleConfigurationJPanel:setBorder (BorderFactory.createEmptyBorder 0 0 0 0))
  (self.captureMotionAnalysisJCheckBox_pGenericModuleConfigurationJPanel:setMargin (Insets.new 0 0 0 0))
  (self.captureMotionAnalysisJCheckBox_pGenericModuleConfigurationJPanel:addActionListener ((fn []
      (var java_outer_self self)
      (var o (or (and ActionListener.new (ActionListener.new)) (setmetatable {} {"__index" ActionListener})))
      (fn o.actionPerformed [self evt]
        (: (or (and self.captureMotionAnalysisJCheckBoxActionPerformed self) java_outer_self) "captureMotionAnalysisJCheckBoxActionPerformed" evt)
        (values))
      (java_overload o "actionPerformed" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "ActionEvent")))) "ClassOrInterfaceType:ActionEvent")
      o)))
  (self.captureComparisonJCheckBox_pGenericModuleConfigurationJPanel:setText "Comparison")
  (self.captureComparisonJCheckBox_pGenericModuleConfigurationJPanel:setToolTipText "Compares the last two input images for multi image logic")
  (self.captureComparisonJCheckBox_pGenericModuleConfigurationJPanel:setBorder (BorderFactory.createEmptyBorder 0 0 0 0))
  (self.captureComparisonJCheckBox_pGenericModuleConfigurationJPanel:setMargin (Insets.new 0 0 0 0))
  (self.captureComparisonJCheckBox_pGenericModuleConfigurationJPanel:addActionListener ((fn []
      (var java_outer_self self)
      (var o (or (and ActionListener.new (ActionListener.new)) (setmetatable {} {"__index" ActionListener})))
      (fn o.actionPerformed [self evt]
        (: (or (and self.captureComparisonJCheckBoxActionPerformed self) java_outer_self) "captureComparisonJCheckBoxActionPerformed" evt)
        (values))
      (java_overload o "actionPerformed" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "ActionEvent")))) "ClassOrInterfaceType:ActionEvent")
      o)))
  (self.jLabel3_pGenericModuleConfigurationJPanel:setText "Image Processing:")
  (self.jLabel3_pGenericModuleConfigurationJPanel:setToolTipText "Turns on/off various extended image processing")
  (var jPanel1Layout (GroupLayout.new self.jPanel1_pGenericModuleConfigurationJPanel))
  (self.jPanel1_pGenericModuleConfigurationJPanel:setLayout jPanel1Layout)
  (jPanel1Layout:setHorizontalGroup (: (jPanel1Layout:createParallelGroup GroupLayout.Alignment.LEADING) "addGroup" (: (: (jPanel1Layout:createSequentialGroup) "addGroup" (: (: (: (: (: (: (: (jPanel1Layout:createParallelGroup GroupLayout.Alignment.LEADING) "addComponent" self.screenCaptureJRadioButton_pGenericModuleConfigurationJPanel) "addComponent" self.jLabel1_pGenericModuleConfigurationJPanel) "addComponent" self.jLabel2_pGenericModuleConfigurationJPanel) "addComponent" self.savedCaptureJRadioButton_pGenericModuleConfigurationJPanel) "addComponent" self.captureMotionAnalysisJCheckBox_pGenericModuleConfigurationJPanel) "addComponent" self.captureComparisonJCheckBox_pGenericModuleConfigurationJPanel) "addComponent" self.jLabel3_pGenericModuleConfigurationJPanel)) "addContainerGap" 22 (. (require "java.lang.Short") "MAX_VALUE"))))
  (jPanel1Layout:setVerticalGroup (: (jPanel1Layout:createParallelGroup GroupLayout.Alignment.LEADING) "addGroup" (: (: (: (: (: (: (: (: (: (: (: (: (: (: (jPanel1Layout:createSequentialGroup) "addComponent" self.jLabel1_pGenericModuleConfigurationJPanel) "addPreferredGap" LayoutStyle.ComponentPlacement.RELATED) "addComponent" self.jLabel2_pGenericModuleConfigurationJPanel) "addGap" 7 7 7) "addComponent" self.screenCaptureJRadioButton_pGenericModuleConfigurationJPanel) "addPreferredGap" LayoutStyle.ComponentPlacement.RELATED) "addComponent" self.savedCaptureJRadioButton_pGenericModuleConfigurationJPanel) "addPreferredGap" LayoutStyle.ComponentPlacement.RELATED) "addComponent" self.jLabel3_pGenericModuleConfigurationJPanel) "addGap" 7 7 7) "addComponent" self.captureComparisonJCheckBox_pGenericModuleConfigurationJPanel) "addPreferredGap" LayoutStyle.ComponentPlacement.RELATED) "addComponent" self.captureMotionAnalysisJCheckBox_pGenericModuleConfigurationJPanel) "addContainerGap" 106 (. (require "java.lang.Short") "MAX_VALUE"))))
  (var genericProfilesJPanelLayout (GroupLayout.new self.genericProfilesJPanel_pGenericModuleConfigurationJPanel))
  (self.genericProfilesJPanel_pGenericModuleConfigurationJPanel:setLayout genericProfilesJPanelLayout)
  (genericProfilesJPanelLayout:setHorizontalGroup (: (genericProfilesJPanelLayout:createParallelGroup GroupLayout.Alignment.LEADING) "addGroup" (: (: (genericProfilesJPanelLayout:createSequentialGroup) "addGroup" (: (: (genericProfilesJPanelLayout:createParallelGroup GroupLayout.Alignment.LEADING) "addGroup" (: (: (: (genericProfilesJPanelLayout:createSequentialGroup) "addComponent" self.newProfileJButton_pGenericModuleConfigurationJPanel) "addPreferredGap" LayoutStyle.ComponentPlacement.RELATED) "addComponent" self.deleteProfileJButton_pGenericModuleConfigurationJPanel)) "addGroup" (: (: (: (genericProfilesJPanelLayout:createSequentialGroup) "addComponent" self.genericProfilesJScrollPane_pGenericModuleConfigurationJPanel GroupLayout.PREFERRED_SIZE GroupLayout.DEFAULT_SIZE GroupLayout.PREFERRED_SIZE) "addPreferredGap" LayoutStyle.ComponentPlacement.RELATED) "addComponent" self.jPanel1_pGenericModuleConfigurationJPanel GroupLayout.DEFAULT_SIZE 119 (. (require "java.lang.Short") "MAX_VALUE")))) "addContainerGap")))
  (genericProfilesJPanelLayout:setVerticalGroup (: (genericProfilesJPanelLayout:createParallelGroup GroupLayout.Alignment.LEADING) "addGroup" (: (: (: (genericProfilesJPanelLayout:createSequentialGroup) "addGroup" (: (: (genericProfilesJPanelLayout:createParallelGroup GroupLayout.Alignment.BASELINE) "addComponent" self.newProfileJButton_pGenericModuleConfigurationJPanel) "addComponent" self.deleteProfileJButton_pGenericModuleConfigurationJPanel)) "addPreferredGap" LayoutStyle.ComponentPlacement.RELATED) "addGroup" (: (: (genericProfilesJPanelLayout:createParallelGroup GroupLayout.Alignment.LEADING) "addComponent" self.jPanel1_pGenericModuleConfigurationJPanel GroupLayout.DEFAULT_SIZE 246 (. (require "java.lang.Short") "MAX_VALUE")) "addComponent" self.genericProfilesJScrollPane_pGenericModuleConfigurationJPanel GroupLayout.DEFAULT_SIZE 246 (. (require "java.lang.Short") "MAX_VALUE")))))
  (self.genericJTabbedPane_pGenericModuleConfigurationJPanel:addTab "Profiles" self.genericProfilesJPanel_pGenericModuleConfigurationJPanel)
  (var blankGenericProfileActionsJPanelLayout (GroupLayout.new self.blankGenericProfileActionsJPanel_pGenericModuleConfigurationJPanel))
  (self.blankGenericProfileActionsJPanel_pGenericModuleConfigurationJPanel:setLayout blankGenericProfileActionsJPanelLayout)
  (blankGenericProfileActionsJPanelLayout:setHorizontalGroup (: (blankGenericProfileActionsJPanelLayout:createParallelGroup GroupLayout.Alignment.LEADING) "addGap" 0 395 (. (require "java.lang.Short") "MAX_VALUE")))
  (blankGenericProfileActionsJPanelLayout:setVerticalGroup (: (blankGenericProfileActionsJPanelLayout:createParallelGroup GroupLayout.Alignment.LEADING) "addGap" 0 275 (. (require "java.lang.Short") "MAX_VALUE")))
  (self.genericJTabbedPane_pGenericModuleConfigurationJPanel:addTab "Actions" self.blankGenericProfileActionsJPanel_pGenericModuleConfigurationJPanel)
  (self:add self.genericJTabbedPane_pGenericModuleConfigurationJPanel)
  (values))
(java_overload GenericModuleConfigurationJPanel "initComponents" 0 nil "")
(fn GenericModuleConfigurationJPanel.savedCaptureJRadioButtonActionPerformed [self evt]
  (var (try_ok try_error try_value) (pcall (fn []
      (if (self.savedCaptureJRadioButton_pGenericModuleConfigurationJPanel:isSelected)
        (do
          (self.logUtil:putF "Selected" self "savedCaptureJRadioButtonActionPerformed")
          (: (self:getSelectedGenericProfile) "add" GenericProfileDataWorkerType.SAVED_CAPTURE)
          (: (self:getSelectedGenericProfile) "remove" GenericProfileDataWorkerType.SCREEN_CAPTURE)
          (self.screenCaptureJRadioButton_pGenericModuleConfigurationJPanel:setSelected false)
          (: (self:getGenericProfiles) "save"))))))
  (if (not try_ok)
    (do
      (set try_error ((. (require "allbinary_java") "throwable") try_error))
      (if ((. (require "allbinary_java") "catches") try_error "Exception")
        (do
          (set try_ok true)
          (var e try_error)
          (self.logUtil:put self.commonStrings_pGenericModuleConfigurationJPanel.EXCEPTION self "savedCaptureJRadioButtonActionPerformed" e)))))
  (if (not try_ok)
    (do
      (error try_error 0))))
(do
  (java_overload GenericModuleConfigurationJPanel "savedCaptureJRadioButtonActionPerformed" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "ActionEvent")))) "ClassOrInterfaceType:ActionEvent"))
(fn GenericModuleConfigurationJPanel.screenCaptureJRadioButtonActionPerformed [self evt]
  (var (try_ok try_error try_value) (pcall (fn []
      (if (self.screenCaptureJRadioButton_pGenericModuleConfigurationJPanel:isSelected)
        (do
          (self.logUtil:putF "Selected" self "screenCaptureJRadioButtonActionPerformed")
          (: (self:getSelectedGenericProfile) "add" GenericProfileDataWorkerType.SCREEN_CAPTURE)
          (: (self:getSelectedGenericProfile) "remove" GenericProfileDataWorkerType.SAVED_CAPTURE)
          (self.savedCaptureJRadioButton_pGenericModuleConfigurationJPanel:setSelected false)
          (: (self:getGenericProfiles) "save"))))))
  (if (not try_ok)
    (do
      (set try_error ((. (require "allbinary_java") "throwable") try_error))
      (if ((. (require "allbinary_java") "catches") try_error "Exception")
        (do
          (set try_ok true)
          (var e try_error)
          (self.logUtil:put self.commonStrings_pGenericModuleConfigurationJPanel.EXCEPTION self "screenCaptureJRadioButtonActionPerformed" e)))))
  (if (not try_ok)
    (do
      (error try_error 0))))
(do
  (java_overload GenericModuleConfigurationJPanel "screenCaptureJRadioButtonActionPerformed" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "ActionEvent")))) "ClassOrInterfaceType:ActionEvent"))
(fn GenericModuleConfigurationJPanel.captureMotionAnalysisJCheckBoxActionPerformed [self evt]
  (var (try_ok try_error try_value) (pcall (fn []
      (if (self.captureMotionAnalysisJCheckBox_pGenericModuleConfigurationJPanel:isSelected)
        (do
          (: (self:getSelectedGenericProfile) "add" GenericProfileDataWorkerType.MOTION))
        (do
          (: (self:getSelectedGenericProfile) "remove" GenericProfileDataWorkerType.MOTION)))
      (: (self:getGenericProfiles) "save")
      (values))))
  (if (not try_ok)
    (do
      (set try_error ((. (require "allbinary_java") "throwable") try_error))
      (if ((. (require "allbinary_java") "catches") try_error "Exception")
        (do
          (set try_ok true)
          (var e try_error)
          (self.logUtil:put self.commonStrings_pGenericModuleConfigurationJPanel.EXCEPTION self "captureComparisonJCheckBoxActionPerformed" e)))))
  (if (not try_ok)
    (do
      (error try_error 0))))
(do
  (java_overload GenericModuleConfigurationJPanel "captureMotionAnalysisJCheckBoxActionPerformed" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "ActionEvent")))) "ClassOrInterfaceType:ActionEvent"))
(fn GenericModuleConfigurationJPanel.captureComparisonJCheckBoxActionPerformed [self evt]
  (var (try_ok try_error try_value) (pcall (fn []
      (if (self.captureComparisonJCheckBox_pGenericModuleConfigurationJPanel:isSelected)
        (do
          (: (self:getSelectedGenericProfile) "add" GenericProfileDataWorkerType.COMPARISON))
        (do
          (: (self:getSelectedGenericProfile) "remove" GenericProfileDataWorkerType.COMPARISON)))
      (: (self:getGenericProfiles) "save")
      (values))))
  (if (not try_ok)
    (do
      (set try_error ((. (require "allbinary_java") "throwable") try_error))
      (if ((. (require "allbinary_java") "catches") try_error "Exception")
        (do
          (set try_ok true)
          (var e try_error)
          (self.logUtil:put self.commonStrings_pGenericModuleConfigurationJPanel.EXCEPTION self "captureComparisonJCheckBoxActionPerformed" e)))))
  (if (not try_ok)
    (do
      (error try_error 0))))
(do
  (java_overload GenericModuleConfigurationJPanel "captureComparisonJCheckBoxActionPerformed" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "ActionEvent")))) "ClassOrInterfaceType:ActionEvent"))
(fn GenericModuleConfigurationJPanel.updateProfileUI [self profileNameString]
  (: (self:getBlankGenericProfileActionsJPanel) "removeAll")
  (if (not (rawequal profileNameString nil))
    (do
      (var genericProfileActionsJPanel (GenericProfileActionsJPanel.new))
      (self:setSelectedGenericProfile (: (self:getGenericProfiles) "get" profileNameString))
      (: (self:getSelectedGenericProfile) "setGenericProfileActions" (GenericProfileActions.new genericProfileActionsJPanel profileNameString))
      (genericProfileActionsJPanel:setGenericProfileActions (: (self:getSelectedGenericProfile) "getGenericProfileActions"))
      (genericProfileActionsJPanel:selectFirstElement)
      (var layout (: (self:getBlankGenericProfileActionsJPanel) "getLayout"))
      (layout:setHorizontalGroup (: (: (layout:createParallelGroup GroupLayout.Alignment.LEADING) "addGap" 0 395 (. (require "java.lang.Short") "MAX_VALUE")) "addComponent" genericProfileActionsJPanel GroupLayout.PREFERRED_SIZE GroupLayout.DEFAULT_SIZE GroupLayout.PREFERRED_SIZE))
      (layout:setVerticalGroup (: (: (layout:createParallelGroup GroupLayout.Alignment.LEADING) "addGap" 0 256 (. (require "java.lang.Short") "MAX_VALUE")) "addComponent" genericProfileActionsJPanel GroupLayout.PREFERRED_SIZE GroupLayout.DEFAULT_SIZE GroupLayout.PREFERRED_SIZE))
      (self:updateProfileOptions)
      (self.logUtil:putF "Setting Configuration Profile JPanel" self "updateProfileUI"))
    (do
      (self.logUtil:putF "Null Configuration Profile" self "updateProfileUI"))))
(do
  (java_overload GenericModuleConfigurationJPanel "updateProfileUI" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (= (type java_a1) "string")))) "ClassOrInterfaceType:String"))
(fn GenericModuleConfigurationJPanel.selectFirstElement [self]
  (self.genericProfilesJList_pGenericModuleConfigurationJPanel:setModel (: (: (self:getGenericProfiles) "getDefaultListModelHelper") "getListModel"))
  (if (> (: (self.genericProfilesJList_pGenericModuleConfigurationJPanel:getModel) "getSize") 0)
    (do
      (self.genericProfilesJList_pGenericModuleConfigurationJPanel:setSelectedValue (: (self.genericProfilesJList_pGenericModuleConfigurationJPanel:getModel) "getElementAt" 0) true)
      (self:updateProfileUI (: (self.genericProfilesJList_pGenericModuleConfigurationJPanel:getModel) "getElementAt" 0)))))
(java_overload GenericModuleConfigurationJPanel "selectFirstElement" 0 nil "")
(fn GenericModuleConfigurationJPanel.updateProfileOptions [self]
  (self.logUtil:putF self.commonStrings_pGenericModuleConfigurationJPanel.START self "updateProfileOptions")
  (var genericProfile (self:getSelectedGenericProfile))
  (var vector (genericProfile:getGenericProfileDataWorkerTypeVector))
  (self.screenCaptureJRadioButton_pGenericModuleConfigurationJPanel:setSelected false)
  (self.savedCaptureJRadioButton_pGenericModuleConfigurationJPanel:setSelected false)
  (self.captureComparisonJCheckBox_pGenericModuleConfigurationJPanel:setSelected false)
  (self.captureMotionAnalysisJCheckBox_pGenericModuleConfigurationJPanel:setSelected false)
  (var size (vector:size))
  (for [index 0 (- size 1)]
    (var genericProfileDataWorkerType (vector:get index))
    (self.logUtil:putF (.. ((. (require "allbinary_java") "to_string") (genericProfile:getName)) (.. " has GenericProfileDataWorkerType: " ((. (require "allbinary_java") "to_string") ((. (require "allbinary_java") "to_string") genericProfileDataWorkerType)))) self "updateProfileOptions")
    (if (rawequal genericProfileDataWorkerType GenericProfileDataWorkerType.SCREEN_CAPTURE)
      (do
        (self.logUtil:putF "Screen Capture Selected" self "updateProfileOptions")
        (self.screenCaptureJRadioButton_pGenericModuleConfigurationJPanel:setSelected true)) (rawequal genericProfileDataWorkerType GenericProfileDataWorkerType.SAVED_CAPTURE)
      (do
        (self.logUtil:putF "Saved Capture Selected" self "updateProfileOptions")
        (self.savedCaptureJRadioButton_pGenericModuleConfigurationJPanel:setSelected true)) (rawequal genericProfileDataWorkerType GenericProfileDataWorkerType.COMPARISON)
      (do
        (self.logUtil:putF "Checking Comparison Box" self "updateProfileOptions")
        (self.captureComparisonJCheckBox_pGenericModuleConfigurationJPanel:setSelected true)) (rawequal genericProfileDataWorkerType GenericProfileDataWorkerType.MOTION)
      (do
        (self.logUtil:putF "Checking Motion Box" self "updateProfileOptions")
        (self.captureMotionAnalysisJCheckBox_pGenericModuleConfigurationJPanel:setSelected true))))
  (if (and (not (pick-values 1 (self.screenCaptureJRadioButton_pGenericModuleConfigurationJPanel:isSelected))) (not (pick-values 1 (self.savedCaptureJRadioButton_pGenericModuleConfigurationJPanel:isSelected))))
    (do
      (self.screenCaptureJRadioButton_pGenericModuleConfigurationJPanel:setSelected true)
      (: (self:getSelectedGenericProfile) "add" GenericProfileDataWorkerType.SCREEN_CAPTURE)))
  (self.logUtil:putF self.commonStrings_pGenericModuleConfigurationJPanel.END self "updateProfileOptions")
  (values))
(java_overload GenericModuleConfigurationJPanel "updateProfileOptions" 0 nil "")
(fn GenericModuleConfigurationJPanel.getBlankGenericProfileActionsJPanel [self]
  self.blankGenericProfileActionsJPanel_pGenericModuleConfigurationJPanel)
(java_overload GenericModuleConfigurationJPanel "getBlankGenericProfileActionsJPanel" 0 nil "")
(fn GenericModuleConfigurationJPanel.setBlankGenericProfileActionsJPanel [self blankGenericProfileActionsJPanel]
  (set self.blankGenericProfileActionsJPanel_pGenericModuleConfigurationJPanel blankGenericProfileActionsJPanel))
(do
  (java_overload GenericModuleConfigurationJPanel "setBlankGenericProfileActionsJPanel" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "JPanel")))) "ClassOrInterfaceType:JPanel"))
(fn GenericModuleConfigurationJPanel.getGenericProfiles [self]
  self.genericProfiles_pGenericModuleConfigurationJPanel)
(java_overload GenericModuleConfigurationJPanel "getGenericProfiles" 0 nil "")
(fn GenericModuleConfigurationJPanel.setGenericProfiles [self genericProfiles]
  (set self.genericProfiles_pGenericModuleConfigurationJPanel genericProfiles))
(do
  (java_overload GenericModuleConfigurationJPanel "setGenericProfiles" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "GenericProfiles")))) "ClassOrInterfaceType:GenericProfiles"))
(fn GenericModuleConfigurationJPanel.getSelectedGenericProfile [self]
  self.selectedGenericProfile_pGenericModuleConfigurationJPanel)
(java_overload GenericModuleConfigurationJPanel "getSelectedGenericProfile" 0 nil "")
(fn GenericModuleConfigurationJPanel.setSelectedGenericProfile [self selectedGenericProfile]
  (set self.selectedGenericProfile_pGenericModuleConfigurationJPanel selectedGenericProfile))
(do
  (java_overload GenericModuleConfigurationJPanel "setSelectedGenericProfile" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "GenericProfile")))) "ClassOrInterfaceType:GenericProfile"))
(fn GenericModuleConfigurationJPanel.genericProfilesJListValueChanged [self evt]
  (var (try_ok try_error try_value) (pcall (fn []
      (var profileNameString (self.genericProfilesJList_pGenericModuleConfigurationJPanel:getSelectedValue))
      (self:updateProfileUI profileNameString)
      (values))))
  (if (not try_ok)
    (do
      (set try_error ((. (require "allbinary_java") "throwable") try_error))
      (if ((. (require "allbinary_java") "catches") try_error "Exception")
        (do
          (set try_ok true)
          (var e try_error)
          (self.logUtil:put self.commonStrings_pGenericModuleConfigurationJPanel.EXCEPTION self "genericProfilesJListValueChanged" e)))))
  (if (not try_ok)
    (do
      (error try_error 0))))
(do
  (java_overload GenericModuleConfigurationJPanel "genericProfilesJListValueChanged" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "ListSelectionEvent")))) "ClassOrInterfaceType:ListSelectionEvent"))
(fn GenericModuleConfigurationJPanel.deleteProfileJButtonActionPerformed [self evt]
  (var (try_ok try_error try_value) (pcall (fn []
      (var anyType (self.genericProfilesJList_pGenericModuleConfigurationJPanel:getSelectedValues))
      (for [index 0 (- (or anyType.n (length anyType)) 1)]
        (var nextSelectedValueString (. anyType (+ index 1)))
        (: (self:getGenericProfiles) "remove" nextSelectedValueString))
      (self:selectFirstElement)
      (values))))
  (if (not try_ok)
    (do
      (set try_error ((. (require "allbinary_java") "throwable") try_error))
      (if ((. (require "allbinary_java") "catches") try_error "Exception")
        (do
          (set try_ok true)
          (var e try_error)
          (self.logUtil:put self.commonStrings_pGenericModuleConfigurationJPanel.EXCEPTION self "deleteProfileJButtonActionPerformed" e)))))
  (if (not try_ok)
    (do
      (error try_error 0))))
(do
  (java_overload GenericModuleConfigurationJPanel "deleteProfileJButtonActionPerformed" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "ActionEvent")))) "ClassOrInterfaceType:ActionEvent"))
(fn GenericModuleConfigurationJPanel.okNewProfileJButtonActionPerformed [self evt]
  (var (try_ok try_error try_value) (pcall (fn []
      (var newProfileName (self.newProfileNameJTextField_pGenericModuleConfigurationJPanel:getText))
      (: (self:getGenericProfiles) "add" newProfileName)
      (self.genericProfilesJList_pGenericModuleConfigurationJPanel:setModel (: (: (self:getGenericProfiles) "getDefaultListModelHelper") "getListModel"))
      (self.genericProfilesJList_pGenericModuleConfigurationJPanel:setSelectedValue newProfileName true)
      (self.newProfileJDialog_pGenericModuleConfigurationJPanel:setVisible false)
      (self:updateProfileUI newProfileName)
      (values))))
  (if (not try_ok)
    (do
      (set try_error ((. (require "allbinary_java") "throwable") try_error))
      (if ((. (require "allbinary_java") "catches") try_error "Exception")
        (do
          (set try_ok true)
          (var e try_error)
          (self.logUtil:put self.commonStrings_pGenericModuleConfigurationJPanel.EXCEPTION self "okNewProfileJButtonActionPerformed" e)))))
  (if (not try_ok)
    (do
      (error try_error 0))))
(do
  (java_overload GenericModuleConfigurationJPanel "okNewProfileJButtonActionPerformed" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "ActionEvent")))) "ClassOrInterfaceType:ActionEvent"))
(fn GenericModuleConfigurationJPanel.newProfileJButtonActionPerformed [self evt]
  (self.newProfileJDialog_pGenericModuleConfigurationJPanel:setVisible true)
  (values))
(do
  (java_overload GenericModuleConfigurationJPanel "newProfileJButtonActionPerformed" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "ActionEvent")))) "ClassOrInterfaceType:ActionEvent"))
GenericModuleConfigurationJPanel

