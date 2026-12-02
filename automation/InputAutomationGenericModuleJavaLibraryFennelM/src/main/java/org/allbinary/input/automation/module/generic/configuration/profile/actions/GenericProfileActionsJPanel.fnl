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
(var GenericProfileActionsJPanel {})
(tset package.loaded "org.allbinary.input.automation.module.generic.configuration.profile.actions.GenericProfileActionsJPanel" GenericProfileActionsJPanel)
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
(set GenericProfileActionsJPanel.__index GenericProfileActionsJPanel)
(set GenericProfileActionsJPanel.className "GenericProfileActionsJPanel")
(set GenericProfileActionsJPanel.javaClassName "org.allbinary.input.automation.module.generic.configuration.profile.actions.GenericProfileActionsJPanel")
(setmetatable GenericProfileActionsJPanel {"__index" JPanel})
(fn GenericProfileActionsJPanel._init_fields [self]
  (set self.logUtil (LogUtil.getInstance))
  (set self.commonStrings (CommonStrings.getInstance))
  (if (= self.genericProfileActions nil)
    (do
      (set self.genericProfileActions nil)))
  (if (= self.genericProfileActionJPanel nil)
    (do
      (set self.genericProfileActionJPanel nil)))
  (if (= self.blankGenericProfileActionJPanel nil)
    (do
      (set self.blankGenericProfileActionJPanel nil)))
  (if (= self.deleteActionJButton nil)
    (do
      (set self.deleteActionJButton nil)))
  (if (= self.genericProfileActionsJList nil)
    (do
      (set self.genericProfileActionsJList nil)))
  (if (= self.genericProfileActionsJPanel nil)
    (do
      (set self.genericProfileActionsJPanel nil)))
  (if (= self.genericProfileActionsJScrollPane nil)
    (do
      (set self.genericProfileActionsJScrollPane nil)))
  (if (= self.newActionJButton nil)
    (do
      (set self.newActionJButton nil)))
  (if (= self.newProfileActionJDialog nil)
    (do
      (set self.newProfileActionJDialog nil)))
  (if (= self.newProfileActionJLabel nil)
    (do
      (set self.newProfileActionJLabel nil)))
  (if (= self.newProfileActionJTextField nil)
    (do
      (set self.newProfileActionJTextField nil)))
  (if (= self.okNewProfileActionJButton nil)
    (do
      (set self.okNewProfileActionJButton nil)))
  (if (= self.saveJButton nil)
    (do
      (set self.saveJButton nil))))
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
  (set self.newProfileActionJDialog (JDialog.new))
  (set self.newProfileActionJLabel (JLabel.new))
  (set self.okNewProfileActionJButton (JButton.new))
  (set self.newProfileActionJTextField (JTextField.new))
  (set self.genericProfileActionsJPanel (JPanel.new))
  (set self.genericProfileActionsJScrollPane (JScrollPane.new))
  (set self.genericProfileActionsJList (JList.new))
  (set self.newActionJButton (JButton.new))
  (set self.deleteActionJButton (JButton.new))
  (set self.saveJButton (JButton.new))
  (set self.blankGenericProfileActionJPanel (JPanel.new))
  (self.newProfileActionJDialog:setMinimumSize (Dimension.new 250 150))
  (self.newProfileActionJDialog:setResizable false)
  (self.newProfileActionJLabel:setText "New Action Name")
  (self.okNewProfileActionJButton:setText "Ok")
  (self.okNewProfileActionJButton:addActionListener ((fn []
      (var java_outer_self self)
      (var o (or (and ActionListener.new (ActionListener.new)) (setmetatable {} {"__index" ActionListener})))
      (fn o.actionPerformed [self evt]
        (: (or (and self.okNewProfileActionJButtonActionPerformed self) java_outer_self) "okNewProfileActionJButtonActionPerformed" evt)
        (values))
      (java_overload o "actionPerformed" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "ActionEvent")))))
      o)))
  (var newProfileActionJDialogLayout (GroupLayout.new (self.newProfileActionJDialog:getContentPane)))
  (: (self.newProfileActionJDialog:getContentPane) "setLayout" newProfileActionJDialogLayout)
  (newProfileActionJDialogLayout:setHorizontalGroup (: (newProfileActionJDialogLayout:createParallelGroup GroupLayout.Alignment.LEADING) "addGroup" (: (: (newProfileActionJDialogLayout:createSequentialGroup) "addGroup" (: (: (: (newProfileActionJDialogLayout:createParallelGroup GroupLayout.Alignment.LEADING) "addGroup" (: (: (newProfileActionJDialogLayout:createSequentialGroup) "addGap" 93 93 93) "addComponent" self.okNewProfileActionJButton)) "addGroup" (: (: (newProfileActionJDialogLayout:createSequentialGroup) "addGap" 75 75 75) "addComponent" self.newProfileActionJLabel)) "addGroup" (: (: (newProfileActionJDialogLayout:createSequentialGroup) "addGap" 29 29 29) "addComponent" self.newProfileActionJTextField GroupLayout.PREFERRED_SIZE 178 GroupLayout.PREFERRED_SIZE))) "addContainerGap" 34 (. (require "java.lang.Short") "MAX_VALUE"))))
  (newProfileActionJDialogLayout:setVerticalGroup (: (newProfileActionJDialogLayout:createParallelGroup GroupLayout.Alignment.LEADING) "addGroup" GroupLayout.Alignment.TRAILING (: (: (: (: (: (: (: (newProfileActionJDialogLayout:createSequentialGroup) "addContainerGap") "addComponent" self.newProfileActionJLabel) "addGap" 21 21 21) "addComponent" self.newProfileActionJTextField GroupLayout.PREFERRED_SIZE GroupLayout.DEFAULT_SIZE GroupLayout.PREFERRED_SIZE) "addPreferredGap" LayoutStyle.ComponentPlacement.RELATED 20 (. (require "java.lang.Short") "MAX_VALUE")) "addComponent" self.okNewProfileActionJButton) "addContainerGap")))
  (self.genericProfileActionsJPanel:setPreferredSize (Dimension.new 10000 10000))
  (self.genericProfileActionsJList:addListSelectionListener ((fn []
      (var java_outer_self self)
      (var o (or (and ListSelectionListener.new (ListSelectionListener.new)) (setmetatable {} {"__index" ListSelectionListener})))
      (fn o.valueChanged [self evt]
        (: (or (and self.genericProfileActionsJListValueChanged self) java_outer_self) "genericProfileActionsJListValueChanged" evt)
        (values))
      (java_overload o "valueChanged" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "ListSelectionEvent")))))
      o)))
  (self.genericProfileActionsJScrollPane:setViewportView self.genericProfileActionsJList)
  (self.newActionJButton:setText "New")
  (self.newActionJButton:addActionListener ((fn []
      (var java_outer_self self)
      (var o (or (and ActionListener.new (ActionListener.new)) (setmetatable {} {"__index" ActionListener})))
      (fn o.actionPerformed [self evt]
        (: (or (and self.newActionJButtonActionPerformed self) java_outer_self) "newActionJButtonActionPerformed" evt)
        (values))
      (java_overload o "actionPerformed" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "ActionEvent")))))
      o)))
  (self.deleteActionJButton:setText "Delete")
  (self.deleteActionJButton:addActionListener ((fn []
      (var java_outer_self self)
      (var o (or (and ActionListener.new (ActionListener.new)) (setmetatable {} {"__index" ActionListener})))
      (fn o.actionPerformed [self evt]
        (: (or (and self.deleteActionJButtonActionPerformed self) java_outer_self) "deleteActionJButtonActionPerformed" evt)
        (values))
      (java_overload o "actionPerformed" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "ActionEvent")))))
      o)))
  (self.saveJButton:setText "Save")
  (self.saveJButton:addActionListener ((fn []
      (var java_outer_self self)
      (var o (or (and ActionListener.new (ActionListener.new)) (setmetatable {} {"__index" ActionListener})))
      (fn o.actionPerformed [self evt]
        (: (or (and self.saveJButtonActionPerformed self) java_outer_self) "saveJButtonActionPerformed" evt)
        (values))
      (java_overload o "actionPerformed" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "ActionEvent")))))
      o)))
  (self.blankGenericProfileActionJPanel:setMinimumSize (Dimension.new 500 300))
  (var blankGenericProfileActionJPanelLayout (GroupLayout.new self.blankGenericProfileActionJPanel))
  (self.blankGenericProfileActionJPanel:setLayout blankGenericProfileActionJPanelLayout)
  (blankGenericProfileActionJPanelLayout:setHorizontalGroup (: (blankGenericProfileActionJPanelLayout:createParallelGroup GroupLayout.Alignment.LEADING) "addGap" 0 500 (. (require "java.lang.Short") "MAX_VALUE")))
  (blankGenericProfileActionJPanelLayout:setVerticalGroup (: (blankGenericProfileActionJPanelLayout:createParallelGroup GroupLayout.Alignment.LEADING) "addGap" 0 296 (. (require "java.lang.Short") "MAX_VALUE")))
  (var genericProfileActionsJPanelLayout (GroupLayout.new self.genericProfileActionsJPanel))
  (self.genericProfileActionsJPanel:setLayout genericProfileActionsJPanelLayout)
  (genericProfileActionsJPanelLayout:setHorizontalGroup (: (: (genericProfileActionsJPanelLayout:createParallelGroup GroupLayout.Alignment.LEADING) "addGroup" (: (: (: (genericProfileActionsJPanelLayout:createSequentialGroup) "addComponent" self.genericProfileActionsJScrollPane GroupLayout.PREFERRED_SIZE 95 GroupLayout.PREFERRED_SIZE) "addPreferredGap" LayoutStyle.ComponentPlacement.RELATED) "addComponent" self.blankGenericProfileActionJPanel GroupLayout.DEFAULT_SIZE GroupLayout.DEFAULT_SIZE (. (require "java.lang.Short") "MAX_VALUE"))) "addGroup" (: (: (: (: (: (: (genericProfileActionsJPanelLayout:createSequentialGroup) "addComponent" self.newActionJButton) "addPreferredGap" LayoutStyle.ComponentPlacement.RELATED) "addComponent" self.deleteActionJButton) "addPreferredGap" LayoutStyle.ComponentPlacement.RELATED) "addComponent" self.saveJButton) "addContainerGap")))
  (genericProfileActionsJPanelLayout:setVerticalGroup (: (genericProfileActionsJPanelLayout:createParallelGroup GroupLayout.Alignment.LEADING) "addGroup" (: (: (: (: (genericProfileActionsJPanelLayout:createSequentialGroup) "addGroup" (: (: (: (genericProfileActionsJPanelLayout:createParallelGroup GroupLayout.Alignment.BASELINE) "addComponent" self.newActionJButton) "addComponent" self.deleteActionJButton) "addComponent" self.saveJButton)) "addPreferredGap" LayoutStyle.ComponentPlacement.RELATED) "addGroup" (: (: (genericProfileActionsJPanelLayout:createParallelGroup GroupLayout.Alignment.LEADING false) "addComponent" self.blankGenericProfileActionJPanel 0 296 (. (require "java.lang.Short") "MAX_VALUE")) "addComponent" self.genericProfileActionsJScrollPane GroupLayout.DEFAULT_SIZE 296 (. (require "java.lang.Short") "MAX_VALUE"))) "addContainerGap" GroupLayout.DEFAULT_SIZE (. (require "java.lang.Short") "MAX_VALUE"))))
  (var layout (GroupLayout.new self))
  (self:setLayout layout)
  (layout:setHorizontalGroup (: (layout:createParallelGroup GroupLayout.Alignment.LEADING) "addGroup" (: (: (layout:createSequentialGroup) "addComponent" self.genericProfileActionsJPanel GroupLayout.PREFERRED_SIZE 596 GroupLayout.PREFERRED_SIZE) "addContainerGap" GroupLayout.DEFAULT_SIZE (. (require "java.lang.Short") "MAX_VALUE"))))
  (layout:setVerticalGroup (: (layout:createParallelGroup GroupLayout.Alignment.LEADING) "addComponent" self.genericProfileActionsJPanel GroupLayout.PREFERRED_SIZE 336 GroupLayout.PREFERRED_SIZE))
  (values))
(java_overload GenericProfileActionsJPanel "initComponents" 0)
(fn GenericProfileActionsJPanel.setModel [self]
  (var defaultListModelHelper (: (self:getGenericProfileActions) "getDefaultListModelHelper"))
  (if (> (: (defaultListModelHelper:getListModel) "getSize") 0)
    (do
      (self.genericProfileActionsJList:setModel (defaultListModelHelper:getListModel)))))
(java_overload GenericProfileActionsJPanel "setModel" 0)
(fn GenericProfileActionsJPanel.saveJButtonActionPerformed [self evt]
  (var (try_ok try_error try_value) (pcall (fn []
      (: (self:getGenericProfileActions) "save")
      (values))))
  (if (not try_ok)
    (do
      (var e try_error)
      (if (not= (type e) "table")
        (do
          (set e ((. (require "java.lang.RuntimeException") "new") (tostring e)))))
      (self.logUtil:put self.commonStrings.EXCEPTION self "saveJButtonActionPerformed" e))))
(do
  (java_overload GenericProfileActionsJPanel "saveJButtonActionPerformed" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "ActionEvent"))))))
(fn GenericProfileActionsJPanel.updateProfileActionUI [self profileActionNameString]
  (self.blankGenericProfileActionJPanel:removeAll)
  (if (not (rawequal profileActionNameString nil))
    (do
      (var genericProfileAction (: (self:getGenericProfileActions) "getAction" profileActionNameString))
      (self:setGenericProfileActionJPanel (GenericProfileActionJPanel.new))
      (: (self:getGenericProfileActionJPanel) "setGenericProfileAction" genericProfileAction)
      (: (self:getGenericProfileActionJPanel) "updateProfileActionUI")
      (var layout (self.blankGenericProfileActionJPanel:getLayout))
      (layout:setHorizontalGroup (: (: (layout:createParallelGroup GroupLayout.Alignment.LEADING) "addGap" 0 395 (. (require "java.lang.Short") "MAX_VALUE")) "addComponent" (self:getGenericProfileActionJPanel) GroupLayout.PREFERRED_SIZE GroupLayout.DEFAULT_SIZE GroupLayout.PREFERRED_SIZE))
      (layout:setVerticalGroup (: (: (layout:createParallelGroup GroupLayout.Alignment.LEADING) "addGap" 0 256 (. (require "java.lang.Short") "MAX_VALUE")) "addComponent" (self:getGenericProfileActionJPanel) GroupLayout.PREFERRED_SIZE GroupLayout.DEFAULT_SIZE GroupLayout.PREFERRED_SIZE))
      (self.logUtil:putF "Setting Configuration Profile Actions JPanel" self "genericProfileActionsJListValueChanged"))))
(do
  (java_overload GenericProfileActionsJPanel "updateProfileActionUI" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (= (type java_a1) "string"))))))
(fn GenericProfileActionsJPanel.genericProfileActionsJListValueChanged [self evt]
  (var (try_ok try_error try_value) (pcall (fn []
      (var profileActionNameString (self.genericProfileActionsJList:getSelectedValue))
      (self:updateProfileActionUI profileActionNameString)
      (values))))
  (if (not try_ok)
    (do
      (var e try_error)
      (if (not= (type e) "table")
        (do
          (set e ((. (require "java.lang.RuntimeException") "new") (tostring e)))))
      (self.logUtil:put self.commonStrings.EXCEPTION self "genericProfileActionsJListValueChanged" e))))
(do
  (java_overload GenericProfileActionsJPanel "genericProfileActionsJListValueChanged" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "ListSelectionEvent"))))))
(fn GenericProfileActionsJPanel.okNewProfileActionJButtonActionPerformed [self evt]
  (var (try_ok try_error try_value) (pcall (fn []
      (var newActionName (self.newProfileActionJTextField:getText))
      (: (self:getGenericProfileActions) "add" newActionName)
      (self:setModel)
      (self.genericProfileActionsJList:setSelectedValue newActionName true)
      (self.newProfileActionJDialog:setVisible false)
      (self:updateProfileActionUI newActionName)
      (values))))
  (if (not try_ok)
    (do
      (var e try_error)
      (if (not= (type e) "table")
        (do
          (set e ((. (require "java.lang.RuntimeException") "new") (tostring e)))))
      (self.logUtil:put self.commonStrings.EXCEPTION self "okNewProfileActionJButtonActionPerformed" e))))
(do
  (java_overload GenericProfileActionsJPanel "okNewProfileActionJButtonActionPerformed" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "ActionEvent"))))))
(fn GenericProfileActionsJPanel.deleteActionJButtonActionPerformed [self evt]
  (var (try_ok try_error try_value) (pcall (fn []
      (var anyType (self.genericProfileActionsJList:getSelectedValues))
      (for [index 0 (- (or anyType.n (length anyType)) 1)]
        (var nextSelectedValueString (. anyType (+ index 1)))
        (: (self:getGenericProfileActions) "remove" nextSelectedValueString))
      (self:selectFirstElement)
      (values))))
  (if (not try_ok)
    (do
      (var e try_error)
      (if (not= (type e) "table")
        (do
          (set e ((. (require "java.lang.RuntimeException") "new") (tostring e)))))
      (self.logUtil:put self.commonStrings.EXCEPTION self "deleteActionJButtonActionPerformed" e))))
(do
  (java_overload GenericProfileActionsJPanel "deleteActionJButtonActionPerformed" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "ActionEvent"))))))
(fn GenericProfileActionsJPanel.selectFirstElement [self]
  (self:setModel)
  (if (> (: (self.genericProfileActionsJList:getModel) "getSize") 0)
    (do
      (self.genericProfileActionsJList:setSelectedValue (: (self.genericProfileActionsJList:getModel) "getElementAt" 0) true)
      (self:updateProfileActionUI (: (self.genericProfileActionsJList:getModel) "getElementAt" 0)))
    (do
      (self.blankGenericProfileActionJPanel:removeAll)
      (self.blankGenericProfileActionJPanel:repaint))))
(java_overload GenericProfileActionsJPanel "selectFirstElement" 0)
(fn GenericProfileActionsJPanel.getGenericProfileActionJPanel [self]
  self.genericProfileActionJPanel)
(java_overload GenericProfileActionsJPanel "getGenericProfileActionJPanel" 0)
(fn GenericProfileActionsJPanel.setGenericProfileActionJPanel [self genericProfileActionJPanel]
  (set self.genericProfileActionJPanel genericProfileActionJPanel))
(do
  (java_overload GenericProfileActionsJPanel "setGenericProfileActionJPanel" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "GenericProfileActionJPanel"))))))
(fn GenericProfileActionsJPanel.getGenericProfileActions [self]
  self.genericProfileActions)
(java_overload GenericProfileActionsJPanel "getGenericProfileActions" 0)
(fn GenericProfileActionsJPanel.setGenericProfileActions [self genericProfileActions]
  (set self.genericProfileActions genericProfileActions))
(do
  (java_overload GenericProfileActionsJPanel "setGenericProfileActions" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "GenericProfileActions"))))))
(fn GenericProfileActionsJPanel.newActionJButtonActionPerformed [self evt]
  (self.newProfileActionJDialog:setVisible true)
  (values))
(do
  (java_overload GenericProfileActionsJPanel "newActionJButtonActionPerformed" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "ActionEvent"))))))
GenericProfileActionsJPanel

