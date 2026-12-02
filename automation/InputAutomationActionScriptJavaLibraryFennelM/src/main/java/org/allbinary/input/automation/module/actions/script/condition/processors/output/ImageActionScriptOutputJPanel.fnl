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
;; package org.allbinary.input.automation.module.actions.script.condition.processors.output
(var jf_ret_1 false)
(var jf_val_1 nil)
(var jf_pack_1 nil)
(var ImageActionScriptOutputJPanel {})
(tset package.loaded "org.allbinary.input.automation.module.actions.script.condition.processors.output.ImageActionScriptOutputJPanel" ImageActionScriptOutputJPanel)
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
(var DefaultListModel (java_lazy "javax.swing.DefaultListModel"))
(var InputImageType (java_lazy "org.allbinary.input.media.image.InputImageType"))
(var LogUtil (java_lazy "org.allbinary.logic.communication.log.LogUtil"))
(var CommonStrings (java_lazy "org.allbinary.string.CommonStrings"))
(var Dimension (java_lazy "java.awt.Dimension"))
(var Insets (java_lazy "java.awt.Insets"))
(var ActionEvent (java_lazy "java.awt.event.ActionEvent"))
(var ActionListener (java_lazy "java.awt.event.ActionListener"))
(var AbstractListModel (java_lazy "javax.swing.AbstractListModel"))
(var BorderFactory (java_lazy "javax.swing.BorderFactory"))
(var GroupLayout (java_lazy "javax.swing.GroupLayout"))
(var JButton (java_lazy "javax.swing.JButton"))
(var JCheckBox (java_lazy "javax.swing.JCheckBox"))
(var JDialog (java_lazy "javax.swing.JDialog"))
(var JLabel (java_lazy "javax.swing.JLabel"))
(var JList (java_lazy "javax.swing.JList"))
(var JPanel (java_lazy "javax.swing.JPanel"))
(var JScrollPane (java_lazy "javax.swing.JScrollPane"))
(var LayoutStyle (java_lazy "javax.swing.LayoutStyle"))
(var ImageActionScriptOutputInterface (java_lazy "org.allbinary.input.automation.module.actions.script.condition.processors.output.ImageActionScriptOutputInterface"))
(var ImageTypes (java_lazy "org.allbinary.input.automation.module.actions.script.condition.processors.output.ImageTypes"))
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
(set ImageActionScriptOutputJPanel.__index ImageActionScriptOutputJPanel)
(set ImageActionScriptOutputJPanel.className "ImageActionScriptOutputJPanel")
(set ImageActionScriptOutputJPanel.javaClassName "org.allbinary.input.automation.module.actions.script.condition.processors.output.ImageActionScriptOutputJPanel")
(setmetatable ImageActionScriptOutputJPanel {"__index" JPanel})
(fn ImageActionScriptOutputJPanel._init_fields [self]
  (set self.logUtil (LogUtil.getInstance))
  (set self.commonStrings (CommonStrings.getInstance))
  (if (= self.capturedImageActionScriptOutputInterface nil)
    (do
      (set self.capturedImageActionScriptOutputInterface nil)))
  (if (= self.capturedImageActionJButton nil)
    (do
      (set self.capturedImageActionJButton nil)))
  (if (= self.capturedImageActionJDialog nil)
    (do
      (set self.capturedImageActionJDialog nil)))
  (if (= self.displayJCheckBox nil)
    (do
      (set self.displayJCheckBox nil)))
  (if (= self.itemTypesJList nil)
    (do
      (set self.itemTypesJList nil)))
  (if (= self.jLabel1 nil)
    (do
      (set self.jLabel1 nil)))
  (if (= self.jScrollPane1 nil)
    (do
      (set self.jScrollPane1 nil)))
  (if (= self.okJButton nil)
    (do
      (set self.okJButton nil)))
  (if (= self.saveJCheckBox nil)
    (do
      (set self.saveJCheckBox nil)))
  (if (= self.titleJLabel nil)
    (do
      (set self.titleJLabel nil))))
(fn ImageActionScriptOutputJPanel._jinit [self capturedImageActionScriptOutputInterface]
  (java_super_init JPanel self)
  (ImageActionScriptOutputJPanel._init_fields self)
  (self.logUtil:putF self.commonStrings.START self self.commonStrings.CONSTRUCTOR)
  (self:initComponents)
  (set self.capturedImageActionScriptOutputInterface capturedImageActionScriptOutputInterface)
  (: self "set")
  self)
(fn ImageActionScriptOutputJPanel.new [...]
  (var self (setmetatable {} ImageActionScriptOutputJPanel))
  (ImageActionScriptOutputJPanel._jinit self ...)
  self)
(tset ImageActionScriptOutputJPanel "set" (fn [self]
  (self:setImageTypeJlistModel)
  (var imageTypes (self.capturedImageActionScriptOutputInterface:getImageTypes))
  (var vector (imageTypes:getVector))
  (var selectedArray (java_typed_array "I" (java_new_array 0 (vector:size))))
  (var size (vector:size))
  (for [index 0 (- size 1)]
    (var index index)
    (var imageType (vector:get index))
    (tset selectedArray (+ ((fn []
      (var value index)
      (set index (+ value 1))
      value)) 1) (imageType:getIndex)))
  (self.itemTypesJList:setSelectedIndices selectedArray)
  (if (self.capturedImageActionScriptOutputInterface:isSaved)
    (do
      (self.saveJCheckBox:setSelected true)))
  (if (self.capturedImageActionScriptOutputInterface:isSaved)
    (do
      (self.displayJCheckBox:setSelected true)))
  (self.capturedImageActionScriptOutputInterface:log)
  (values)))
(java_overload ImageActionScriptOutputJPanel "set" 0)
(fn ImageActionScriptOutputJPanel.update [self]
  (var anyType (self.itemTypesJList:getSelectedValues))
  (var imageTypes (ImageTypes.valueOf anyType))
  (self.capturedImageActionScriptOutputInterface:setImageTypes imageTypes)
  (if (self.saveJCheckBox:isSelected)
    (do
      (self.capturedImageActionScriptOutputInterface:setSaved true))
    (do
      (self.capturedImageActionScriptOutputInterface:setSaved false)))
  (if (self.displayJCheckBox:isSelected)
    (do
      (self.capturedImageActionScriptOutputInterface:setDisplay true))
    (do
      (self.capturedImageActionScriptOutputInterface:setDisplay false)))
  (self.capturedImageActionScriptOutputInterface:log)
  (values))
(java_overload ImageActionScriptOutputJPanel "update" 0)
(fn ImageActionScriptOutputJPanel.setImageTypeJlistModel [self]
  (var defaultListModel (DefaultListModel.new))
  (var vector (InputImageType.getAllAsVector))
  (var size (vector:size))
  (for [index 0 (- size 1)]
    (var imageType (vector:get index))
    (defaultListModel:addElement (imageType:getName)))
  (self.itemTypesJList:setModel defaultListModel)
  (values))
(java_overload ImageActionScriptOutputJPanel "setImageTypeJlistModel" 0)
(fn ImageActionScriptOutputJPanel.getCapturedImageActionJDialog [self]
  self.capturedImageActionJDialog)
(java_overload ImageActionScriptOutputJPanel "getCapturedImageActionJDialog" 0)
(fn ImageActionScriptOutputJPanel.setCapturedImageActionJDialog [self capturedImageActionJDialog]
  (set self.capturedImageActionJDialog capturedImageActionJDialog))
(do
  (java_overload ImageActionScriptOutputJPanel "setCapturedImageActionJDialog" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "JDialog"))))))
(fn ImageActionScriptOutputJPanel.initComponents [self]
  (set self.capturedImageActionJDialog (JDialog.new))
  (set self.titleJLabel (JLabel.new))
  (set self.okJButton (JButton.new))
  (set self.saveJCheckBox (JCheckBox.new))
  (set self.displayJCheckBox (JCheckBox.new))
  (set self.jScrollPane1 (JScrollPane.new))
  (set self.itemTypesJList (JList.new))
  (set self.capturedImageActionJButton (JButton.new))
  (set self.jLabel1 (JLabel.new))
  (self.capturedImageActionJDialog:setMinimumSize (Dimension.new 250 250))
  (self.titleJLabel:setText "Image Output Options")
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
  (self.saveJCheckBox:setText "Save To File")
  (self.saveJCheckBox:setBorder (BorderFactory.createEmptyBorder 0 0 0 0))
  (self.saveJCheckBox:setMargin (Insets.new 0 0 0 0))
  (self.displayJCheckBox:setText "Display")
  (self.displayJCheckBox:setBorder (BorderFactory.createEmptyBorder 0 0 0 0))
  (self.displayJCheckBox:setMargin (Insets.new 0 0 0 0))
  (self.displayJCheckBox:addActionListener ((fn []
      (var java_outer_self self)
      (var o (or (and ActionListener.new (ActionListener.new)) (setmetatable {} {"__index" ActionListener})))
      (fn o.actionPerformed [self evt]
        (: (or (and self.displayJCheckBoxActionPerformed self) java_outer_self) "displayJCheckBoxActionPerformed" evt)
        (values))
      (java_overload o "actionPerformed" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "ActionEvent")))))
      o)))
  (self.itemTypesJList:setModel ((fn []
      (var o (or (and AbstractListModel.new (AbstractListModel.new)) (setmetatable {} {"__index" AbstractListModel})))
      (set self.strings ["Item 1" "Item 2" "Item 3" "Item 4" "Item 5"])
      (fn o.getSize [self]
        (or self.strings.n (length self.strings)))
      (java_overload o "getSize" 0)
      (fn o.getElementAt [self i]
        (. self.strings (+ i 1)))
      (java_overload o "getElementAt" 1 (fn [java_a1]
      (and true (= (type java_a1) "number"))))
      o)))
  (self.jScrollPane1:setViewportView self.itemTypesJList)
  (var capturedImageActionJDialogLayout (GroupLayout.new (self.capturedImageActionJDialog:getContentPane)))
  (: (self.capturedImageActionJDialog:getContentPane) "setLayout" capturedImageActionJDialogLayout)
  (capturedImageActionJDialogLayout:setHorizontalGroup (: (capturedImageActionJDialogLayout:createParallelGroup GroupLayout.Alignment.LEADING) "addGroup" (: (: (capturedImageActionJDialogLayout:createSequentialGroup) "addGroup" (: (: (: (capturedImageActionJDialogLayout:createParallelGroup GroupLayout.Alignment.LEADING) "addGroup" (: (: (capturedImageActionJDialogLayout:createSequentialGroup) "addGap" 61 61 61) "addComponent" self.titleJLabel)) "addGroup" (: (: (capturedImageActionJDialogLayout:createSequentialGroup) "addContainerGap") "addGroup" (: (: (capturedImageActionJDialogLayout:createParallelGroup GroupLayout.Alignment.LEADING) "addGroup" (: (: (capturedImageActionJDialogLayout:createParallelGroup GroupLayout.Alignment.LEADING) "addComponent" self.displayJCheckBox) "addComponent" self.saveJCheckBox GroupLayout.Alignment.TRAILING)) "addGroup" (: (: (capturedImageActionJDialogLayout:createSequentialGroup) "addGap" 84 84 84) "addComponent" self.okJButton)))) "addGroup" (: (: (capturedImageActionJDialogLayout:createSequentialGroup) "addContainerGap") "addComponent" self.jScrollPane1 GroupLayout.DEFAULT_SIZE 216 (. (require "java.lang.Short") "MAX_VALUE")))) "addContainerGap")))
  (capturedImageActionJDialogLayout:setVerticalGroup (: (capturedImageActionJDialogLayout:createParallelGroup GroupLayout.Alignment.LEADING) "addGroup" (: (: (: (: (: (: (: (: (: (: (capturedImageActionJDialogLayout:createSequentialGroup) "addComponent" self.titleJLabel) "addGap" 5 5 5) "addComponent" self.jScrollPane1 GroupLayout.DEFAULT_SIZE 105 (. (require "java.lang.Short") "MAX_VALUE")) "addPreferredGap" LayoutStyle.ComponentPlacement.RELATED) "addComponent" self.saveJCheckBox) "addPreferredGap" LayoutStyle.ComponentPlacement.RELATED) "addComponent" self.displayJCheckBox) "addGap" 9 9 9) "addComponent" self.okJButton) "addContainerGap")))
  (self:setMinimumSize (Dimension.new 100 0))
  (self.capturedImageActionJButton:setText "Edit")
  (self.capturedImageActionJButton:addActionListener ((fn []
      (var java_outer_self self)
      (var o (or (and ActionListener.new (ActionListener.new)) (setmetatable {} {"__index" ActionListener})))
      (fn o.actionPerformed [self evt]
        (: (or (and self.capturedImageActionJButtonActionPerformed self) java_outer_self) "capturedImageActionJButtonActionPerformed" evt)
        (values))
      (java_overload o "actionPerformed" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "ActionEvent")))))
      o)))
  (self.jLabel1:setText "Capture Image:")
  (var layout (GroupLayout.new self))
  (self:setLayout layout)
  (layout:setHorizontalGroup (: (layout:createParallelGroup GroupLayout.Alignment.LEADING) "addGroup" (: (: (: (layout:createSequentialGroup) "addComponent" self.jLabel1) "addPreferredGap" LayoutStyle.ComponentPlacement.RELATED GroupLayout.DEFAULT_SIZE (. (require "java.lang.Short") "MAX_VALUE")) "addComponent" self.capturedImageActionJButton)))
  (layout:setVerticalGroup (: (layout:createParallelGroup GroupLayout.Alignment.LEADING) "addGroup" (: (: (layout:createParallelGroup GroupLayout.Alignment.BASELINE) "addComponent" self.jLabel1) "addComponent" self.capturedImageActionJButton)))
  (values))
(java_overload ImageActionScriptOutputJPanel "initComponents" 0)
(fn ImageActionScriptOutputJPanel.displayJCheckBoxActionPerformed [self evt] nil)
(do
  (java_overload ImageActionScriptOutputJPanel "displayJCheckBoxActionPerformed" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "ActionEvent"))))))
(fn ImageActionScriptOutputJPanel.okJButtonActionPerformed [self evt]
  (self:update)
  (: (self:getCapturedImageActionJDialog) "setVisible" false)
  (values))
(do
  (java_overload ImageActionScriptOutputJPanel "okJButtonActionPerformed" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "ActionEvent"))))))
(fn ImageActionScriptOutputJPanel.capturedImageActionJButtonActionPerformed [self evt]
  (: (self:getCapturedImageActionJDialog) "setVisible" true)
  (values))
(do
  (java_overload ImageActionScriptOutputJPanel "capturedImageActionJButtonActionPerformed" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "ActionEvent"))))))
ImageActionScriptOutputJPanel

