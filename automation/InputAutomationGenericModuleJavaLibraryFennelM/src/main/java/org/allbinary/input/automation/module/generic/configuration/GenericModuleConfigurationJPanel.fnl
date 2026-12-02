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
(var GenericModuleConfigurationJPanel {})
(tset package.loaded "org.allbinary.input.automation.module.generic.configuration.GenericModuleConfigurationJPanel" GenericModuleConfigurationJPanel)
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
  (set self.stringUtil (StringUtil.getInstance))
  (set self.commonStrings (CommonStrings.getInstance))
  (if (= self.genericProfiles nil)
    (do
      (set self.genericProfiles nil)))
  (if (= self.selectedGenericProfile nil)
    (do
      (set self.selectedGenericProfile nil)))
  (if (= self.blankGenericProfileActionsJPanel nil)
    (do
      (set self.blankGenericProfileActionsJPanel nil)))
  (if (= self.buttonGroup2 nil)
    (do
      (set self.buttonGroup2 nil)))
  (if (= self.captureComparisonJCheckBox nil)
    (do
      (set self.captureComparisonJCheckBox nil)))
  (if (= self.captureMotionAnalysisJCheckBox nil)
    (do
      (set self.captureMotionAnalysisJCheckBox nil)))
  (if (= self.deleteProfileJButton nil)
    (do
      (set self.deleteProfileJButton nil)))
  (if (= self.genericJTabbedPane nil)
    (do
      (set self.genericJTabbedPane nil)))
  (if (= self.genericProfilesJList nil)
    (do
      (set self.genericProfilesJList nil)))
  (if (= self.genericProfilesJPanel nil)
    (do
      (set self.genericProfilesJPanel nil)))
  (if (= self.genericProfilesJScrollPane nil)
    (do
      (set self.genericProfilesJScrollPane nil)))
  (if (= self.jLabel1 nil)
    (do
      (set self.jLabel1 nil)))
  (if (= self.jLabel2 nil)
    (do
      (set self.jLabel2 nil)))
  (if (= self.jLabel3 nil)
    (do
      (set self.jLabel3 nil)))
  (if (= self.jPanel1 nil)
    (do
      (set self.jPanel1 nil)))
  (if (= self.newProfileJButton nil)
    (do
      (set self.newProfileJButton nil)))
  (if (= self.newProfileJDialog nil)
    (do
      (set self.newProfileJDialog nil)))
  (if (= self.newProfileNameJLabel nil)
    (do
      (set self.newProfileNameJLabel nil)))
  (if (= self.newProfileNameJTextField nil)
    (do
      (set self.newProfileNameJTextField nil)))
  (if (= self.okNewProfileJButton nil)
    (do
      (set self.okNewProfileJButton nil)))
  (if (= self.savedCaptureJRadioButton nil)
    (do
      (set self.savedCaptureJRadioButton nil)))
  (if (= self.screenCaptureJRadioButton nil)
    (do
      (set self.screenCaptureJRadioButton nil))))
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
  (set self.newProfileJDialog (JDialog.new))
  (set self.okNewProfileJButton (JButton.new))
  (set self.newProfileNameJLabel (JLabel.new))
  (set self.newProfileNameJTextField (JTextField.new))
  (set self.buttonGroup2 (ButtonGroup.new))
  (set self.genericJTabbedPane (JTabbedPane.new))
  (set self.genericProfilesJPanel (JPanel.new))
  (set self.genericProfilesJScrollPane (JScrollPane.new))
  (set self.genericProfilesJList (JList.new))
  (set self.newProfileJButton (JButton.new))
  (set self.deleteProfileJButton (JButton.new))
  (set self.jPanel1 (JPanel.new))
  (set self.screenCaptureJRadioButton (JRadioButton.new))
  (set self.jLabel1 (JLabel.new))
  (set self.jLabel2 (JLabel.new))
  (set self.savedCaptureJRadioButton (JRadioButton.new))
  (set self.captureMotionAnalysisJCheckBox (JCheckBox.new))
  (set self.captureComparisonJCheckBox (JCheckBox.new))
  (set self.jLabel3 (JLabel.new))
  (set self.blankGenericProfileActionsJPanel (JPanel.new))
  (self.newProfileJDialog:setMinimumSize (Dimension.new 250 150))
  (self.newProfileJDialog:setResizable false)
  (self.okNewProfileJButton:setText "Ok")
  (self.okNewProfileJButton:addActionListener ((fn []
      (var java_outer_self self)
      (var o (or (and ActionListener.new (ActionListener.new)) (setmetatable {} {"__index" ActionListener})))
      (fn o.actionPerformed [self evt]
        (: (or (and self.okNewProfileJButtonActionPerformed self) java_outer_self) "okNewProfileJButtonActionPerformed" evt)
        (values))
      (java_overload o "actionPerformed" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "ActionEvent")))))
      o)))
  (self.newProfileNameJLabel:setText "New Profile Name")
  (var newProfileJDialogLayout (GroupLayout.new (self.newProfileJDialog:getContentPane)))
  (: (self.newProfileJDialog:getContentPane) "setLayout" newProfileJDialogLayout)
  (newProfileJDialogLayout:setHorizontalGroup (: (newProfileJDialogLayout:createParallelGroup GroupLayout.Alignment.LEADING) "addGroup" (: (: (newProfileJDialogLayout:createSequentialGroup) "addGroup" (: (: (: (newProfileJDialogLayout:createParallelGroup GroupLayout.Alignment.LEADING) "addGroup" (: (: (newProfileJDialogLayout:createSequentialGroup) "addGap" 80 80 80) "addComponent" self.newProfileNameJLabel)) "addGroup" (: (: (newProfileJDialogLayout:createSequentialGroup) "addGap" 30 30 30) "addComponent" self.newProfileNameJTextField GroupLayout.PREFERRED_SIZE 180 GroupLayout.PREFERRED_SIZE)) "addGroup" (: (: (newProfileJDialogLayout:createSequentialGroup) "addGap" 100 100 100) "addComponent" self.okNewProfileJButton))) "addContainerGap" 35 (. (require "java.lang.Short") "MAX_VALUE"))))
  (newProfileJDialogLayout:setVerticalGroup (: (newProfileJDialogLayout:createParallelGroup GroupLayout.Alignment.LEADING) "addGroup" (: (: (: (: (: (: (newProfileJDialogLayout:createSequentialGroup) "addGap" 10 10 10) "addComponent" self.newProfileNameJLabel) "addGap" 16 16 16) "addComponent" self.newProfileNameJTextField GroupLayout.PREFERRED_SIZE GroupLayout.DEFAULT_SIZE GroupLayout.PREFERRED_SIZE) "addGap" 20 20 20) "addComponent" self.okNewProfileJButton)))
  (self:setLayout (GridLayout.new 1 0))
  (self:setMinimumSize (Dimension.new 400 300))
  (self:setPreferredSize (Dimension.new 700 700))
  (self.genericJTabbedPane:setToolTipText self.stringUtil.EMPTY_STRING)
  (self.genericJTabbedPane:setMinimumSize (Dimension.new 800 600))
  (self.genericProfilesJPanel:setMinimumSize (Dimension.new 400 300))
  (self.genericProfilesJPanel:setPreferredSize (Dimension.new 0 0))
  (self.genericProfilesJList:addListSelectionListener ((fn []
      (var java_outer_self self)
      (var o (or (and ListSelectionListener.new (ListSelectionListener.new)) (setmetatable {} {"__index" ListSelectionListener})))
      (fn o.valueChanged [self evt]
        (: (or (and self.genericProfilesJListValueChanged self) java_outer_self) "genericProfilesJListValueChanged" evt)
        (values))
      (java_overload o "valueChanged" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "ListSelectionEvent")))))
      o)))
  (self.genericProfilesJScrollPane:setViewportView self.genericProfilesJList)
  (self.newProfileJButton:setText "New")
  (self.newProfileJButton:setToolTipText "Creates a new profile")
  (self.newProfileJButton:addActionListener ((fn []
      (var java_outer_self self)
      (var o (or (and ActionListener.new (ActionListener.new)) (setmetatable {} {"__index" ActionListener})))
      (fn o.actionPerformed [self evt]
        (: (or (and self.newProfileJButtonActionPerformed self) java_outer_self) "newProfileJButtonActionPerformed" evt)
        (values))
      (java_overload o "actionPerformed" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "ActionEvent")))))
      o)))
  (self.deleteProfileJButton:setText "Delete")
  (self.deleteProfileJButton:setToolTipText "Deletes the selected profile")
  (self.deleteProfileJButton:addActionListener ((fn []
      (var java_outer_self self)
      (var o (or (and ActionListener.new (ActionListener.new)) (setmetatable {} {"__index" ActionListener})))
      (fn o.actionPerformed [self evt]
        (: (or (and self.deleteProfileJButtonActionPerformed self) java_outer_self) "deleteProfileJButtonActionPerformed" evt)
        (values))
      (java_overload o "actionPerformed" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "ActionEvent")))))
      o)))
  (self.jPanel1:setPreferredSize (Dimension.new 1000 100))
  (self.screenCaptureJRadioButton:setText "Screen Captures")
  (self.screenCaptureJRadioButton:setToolTipText "Records the screen into memory for logical processing")
  (self.screenCaptureJRadioButton:setBorder (BorderFactory.createEmptyBorder 0 0 0 0))
  (self.screenCaptureJRadioButton:setMargin (Insets.new 0 0 0 0))
  (self.screenCaptureJRadioButton:addActionListener ((fn []
      (var java_outer_self self)
      (var o (or (and ActionListener.new (ActionListener.new)) (setmetatable {} {"__index" ActionListener})))
      (fn o.actionPerformed [self evt]
        (: (or (and self.screenCaptureJRadioButtonActionPerformed self) java_outer_self) "screenCaptureJRadioButtonActionPerformed" evt)
        (values))
      (java_overload o "actionPerformed" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "ActionEvent")))))
      o)))
  (self.jLabel1:setText "Profile Options")
  (self.jLabel2:setText "Process From:")
  (self.savedCaptureJRadioButton:setText "Saved Images")
  (self.savedCaptureJRadioButton:setToolTipText "Loads images from files for logical processing.  Usually for debugging your profile actions")
  (self.savedCaptureJRadioButton:setBorder (BorderFactory.createEmptyBorder 0 0 0 0))
  (self.savedCaptureJRadioButton:setMargin (Insets.new 0 0 0 0))
  (self.savedCaptureJRadioButton:addActionListener ((fn []
      (var java_outer_self self)
      (var o (or (and ActionListener.new (ActionListener.new)) (setmetatable {} {"__index" ActionListener})))
      (fn o.actionPerformed [self evt]
        (: (or (and self.savedCaptureJRadioButtonActionPerformed self) java_outer_self) "savedCaptureJRadioButtonActionPerformed" evt)
        (values))
      (java_overload o "actionPerformed" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "ActionEvent")))))
      o)))
  (self.captureMotionAnalysisJCheckBox:setText "Motion Analysis")
  (self.captureMotionAnalysisJCheckBox:setToolTipText "Uses image comparison and contraints to locate moving objects")
  (self.captureMotionAnalysisJCheckBox:setBorder (BorderFactory.createEmptyBorder 0 0 0 0))
  (self.captureMotionAnalysisJCheckBox:setMargin (Insets.new 0 0 0 0))
  (self.captureMotionAnalysisJCheckBox:addActionListener ((fn []
      (var java_outer_self self)
      (var o (or (and ActionListener.new (ActionListener.new)) (setmetatable {} {"__index" ActionListener})))
      (fn o.actionPerformed [self evt]
        (: (or (and self.captureMotionAnalysisJCheckBoxActionPerformed self) java_outer_self) "captureMotionAnalysisJCheckBoxActionPerformed" evt)
        (values))
      (java_overload o "actionPerformed" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "ActionEvent")))))
      o)))
  (self.captureComparisonJCheckBox:setText "Comparison")
  (self.captureComparisonJCheckBox:setToolTipText "Compares the last two input images for multi image logic")
  (self.captureComparisonJCheckBox:setBorder (BorderFactory.createEmptyBorder 0 0 0 0))
  (self.captureComparisonJCheckBox:setMargin (Insets.new 0 0 0 0))
  (self.captureComparisonJCheckBox:addActionListener ((fn []
      (var java_outer_self self)
      (var o (or (and ActionListener.new (ActionListener.new)) (setmetatable {} {"__index" ActionListener})))
      (fn o.actionPerformed [self evt]
        (: (or (and self.captureComparisonJCheckBoxActionPerformed self) java_outer_self) "captureComparisonJCheckBoxActionPerformed" evt)
        (values))
      (java_overload o "actionPerformed" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "ActionEvent")))))
      o)))
  (self.jLabel3:setText "Image Processing:")
  (self.jLabel3:setToolTipText "Turns on/off various extended image processing")
  (var jPanel1Layout (GroupLayout.new self.jPanel1))
  (self.jPanel1:setLayout jPanel1Layout)
  (jPanel1Layout:setHorizontalGroup (: (jPanel1Layout:createParallelGroup GroupLayout.Alignment.LEADING) "addGroup" (: (: (jPanel1Layout:createSequentialGroup) "addGroup" (: (: (: (: (: (: (: (jPanel1Layout:createParallelGroup GroupLayout.Alignment.LEADING) "addComponent" self.screenCaptureJRadioButton) "addComponent" self.jLabel1) "addComponent" self.jLabel2) "addComponent" self.savedCaptureJRadioButton) "addComponent" self.captureMotionAnalysisJCheckBox) "addComponent" self.captureComparisonJCheckBox) "addComponent" self.jLabel3)) "addContainerGap" 22 (. (require "java.lang.Short") "MAX_VALUE"))))
  (jPanel1Layout:setVerticalGroup (: (jPanel1Layout:createParallelGroup GroupLayout.Alignment.LEADING) "addGroup" (: (: (: (: (: (: (: (: (: (: (: (: (: (: (jPanel1Layout:createSequentialGroup) "addComponent" self.jLabel1) "addPreferredGap" LayoutStyle.ComponentPlacement.RELATED) "addComponent" self.jLabel2) "addGap" 7 7 7) "addComponent" self.screenCaptureJRadioButton) "addPreferredGap" LayoutStyle.ComponentPlacement.RELATED) "addComponent" self.savedCaptureJRadioButton) "addPreferredGap" LayoutStyle.ComponentPlacement.RELATED) "addComponent" self.jLabel3) "addGap" 7 7 7) "addComponent" self.captureComparisonJCheckBox) "addPreferredGap" LayoutStyle.ComponentPlacement.RELATED) "addComponent" self.captureMotionAnalysisJCheckBox) "addContainerGap" 106 (. (require "java.lang.Short") "MAX_VALUE"))))
  (var genericProfilesJPanelLayout (GroupLayout.new self.genericProfilesJPanel))
  (self.genericProfilesJPanel:setLayout genericProfilesJPanelLayout)
  (genericProfilesJPanelLayout:setHorizontalGroup (: (genericProfilesJPanelLayout:createParallelGroup GroupLayout.Alignment.LEADING) "addGroup" (: (: (genericProfilesJPanelLayout:createSequentialGroup) "addGroup" (: (: (genericProfilesJPanelLayout:createParallelGroup GroupLayout.Alignment.LEADING) "addGroup" (: (: (: (genericProfilesJPanelLayout:createSequentialGroup) "addComponent" self.newProfileJButton) "addPreferredGap" LayoutStyle.ComponentPlacement.RELATED) "addComponent" self.deleteProfileJButton)) "addGroup" (: (: (: (genericProfilesJPanelLayout:createSequentialGroup) "addComponent" self.genericProfilesJScrollPane GroupLayout.PREFERRED_SIZE GroupLayout.DEFAULT_SIZE GroupLayout.PREFERRED_SIZE) "addPreferredGap" LayoutStyle.ComponentPlacement.RELATED) "addComponent" self.jPanel1 GroupLayout.DEFAULT_SIZE 119 (. (require "java.lang.Short") "MAX_VALUE")))) "addContainerGap")))
  (genericProfilesJPanelLayout:setVerticalGroup (: (genericProfilesJPanelLayout:createParallelGroup GroupLayout.Alignment.LEADING) "addGroup" (: (: (: (genericProfilesJPanelLayout:createSequentialGroup) "addGroup" (: (: (genericProfilesJPanelLayout:createParallelGroup GroupLayout.Alignment.BASELINE) "addComponent" self.newProfileJButton) "addComponent" self.deleteProfileJButton)) "addPreferredGap" LayoutStyle.ComponentPlacement.RELATED) "addGroup" (: (: (genericProfilesJPanelLayout:createParallelGroup GroupLayout.Alignment.LEADING) "addComponent" self.jPanel1 GroupLayout.DEFAULT_SIZE 246 (. (require "java.lang.Short") "MAX_VALUE")) "addComponent" self.genericProfilesJScrollPane GroupLayout.DEFAULT_SIZE 246 (. (require "java.lang.Short") "MAX_VALUE")))))
  (self.genericJTabbedPane:addTab "Profiles" self.genericProfilesJPanel)
  (var blankGenericProfileActionsJPanelLayout (GroupLayout.new self.blankGenericProfileActionsJPanel))
  (self.blankGenericProfileActionsJPanel:setLayout blankGenericProfileActionsJPanelLayout)
  (blankGenericProfileActionsJPanelLayout:setHorizontalGroup (: (blankGenericProfileActionsJPanelLayout:createParallelGroup GroupLayout.Alignment.LEADING) "addGap" 0 395 (. (require "java.lang.Short") "MAX_VALUE")))
  (blankGenericProfileActionsJPanelLayout:setVerticalGroup (: (blankGenericProfileActionsJPanelLayout:createParallelGroup GroupLayout.Alignment.LEADING) "addGap" 0 275 (. (require "java.lang.Short") "MAX_VALUE")))
  (self.genericJTabbedPane:addTab "Actions" self.blankGenericProfileActionsJPanel)
  (self:add self.genericJTabbedPane)
  (values))
(java_overload GenericModuleConfigurationJPanel "initComponents" 0)
(fn GenericModuleConfigurationJPanel.savedCaptureJRadioButtonActionPerformed [self evt]
  (var (try_ok try_error try_value) (pcall (fn []
      (if (self.savedCaptureJRadioButton:isSelected)
        (do
          (self.logUtil:putF "Selected" self "savedCaptureJRadioButtonActionPerformed")
          (: (self:getSelectedGenericProfile) "add" GenericProfileDataWorkerType.SAVED_CAPTURE)
          (: (self:getSelectedGenericProfile) "remove" GenericProfileDataWorkerType.SCREEN_CAPTURE)
          (self.screenCaptureJRadioButton:setSelected false)
          (: (self:getGenericProfiles) "save"))))))
  (if (not try_ok)
    (do
      (var e try_error)
      (if (not= (type e) "table")
        (do
          (set e ((. (require "java.lang.RuntimeException") "new") (tostring e)))))
      (self.logUtil:put self.commonStrings.EXCEPTION self "savedCaptureJRadioButtonActionPerformed" e))))
(do
  (java_overload GenericModuleConfigurationJPanel "savedCaptureJRadioButtonActionPerformed" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "ActionEvent"))))))
(fn GenericModuleConfigurationJPanel.screenCaptureJRadioButtonActionPerformed [self evt]
  (var (try_ok try_error try_value) (pcall (fn []
      (if (self.screenCaptureJRadioButton:isSelected)
        (do
          (self.logUtil:putF "Selected" self "screenCaptureJRadioButtonActionPerformed")
          (: (self:getSelectedGenericProfile) "add" GenericProfileDataWorkerType.SCREEN_CAPTURE)
          (: (self:getSelectedGenericProfile) "remove" GenericProfileDataWorkerType.SAVED_CAPTURE)
          (self.savedCaptureJRadioButton:setSelected false)
          (: (self:getGenericProfiles) "save"))))))
  (if (not try_ok)
    (do
      (var e try_error)
      (if (not= (type e) "table")
        (do
          (set e ((. (require "java.lang.RuntimeException") "new") (tostring e)))))
      (self.logUtil:put self.commonStrings.EXCEPTION self "screenCaptureJRadioButtonActionPerformed" e))))
(do
  (java_overload GenericModuleConfigurationJPanel "screenCaptureJRadioButtonActionPerformed" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "ActionEvent"))))))
(fn GenericModuleConfigurationJPanel.captureMotionAnalysisJCheckBoxActionPerformed [self evt]
  (var (try_ok try_error try_value) (pcall (fn []
      (if (self.captureMotionAnalysisJCheckBox:isSelected)
        (do
          (: (self:getSelectedGenericProfile) "add" GenericProfileDataWorkerType.MOTION))
        (do
          (: (self:getSelectedGenericProfile) "remove" GenericProfileDataWorkerType.MOTION)))
      (: (self:getGenericProfiles) "save")
      (values))))
  (if (not try_ok)
    (do
      (var e try_error)
      (if (not= (type e) "table")
        (do
          (set e ((. (require "java.lang.RuntimeException") "new") (tostring e)))))
      (self.logUtil:put self.commonStrings.EXCEPTION self "captureComparisonJCheckBoxActionPerformed" e))))
(do
  (java_overload GenericModuleConfigurationJPanel "captureMotionAnalysisJCheckBoxActionPerformed" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "ActionEvent"))))))
(fn GenericModuleConfigurationJPanel.captureComparisonJCheckBoxActionPerformed [self evt]
  (var (try_ok try_error try_value) (pcall (fn []
      (if (self.captureComparisonJCheckBox:isSelected)
        (do
          (: (self:getSelectedGenericProfile) "add" GenericProfileDataWorkerType.COMPARISON))
        (do
          (: (self:getSelectedGenericProfile) "remove" GenericProfileDataWorkerType.COMPARISON)))
      (: (self:getGenericProfiles) "save")
      (values))))
  (if (not try_ok)
    (do
      (var e try_error)
      (if (not= (type e) "table")
        (do
          (set e ((. (require "java.lang.RuntimeException") "new") (tostring e)))))
      (self.logUtil:put self.commonStrings.EXCEPTION self "captureComparisonJCheckBoxActionPerformed" e))))
(do
  (java_overload GenericModuleConfigurationJPanel "captureComparisonJCheckBoxActionPerformed" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "ActionEvent"))))))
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
      (and true (or (= java_a1 nil) (= (type java_a1) "string"))))))
(fn GenericModuleConfigurationJPanel.selectFirstElement [self]
  (self.genericProfilesJList:setModel (: (: (self:getGenericProfiles) "getDefaultListModelHelper") "getListModel"))
  (if (> (: (self.genericProfilesJList:getModel) "getSize") 0)
    (do
      (self.genericProfilesJList:setSelectedValue (: (self.genericProfilesJList:getModel) "getElementAt" 0) true)
      (self:updateProfileUI (: (self.genericProfilesJList:getModel) "getElementAt" 0)))))
(java_overload GenericModuleConfigurationJPanel "selectFirstElement" 0)
(fn GenericModuleConfigurationJPanel.updateProfileOptions [self]
  (self.logUtil:putF self.commonStrings.START self "updateProfileOptions")
  (var genericProfile (self:getSelectedGenericProfile))
  (var vector (genericProfile:getGenericProfileDataWorkerTypeVector))
  (self.screenCaptureJRadioButton:setSelected false)
  (self.savedCaptureJRadioButton:setSelected false)
  (self.captureComparisonJCheckBox:setSelected false)
  (self.captureMotionAnalysisJCheckBox:setSelected false)
  (var size (vector:size))
  (for [index 0 (- size 1)]
    (var genericProfileDataWorkerType (vector:get index))
    (self.logUtil:putF (.. ((. (require "allbinary_java") "to_string") (.. ((. (require "allbinary_java") "to_string") (genericProfile:getName)) ((. (require "allbinary_java") "to_string") " has GenericProfileDataWorkerType: "))) ((. (require "allbinary_java") "to_string") (tostring genericProfileDataWorkerType))) self "updateProfileOptions")
    (if (rawequal genericProfileDataWorkerType GenericProfileDataWorkerType.SCREEN_CAPTURE)
      (do
        (self.logUtil:putF "Screen Capture Selected" self "updateProfileOptions")
        (self.screenCaptureJRadioButton:setSelected true)) (rawequal genericProfileDataWorkerType GenericProfileDataWorkerType.SAVED_CAPTURE)
      (do
        (self.logUtil:putF "Saved Capture Selected" self "updateProfileOptions")
        (self.savedCaptureJRadioButton:setSelected true)) (rawequal genericProfileDataWorkerType GenericProfileDataWorkerType.COMPARISON)
      (do
        (self.logUtil:putF "Checking Comparison Box" self "updateProfileOptions")
        (self.captureComparisonJCheckBox:setSelected true)) (rawequal genericProfileDataWorkerType GenericProfileDataWorkerType.MOTION)
      (do
        (self.logUtil:putF "Checking Motion Box" self "updateProfileOptions")
        (self.captureMotionAnalysisJCheckBox:setSelected true))))
  (if (and (not (pick-values 1 (self.screenCaptureJRadioButton:isSelected))) (not (pick-values 1 (self.savedCaptureJRadioButton:isSelected))))
    (do
      (self.screenCaptureJRadioButton:setSelected true)
      (: (self:getSelectedGenericProfile) "add" GenericProfileDataWorkerType.SCREEN_CAPTURE)))
  (self.logUtil:putF self.commonStrings.END self "updateProfileOptions")
  (values))
(java_overload GenericModuleConfigurationJPanel "updateProfileOptions" 0)
(fn GenericModuleConfigurationJPanel.getBlankGenericProfileActionsJPanel [self]
  self.blankGenericProfileActionsJPanel)
(java_overload GenericModuleConfigurationJPanel "getBlankGenericProfileActionsJPanel" 0)
(fn GenericModuleConfigurationJPanel.setBlankGenericProfileActionsJPanel [self blankGenericProfileActionsJPanel]
  (set self.blankGenericProfileActionsJPanel blankGenericProfileActionsJPanel))
(do
  (java_overload GenericModuleConfigurationJPanel "setBlankGenericProfileActionsJPanel" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "JPanel"))))))
(fn GenericModuleConfigurationJPanel.getGenericProfiles [self]
  self.genericProfiles)
(java_overload GenericModuleConfigurationJPanel "getGenericProfiles" 0)
(fn GenericModuleConfigurationJPanel.setGenericProfiles [self genericProfiles]
  (set self.genericProfiles genericProfiles))
(do
  (java_overload GenericModuleConfigurationJPanel "setGenericProfiles" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "GenericProfiles"))))))
(fn GenericModuleConfigurationJPanel.getSelectedGenericProfile [self]
  self.selectedGenericProfile)
(java_overload GenericModuleConfigurationJPanel "getSelectedGenericProfile" 0)
(fn GenericModuleConfigurationJPanel.setSelectedGenericProfile [self selectedGenericProfile]
  (set self.selectedGenericProfile selectedGenericProfile))
(do
  (java_overload GenericModuleConfigurationJPanel "setSelectedGenericProfile" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "GenericProfile"))))))
(fn GenericModuleConfigurationJPanel.genericProfilesJListValueChanged [self evt]
  (var (try_ok try_error try_value) (pcall (fn []
      (var profileNameString (self.genericProfilesJList:getSelectedValue))
      (self:updateProfileUI profileNameString)
      (values))))
  (if (not try_ok)
    (do
      (var e try_error)
      (if (not= (type e) "table")
        (do
          (set e ((. (require "java.lang.RuntimeException") "new") (tostring e)))))
      (self.logUtil:put self.commonStrings.EXCEPTION self "genericProfilesJListValueChanged" e))))
(do
  (java_overload GenericModuleConfigurationJPanel "genericProfilesJListValueChanged" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "ListSelectionEvent"))))))
(fn GenericModuleConfigurationJPanel.deleteProfileJButtonActionPerformed [self evt]
  (var (try_ok try_error try_value) (pcall (fn []
      (var anyType (self.genericProfilesJList:getSelectedValues))
      (for [index 0 (- (or anyType.n (length anyType)) 1)]
        (var nextSelectedValueString (. anyType (+ index 1)))
        (: (self:getGenericProfiles) "remove" nextSelectedValueString))
      (self:selectFirstElement)
      (values))))
  (if (not try_ok)
    (do
      (var e try_error)
      (if (not= (type e) "table")
        (do
          (set e ((. (require "java.lang.RuntimeException") "new") (tostring e)))))
      (self.logUtil:put self.commonStrings.EXCEPTION self "deleteProfileJButtonActionPerformed" e))))
(do
  (java_overload GenericModuleConfigurationJPanel "deleteProfileJButtonActionPerformed" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "ActionEvent"))))))
(fn GenericModuleConfigurationJPanel.okNewProfileJButtonActionPerformed [self evt]
  (var (try_ok try_error try_value) (pcall (fn []
      (var newProfileName (self.newProfileNameJTextField:getText))
      (: (self:getGenericProfiles) "add" newProfileName)
      (self.genericProfilesJList:setModel (: (: (self:getGenericProfiles) "getDefaultListModelHelper") "getListModel"))
      (self.genericProfilesJList:setSelectedValue newProfileName true)
      (self.newProfileJDialog:setVisible false)
      (self:updateProfileUI newProfileName)
      (values))))
  (if (not try_ok)
    (do
      (var e try_error)
      (if (not= (type e) "table")
        (do
          (set e ((. (require "java.lang.RuntimeException") "new") (tostring e)))))
      (self.logUtil:put self.commonStrings.EXCEPTION self "okNewProfileJButtonActionPerformed" e))))
(do
  (java_overload GenericModuleConfigurationJPanel "okNewProfileJButtonActionPerformed" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "ActionEvent"))))))
(fn GenericModuleConfigurationJPanel.newProfileJButtonActionPerformed [self evt]
  (self.newProfileJDialog:setVisible true)
  (values))
(do
  (java_overload GenericModuleConfigurationJPanel "newProfileJButtonActionPerformed" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "ActionEvent"))))))
GenericModuleConfigurationJPanel

