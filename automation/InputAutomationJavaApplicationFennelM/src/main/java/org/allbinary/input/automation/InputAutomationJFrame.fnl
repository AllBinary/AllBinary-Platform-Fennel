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
;; package org.allbinary.input.automation
(var jf_ret_1 false)
(var jf_val_1 nil)
(var jf_pack_1 nil)
(var InputAutomationJFrame {})
(tset package.loaded "org.allbinary.input.automation.InputAutomationJFrame" InputAutomationJFrame)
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
(var ARunnable (java_lazy "org.allbinary.thread.ARunnable"))
(var URI (java_lazy "java.net.URI"))
(var URL (java_lazy "java.net.URL"))
(var Desktop (java_lazy "java.awt.Desktop"))
(var List (java_lazy "java.util.List"))
(var ImageIcon (java_lazy "javax.swing.ImageIcon"))
(var JDialog (java_lazy "javax.swing.JDialog"))
(var HelpSet (java_lazy "javax.help.HelpSet"))
(var HelpSetEvent (java_lazy "javax.help.event.HelpSetEvent"))
(var HelpSetListener (java_lazy "javax.help.event.HelpSetListener"))
(var InputAutomationBundleActivatorListenerInterface (java_lazy "bundle.input.automation.InputAutomationBundleActivatorListenerInterface"))
(var InputAutomationConfigurationModuleChangeListener (java_lazy "bundle.input.automation.module.configuration.InputAutomationConfigurationModuleChangeListener"))
(var InputAutomationRobotChangeListener (java_lazy "bundle.input.automation.robot.InputAutomationRobotChangeListener"))
(var AppUrlGlobals (java_lazy "org.allbinary.globals.AppUrlGlobals"))
(var URLGLOBALS (java_lazy "org.allbinary.globals.URLGLOBALS"))
(var BasicTextJDialog (java_lazy "org.allbinary.gui.dialog.BasicTextJDialog"))
(var JListSwingWorker (java_lazy "org.allbinary.gui.swing.workers.JListSwingWorker"))
(var InputAutomationConfiguration (java_lazy "org.allbinary.input.automation.configuration.InputAutomationConfiguration"))
(var InputAutomationConfigurationFactory (java_lazy "org.allbinary.input.automation.configuration.InputAutomationConfigurationFactory"))
(var InputAutomationConfigurationModuleChangeEvent (java_lazy "org.allbinary.input.automation.configuration.InputAutomationConfigurationModuleChangeEvent"))
(var InputAutomationModuleFactoryFactory (java_lazy "org.allbinary.input.automation.module.InputAutomationModuleFactoryFactory"))
(var InputAutomationModuleFactoryInterface (java_lazy "org.allbinary.input.automation.module.InputAutomationModuleFactoryInterface"))
(var InputAutomationModuleConfiguration (java_lazy "org.allbinary.input.automation.module.configuration.InputAutomationModuleConfiguration"))
(var InputAutomationModuleConfigurations (java_lazy "org.allbinary.input.automation.module.configuration.InputAutomationModuleConfigurations"))
(var DesktopBundle (java_lazy "org.allbinary.input.automation.osgi.DesktopBundle"))
(var InputRobotFactory (java_lazy "org.allbinary.input.automation.robot.InputRobotFactory"))
(var InputAutomationRobotChangeEvent (java_lazy "org.allbinary.input.automation.robot.osgi.InputAutomationRobotChangeEvent"))
(var LogUtil (java_lazy "org.allbinary.logic.communication.log.LogUtil"))
(var LogConfigTypeFactory (java_lazy "org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory"))
(var JavaHelpUtil (java_lazy "org.allbinary.logic.java.help.JavaHelpUtil"))
(var WebappClassLoaderInfo (java_lazy "org.allbinary.logic.system.loader.WebappClassLoaderInfo"))
(var InputAutomationClientInformationFactory (java_lazy "org.allbinary.logic.system.security.licensing.InputAutomationClientInformationFactory"))
(var CommonStrings (java_lazy "org.allbinary.string.CommonStrings"))
(var RunnableInterface (java_lazy "org.allbinary.thread.RunnableInterface"))
(var Dimension (java_lazy "java.awt.Dimension"))
(var EventQueue (java_lazy "java.awt.EventQueue"))
(var ActionEvent (java_lazy "java.awt.event.ActionEvent"))
(var ActionListener (java_lazy "java.awt.event.ActionListener"))
(var FocusAdapter (java_lazy "java.awt.event.FocusAdapter"))
(var FocusEvent (java_lazy "java.awt.event.FocusEvent"))
(var WindowEvent (java_lazy "java.awt.event.WindowEvent"))
(var WindowFocusListener (java_lazy "java.awt.event.WindowFocusListener"))
(var GroupLayout (java_lazy "javax.swing.GroupLayout"))
(var JCheckBoxMenuItem (java_lazy "javax.swing.JCheckBoxMenuItem"))
(var JFrame (java_lazy "javax.swing.JFrame"))
(var JLabel (java_lazy "javax.swing.JLabel"))
(var JList (java_lazy "javax.swing.JList"))
(var JMenu (java_lazy "javax.swing.JMenu"))
(var JMenuBar (java_lazy "javax.swing.JMenuBar"))
(var JMenuItem (java_lazy "javax.swing.JMenuItem"))
(var JPanel (java_lazy "javax.swing.JPanel"))
(var JScrollPane (java_lazy "javax.swing.JScrollPane"))
(var JTabbedPane (java_lazy "javax.swing.JTabbedPane"))
(var WindowConstants (java_lazy "javax.swing.WindowConstants"))
(var ListSelectionEvent (java_lazy "javax.swing.event.ListSelectionEvent"))
(var ListSelectionListener (java_lazy "javax.swing.event.ListSelectionListener"))
(fn java_exception [className message cause]
  (var message message)
  (var cause cause)
  (if (and (= cause nil) (= (type message) "table"))
    (do
      (set cause message)
      (set message (tostring message))))
  (var exception {"className" className "message" message "cause" cause})
  (fn exception.getMessage [self]
    self.message)
  (fn exception.getCause [self]
    self.cause)
  (fn exception.printStackTrace [self]
    (print (debug.traceback (tostring self)))
    (values))
  (setmetatable exception {"__tostring" (fn [self]
      (if (not= self.message nil)
        (do
          (tostring self.message))
        (do
          self.className)))}))
(fn java_is_interface [interface name depth]
  (var jf_ret_11 false)
  (var jf_val_11 nil)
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
              (each [_ each_jf (pairs (interfaces)) &until jf_ret_11]
                (if (java_is_interface each_jf name (+ depth 1))
                  (do
                    (set jf_ret_11 true) (set jf_val_11 true))))))
          (if jf_ret_11 jf_val_11
            (do
            (var parent (getmetatable interface))
            (and (and (not= parent nil) (not= parent.__index interface)) (java_is_interface parent.__index name (+ depth 1))))))))))
(fn java_class_matches [class name]
  (var jf_ret_13 false)
  (var jf_val_13 nil)
  (var class class)
  (while (and (not jf_ret_13) (= (type class) "table"))
    (set class (java_real class))
    (if (= (rawget class "className") name)
      (do
        (set jf_ret_13 true) (set jf_val_13 true)))
    (when (not jf_ret_13)
      (var implements (rawget class "java_implements"))
      (if (and (not= implements nil) (string.find implements (.. " " (.. name " ")) 1 true))
        (do
          (set jf_ret_13 true) (set jf_val_13 true)))
      (when (not jf_ret_13)
        (var interfaces (rawget class "java_interfaces"))
        (if (not= interfaces nil)
          (do
            (each [_ each_jf (pairs (interfaces)) &until jf_ret_13]
              (if (java_is_interface each_jf name 0)
                (do
                  (set jf_ret_13 true) (set jf_val_13 true))))))
        (when (not jf_ret_13)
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
  (if jf_ret_13 jf_val_13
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
(set InputAutomationJFrame.__index InputAutomationJFrame)
(set InputAutomationJFrame.className "InputAutomationJFrame")
(set InputAutomationJFrame.javaClassName "org.allbinary.input.automation.InputAutomationJFrame")
(setmetatable InputAutomationJFrame {"__index" JFrame})
(set InputAutomationJFrame.java_implements " InputAutomationConfigurationModuleChangeListener InputAutomationRobotChangeListener HelpSetListener ")
(do
  (set InputAutomationJFrame.java_interfaces (fn []
      [InputAutomationConfigurationModuleChangeListener InputAutomationRobotChangeListener HelpSetListener])))
(fn InputAutomationJFrame._init_fields [self]
  (set self.logUtil (LogUtil.getInstance))
  (set self.commonStrings (CommonStrings.getInstance))
  (set self.inputAutomationModuleConfigurations (InputAutomationModuleConfigurations.new))
  (if (= self.inputAutomationModuleFactory nil)
    (do
      (set self.inputAutomationModuleFactory nil)))
  (if (= self.inputAutomationModuleInterface nil)
    (do
      (set self.inputAutomationModuleInterface nil)))
  (if (= self.runnableInterface nil)
    (do
      (set self.runnableInterface nil)))
  (if (= self.thread nil)
    (do
      (set self.thread nil)))
  (if (= self.helpSet nil)
    (do
      (set self.helpSet nil)))
  (set self.uri (URI.new "http://geocities.com/allbinary/"))
  (if (= self.aboutJMenuItem nil)
    (do
      (set self.aboutJMenuItem nil)))
  (if (= self.automationModuleConfigurationJPanel nil)
    (do
      (set self.automationModuleConfigurationJPanel nil)))
  (if (= self.gameRobotJTabbedPane nil)
    (do
      (set self.gameRobotJTabbedPane nil)))
  (if (= self.helpJMenuItem nil)
    (do
      (set self.helpJMenuItem nil)))
  (if (= self.inputAutomationModuleJList nil)
    (do
      (set self.inputAutomationModuleJList nil)))
  (if (= self.inputAutomationModuleJPanel nil)
    (do
      (set self.inputAutomationModuleJPanel nil)))
  (if (= self.jScrollPane1 nil)
    (do
      (set self.jScrollPane1 nil)))
  (if (= self.mainJMenuBar nil)
    (do
      (set self.mainJMenuBar nil)))
  (if (= self.modulesJMenuItem nil)
    (do
      (set self.modulesJMenuItem nil)))
  (if (= self.noModuleSelectedJDialog nil)
    (do
      (set self.noModuleSelectedJDialog nil)))
  (if (= self.noModuleSelectedJLabel nil)
    (do
      (set self.noModuleSelectedJLabel nil)))
  (if (= self.optionsJMenu nil)
    (do
      (set self.optionsJMenu nil)))
  (if (= self.processingJMenu nil)
    (do
      (set self.processingJMenu nil)))
  (if (= self.startJMenuItem nil)
    (do
      (set self.startJMenuItem nil)))
  (if (= self.stopJMenuItem nil)
    (do
      (set self.stopJMenuItem nil)))
  (if (= self.stopOnFocusJCheckBoxMenuItem nil)
    (do
      (set self.stopOnFocusJCheckBoxMenuItem nil)))
  (if (= self.subscriptionJMenuItem nil)
    (do
      (set self.subscriptionJMenuItem nil)))
  (if (= self.toolsJMenu nil)
    (do
      (set self.toolsJMenu nil)))
  (if (= self.updatesJMenuItem nil)
    (do
      (set self.updatesJMenuItem nil))))
(fn InputAutomationJFrame._jinit [self]
  (java_super_init JFrame self)
  (InputAutomationJFrame._init_fields self)
  (self:initComponents)
  (var url ((. (require "java.lang.ClassLoader") "classResource") (getmetatable self) "/help/Help.hs" false))
  (self.logUtil:putF (.. ((. (require "allbinary_java") "to_string") "URL: ") ((. (require "allbinary_java") "to_string") url)) self self.commonStrings.CONSTRUCTOR)
  (set self.helpSet (: (JavaHelpUtil.getInstance) "getHelpSet" url))
  (set url ((. (require "java.lang.ClassLoader") "classResource") (getmetatable self) "/resources/allbinaryicon8bit.jpg" false))
  (var imageIcon (ImageIcon.new url))
  (self:setIconImage (imageIcon:getImage))
  (self:init)
  self)
(fn InputAutomationJFrame.new [...]
  (var self (setmetatable {} InputAutomationJFrame))
  (InputAutomationJFrame._jinit self ...)
  self)
(fn InputAutomationJFrame.helpSetAdded [self helpSetEvent]
  (self.helpSet:add (helpSetEvent:getHelpSet))
  (values))
(do
  (java_overload InputAutomationJFrame "helpSetAdded" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "HelpSetEvent"))))))
(fn InputAutomationJFrame.helpSetRemoved [self helpSetEvent]
  (self.helpSet:remove (helpSetEvent:getHelpSet))
  (values))
(do
  (java_overload InputAutomationJFrame "helpSetRemoved" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "HelpSetEvent"))))))
(fn InputAutomationJFrame.init [self]
  (var inputAutomationConfigurationFactory (InputAutomationConfigurationFactory.getInstance))
  (inputAutomationConfigurationFactory:init (InputAutomationClientInformationFactory.getInstance))
  (var inputAutomationModuleConfigurationList (inputAutomationConfigurationFactory.inputAutomationConfiguration:getInputAutomationModuleConfigurationList))
  (if (rawequal inputAutomationModuleConfigurationList nil)
    nil
    (do
      (set self.inputAutomationModuleConfigurations (InputAutomationModuleConfigurations.new inputAutomationModuleConfigurationList))))
  (set self.inputAutomationModuleFactory (InputAutomationModuleFactoryFactory.new self.inputAutomationModuleConfigurations self))
  (: (pick-values 1 (JListSwingWorker.new self.inputAutomationModuleJList (self.inputAutomationModuleFactory:getListModel))) "execute")
  (self.gameRobotJTabbedPane:setEnabledAt 1 false)
  (self.gameRobotJTabbedPane:setSelectedIndex 0)
  (values))
(java_overload InputAutomationJFrame "init" 0)
(fn InputAutomationJFrame.initComponents [self]
  (set self.noModuleSelectedJDialog (JDialog.new))
  (set self.noModuleSelectedJLabel (JLabel.new))
  (set self.gameRobotJTabbedPane (JTabbedPane.new))
  (set self.inputAutomationModuleJPanel (JPanel.new))
  (set self.jScrollPane1 (JScrollPane.new))
  (set self.inputAutomationModuleJList (JList.new))
  (set self.automationModuleConfigurationJPanel (JPanel.new))
  (set self.mainJMenuBar (JMenuBar.new))
  (set self.processingJMenu (JMenu.new))
  (set self.startJMenuItem (JMenuItem.new))
  (set self.stopJMenuItem (JMenuItem.new))
  (set self.optionsJMenu (JMenu.new))
  (set self.stopOnFocusJCheckBoxMenuItem (JCheckBoxMenuItem.new))
  (set self.toolsJMenu (JMenu.new))
  (set self.helpJMenuItem (JMenuItem.new))
  (set self.updatesJMenuItem (JMenuItem.new))
  (set self.subscriptionJMenuItem (JMenuItem.new))
  (set self.modulesJMenuItem (JMenuItem.new))
  (set self.aboutJMenuItem (JMenuItem.new))
  (self.noModuleSelectedJDialog:setMinimumSize (Dimension.new 200 100))
  (self.noModuleSelectedJLabel:setText "Please Select A Module")
  (var noModuleSelectedJDialogLayout (GroupLayout.new (self.noModuleSelectedJDialog:getContentPane)))
  (: (self.noModuleSelectedJDialog:getContentPane) "setLayout" noModuleSelectedJDialogLayout)
  (noModuleSelectedJDialogLayout:setHorizontalGroup (: (noModuleSelectedJDialogLayout:createParallelGroup GroupLayout.Alignment.LEADING) "addGroup" (: (: (: (noModuleSelectedJDialogLayout:createSequentialGroup) "addContainerGap") "addComponent" self.noModuleSelectedJLabel) "addContainerGap" GroupLayout.DEFAULT_SIZE (. (require "java.lang.Short") "MAX_VALUE"))))
  (noModuleSelectedJDialogLayout:setVerticalGroup (: (noModuleSelectedJDialogLayout:createParallelGroup GroupLayout.Alignment.LEADING) "addComponent" self.noModuleSelectedJLabel GroupLayout.Alignment.TRAILING GroupLayout.DEFAULT_SIZE 48 (. (require "java.lang.Short") "MAX_VALUE")))
  (self:setDefaultCloseOperation WindowConstants.EXIT_ON_CLOSE)
  (self:setMinimumSize (Dimension.new 325 215))
  (self:setResizable false)
  (self:addWindowFocusListener ((fn []
      (var java_outer_self self)
      (var o (or (and WindowFocusListener.new (WindowFocusListener.new)) (setmetatable {} {"__index" WindowFocusListener})))
      (fn o.windowGainedFocus [self evt]
        (: (or (and self.formWindowGainedFocus self) java_outer_self) "formWindowGainedFocus" evt)
        (values))
      (java_overload o "windowGainedFocus" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "WindowEvent")))))
      (fn o.windowLostFocus [self evt]
        (: (or (and self.formWindowLostFocus self) java_outer_self) "formWindowLostFocus" evt)
        (values))
      (java_overload o "windowLostFocus" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "WindowEvent")))))
      o)))
  (self:addFocusListener ((fn []
      (var java_outer_self self)
      (var o (or (and FocusAdapter.new (FocusAdapter.new)) (setmetatable {} {"__index" FocusAdapter})))
      (fn o.focusGained [self evt]
        (: (or (and self.formFocusGained self) java_outer_self) "formFocusGained" evt)
        (values))
      (java_overload o "focusGained" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "FocusEvent")))))
      (fn o.focusLost [self evt]
        (: (or (and self.formFocusLost self) java_outer_self) "formFocusLost" evt)
        (values))
      (java_overload o "focusLost" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "FocusEvent")))))
      o)))
  (self.gameRobotJTabbedPane:setMinimumSize (Dimension.new 320 200))
  (self.inputAutomationModuleJList:setMinimumSize (Dimension.new 200 0))
  (self.inputAutomationModuleJList:addListSelectionListener ((fn []
      (var java_outer_self self)
      (var o (or (and ListSelectionListener.new (ListSelectionListener.new)) (setmetatable {} {"__index" ListSelectionListener})))
      (fn o.valueChanged [self evt]
        (: (or (and self.inputAutomationModuleJListValueChanged self) java_outer_self) "inputAutomationModuleJListValueChanged" evt)
        (values))
      (java_overload o "valueChanged" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "ListSelectionEvent")))))
      o)))
  (self.jScrollPane1:setViewportView self.inputAutomationModuleJList)
  (var inputAutomationModuleJPanelLayout (GroupLayout.new self.inputAutomationModuleJPanel))
  (self.inputAutomationModuleJPanel:setLayout inputAutomationModuleJPanelLayout)
  (inputAutomationModuleJPanelLayout:setHorizontalGroup (: (inputAutomationModuleJPanelLayout:createParallelGroup GroupLayout.Alignment.LEADING) "addGroup" (: (: (inputAutomationModuleJPanelLayout:createSequentialGroup) "addComponent" self.jScrollPane1 GroupLayout.PREFERRED_SIZE 199 GroupLayout.PREFERRED_SIZE) "addContainerGap" 367 (. (require "java.lang.Short") "MAX_VALUE"))))
  (inputAutomationModuleJPanelLayout:setVerticalGroup (: (inputAutomationModuleJPanelLayout:createParallelGroup GroupLayout.Alignment.LEADING) "addGroup" (: (: (inputAutomationModuleJPanelLayout:createSequentialGroup) "addComponent" self.jScrollPane1 GroupLayout.PREFERRED_SIZE 330 GroupLayout.PREFERRED_SIZE) "addContainerGap" GroupLayout.DEFAULT_SIZE (. (require "java.lang.Short") "MAX_VALUE"))))
  (self.gameRobotJTabbedPane:addTab "Modules" self.inputAutomationModuleJPanel)
  (var automationModuleConfigurationJPanelLayout (GroupLayout.new self.automationModuleConfigurationJPanel))
  (self.automationModuleConfigurationJPanel:setLayout automationModuleConfigurationJPanelLayout)
  (automationModuleConfigurationJPanelLayout:setHorizontalGroup (: (automationModuleConfigurationJPanelLayout:createParallelGroup GroupLayout.Alignment.LEADING) "addGap" 0 566 (. (require "java.lang.Short") "MAX_VALUE")))
  (automationModuleConfigurationJPanelLayout:setVerticalGroup (: (automationModuleConfigurationJPanelLayout:createParallelGroup GroupLayout.Alignment.LEADING) "addGap" 0 334 (. (require "java.lang.Short") "MAX_VALUE")))
  (self.gameRobotJTabbedPane:addTab "Configuration" self.automationModuleConfigurationJPanel)
  (self.processingJMenu:setText "Processing")
  (self.processingJMenu:setToolTipText "Set module processing state")
  (self.startJMenuItem:setText self.commonStrings.START)
  (self.startJMenuItem:addActionListener ((fn []
      (var java_outer_self self)
      (var o (or (and ActionListener.new (ActionListener.new)) (setmetatable {} {"__index" ActionListener})))
      (fn o.actionPerformed [self evt]
        (: (or (and self.startJMenuItemActionPerformed self) java_outer_self) "startJMenuItemActionPerformed" evt)
        (values))
      (java_overload o "actionPerformed" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "ActionEvent")))))
      o)))
  (self.processingJMenu:add self.startJMenuItem)
  (self.stopJMenuItem:setText "Stop")
  (self.stopJMenuItem:addActionListener ((fn []
      (var java_outer_self self)
      (var o (or (and ActionListener.new (ActionListener.new)) (setmetatable {} {"__index" ActionListener})))
      (fn o.actionPerformed [self evt]
        (: (or (and self.stopJMenuItemActionPerformed self) java_outer_self) "stopJMenuItemActionPerformed" evt)
        (values))
      (java_overload o "actionPerformed" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "ActionEvent")))))
      o)))
  (self.processingJMenu:add self.stopJMenuItem)
  (self.mainJMenuBar:add self.processingJMenu)
  (self.optionsJMenu:setText "Options")
  (self.optionsJMenu:addActionListener ((fn []
      (var java_outer_self self)
      (var o (or (and ActionListener.new (ActionListener.new)) (setmetatable {} {"__index" ActionListener})))
      (fn o.actionPerformed [self evt]
        (: (or (and self.optionsJMenuActionPerformed self) java_outer_self) "optionsJMenuActionPerformed" evt)
        (values))
      (java_overload o "actionPerformed" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "ActionEvent")))))
      o)))
  (self.stopOnFocusJCheckBoxMenuItem:setSelected true)
  (self.stopOnFocusJCheckBoxMenuItem:setEnabled false)
  (self.stopOnFocusJCheckBoxMenuItem:setLabel "Stop Module On Focus")
  (self.stopOnFocusJCheckBoxMenuItem:addActionListener ((fn []
      (var java_outer_self self)
      (var o (or (and ActionListener.new (ActionListener.new)) (setmetatable {} {"__index" ActionListener})))
      (fn o.actionPerformed [self evt]
        (: (or (and self.stopOnFocusJCheckBoxMenuItemActionPerformed self) java_outer_self) "stopOnFocusJCheckBoxMenuItemActionPerformed" evt)
        (values))
      (java_overload o "actionPerformed" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "ActionEvent")))))
      o)))
  (self.optionsJMenu:add self.stopOnFocusJCheckBoxMenuItem)
  (self.mainJMenuBar:add self.optionsJMenu)
  (self.toolsJMenu:setText "Help")
  (self.helpJMenuItem:setText "Help")
  (self.helpJMenuItem:addActionListener ((fn []
      (var java_outer_self self)
      (var o (or (and ActionListener.new (ActionListener.new)) (setmetatable {} {"__index" ActionListener})))
      (fn o.actionPerformed [self evt]
        (: (or (and self.helpJMenuItemActionPerformed self) java_outer_self) "helpJMenuItemActionPerformed" evt)
        (values))
      (java_overload o "actionPerformed" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "ActionEvent")))))
      o)))
  (self.toolsJMenu:add self.helpJMenuItem)
  (self.updatesJMenuItem:setText "Updates")
  (self.updatesJMenuItem:addActionListener ((fn []
      (var java_outer_self self)
      (var o (or (and ActionListener.new (ActionListener.new)) (setmetatable {} {"__index" ActionListener})))
      (fn o.actionPerformed [self evt]
        (: (or (and self.updatesJMenuItemActionPerformed self) java_outer_self) "updatesJMenuItemActionPerformed" evt)
        (values))
      (java_overload o "actionPerformed" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "ActionEvent")))))
      o)))
  (self.toolsJMenu:add self.updatesJMenuItem)
  (self.subscriptionJMenuItem:setText "Subscription")
  (self.subscriptionJMenuItem:addActionListener ((fn []
      (var java_outer_self self)
      (var o (or (and ActionListener.new (ActionListener.new)) (setmetatable {} {"__index" ActionListener})))
      (fn o.actionPerformed [self evt]
        (: (or (and self.subscriptionJMenuItemActionPerformed self) java_outer_self) "subscriptionJMenuItemActionPerformed" evt)
        (values))
      (java_overload o "actionPerformed" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "ActionEvent")))))
      o)))
  (self.toolsJMenu:add self.subscriptionJMenuItem)
  (self.modulesJMenuItem:setText "Module Manager")
  (self.modulesJMenuItem:addActionListener ((fn []
      (var java_outer_self self)
      (var o (or (and ActionListener.new (ActionListener.new)) (setmetatable {} {"__index" ActionListener})))
      (fn o.actionPerformed [self evt]
        (: (or (and self.modulesJMenuItemActionPerformed self) java_outer_self) "modulesJMenuItemActionPerformed" evt)
        (values))
      (java_overload o "actionPerformed" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "ActionEvent")))))
      o)))
  (self.toolsJMenu:add self.modulesJMenuItem)
  (self.aboutJMenuItem:setText "About")
  (self.aboutJMenuItem:addActionListener ((fn []
      (var java_outer_self self)
      (var o (or (and ActionListener.new (ActionListener.new)) (setmetatable {} {"__index" ActionListener})))
      (fn o.actionPerformed [self evt]
        (: (or (and self.aboutJMenuItemActionPerformed self) java_outer_self) "aboutJMenuItemActionPerformed" evt)
        (values))
      (java_overload o "actionPerformed" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "ActionEvent")))))
      o)))
  (self.toolsJMenu:add self.aboutJMenuItem)
  (self.mainJMenuBar:add self.toolsJMenu)
  (self:setJMenuBar self.mainJMenuBar)
  (var layout (GroupLayout.new (self:getContentPane)))
  (: (self:getContentPane) "setLayout" layout)
  (layout:setHorizontalGroup (: (layout:createParallelGroup GroupLayout.Alignment.LEADING) "addComponent" self.gameRobotJTabbedPane GroupLayout.Alignment.TRAILING GroupLayout.DEFAULT_SIZE 571 (. (require "java.lang.Short") "MAX_VALUE")))
  (layout:setVerticalGroup (: (layout:createParallelGroup GroupLayout.Alignment.LEADING) "addComponent" self.gameRobotJTabbedPane GroupLayout.Alignment.TRAILING GroupLayout.DEFAULT_SIZE 359 (. (require "java.lang.Short") "MAX_VALUE")))
  (self:pack)
  (values))
(java_overload InputAutomationJFrame "initComponents" 0)
(fn InputAutomationJFrame.subscriptionJMenuItemActionPerformed [self evt]
  (var (try_ok try_error try_value) (pcall (fn []
      (: (Desktop.getDesktop) "browse" self.uri)
      (values))))
  (if (not try_ok)
    (do
      (var e try_error)
      (if (not= (type e) "table")
        (do
          (set e ((. (require "java.lang.RuntimeException") "new") (tostring e)))))
      (self.logUtil:put self.commonStrings.EXCEPTION self "subscriptionJMenuItemActionPerformed" e))))
(do
  (java_overload InputAutomationJFrame "subscriptionJMenuItemActionPerformed" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "ActionEvent"))))))
(fn InputAutomationJFrame.updatesJMenuItemActionPerformed [self evt]
  (var (try_ok try_error try_value) (pcall (fn []
      (: (Desktop.getDesktop) "browse" self.uri)
      (values))))
  (if (not try_ok)
    (do
      (var e try_error)
      (if (not= (type e) "table")
        (do
          (set e ((. (require "java.lang.RuntimeException") "new") (tostring e)))))
      (self.logUtil:put self.commonStrings.EXCEPTION self "updatesJMenuItemActionPerformed" e))))
(do
  (java_overload InputAutomationJFrame "updatesJMenuItemActionPerformed" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "ActionEvent"))))))
(fn InputAutomationJFrame.aboutJMenuItemActionPerformed [self evt]
  (var textJDialog (BasicTextJDialog.new "Copyright (c) 2002-2007 AllBinary"))
  (textJDialog:setVisible true)
  (textJDialog:setLocationRelativeTo self)
  (values))
(do
  (java_overload InputAutomationJFrame "aboutJMenuItemActionPerformed" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "ActionEvent"))))))
(fn InputAutomationJFrame.modulesJMenuItemActionPerformed [self evt]
  (var (try_ok try_error try_value) (pcall (fn []
      (: (DesktopBundle.new) "start")
      (values))))
  (if (not try_ok)
    (do
      (var e try_error)
      (if (not= (type e) "table")
        (do
          (set e ((. (require "java.lang.RuntimeException") "new") (tostring e)))))
      (self.logUtil:put self.commonStrings.EXCEPTION self "modulesJMenuItemActionPerformed" e))))
(do
  (java_overload InputAutomationJFrame "modulesJMenuItemActionPerformed" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "ActionEvent"))))))
(fn InputAutomationJFrame.helpJMenuItemActionPerformed [self evt]
  (: (JavaHelpUtil.getInstance) "show" self.helpSet)
  (values))
(do
  (java_overload InputAutomationJFrame "helpJMenuItemActionPerformed" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "ActionEvent"))))))
(fn InputAutomationJFrame.stopOnFocusJCheckBoxMenuItemActionPerformed [self evt] nil)
(do
  (java_overload InputAutomationJFrame "stopOnFocusJCheckBoxMenuItemActionPerformed" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "ActionEvent"))))))
(fn InputAutomationJFrame.optionsJMenuActionPerformed [self evt] nil)
(do
  (java_overload InputAutomationJFrame "optionsJMenuActionPerformed" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "ActionEvent"))))))
(fn InputAutomationJFrame.formWindowLostFocus [self evt]
  (self.logUtil:putF "Nothing" self "focusLost")
  (values))
(do
  (java_overload InputAutomationJFrame "formWindowLostFocus" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "WindowEvent"))))))
(fn InputAutomationJFrame.formWindowGainedFocus [self evt]
  (if (self.stopOnFocusJCheckBoxMenuItem:isSelected)
    (do
      (self.logUtil:putF "Stopping" self "focusGained")
      (if (not (rawequal self.runnableInterface nil))
        (do
          (self.runnableInterface:setRunning false))))))
(do
  (java_overload InputAutomationJFrame "formWindowGainedFocus" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "WindowEvent"))))))
(fn InputAutomationJFrame.formFocusLost [self evt] nil)
(do
  (java_overload InputAutomationJFrame "formFocusLost" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "FocusEvent"))))))
(fn InputAutomationJFrame.formFocusGained [self evt] nil)
(do
  (java_overload InputAutomationJFrame "formFocusGained" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "FocusEvent"))))))
(fn InputAutomationJFrame.inputAutomationModuleJListValueChanged [self evt]
  (var (try_ok try_error try_value) (pcall (fn []
      (var gameAutomationRobotModuleNameString (self.inputAutomationModuleJList:getSelectedValue))
      (if (not (rawequal gameAutomationRobotModuleNameString nil))
        (do
          (set self.inputAutomationModuleInterface (self.inputAutomationModuleFactory:getInstance gameAutomationRobotModuleNameString))
          (: (self:getAutomationModuleConfigurationJPanel) "removeAll")
          (var layout (: (self:getAutomationModuleConfigurationJPanel) "getLayout"))
          (layout:setHorizontalGroup (: (: (layout:createParallelGroup GroupLayout.Alignment.LEADING) "addGap" 0 395 (. (require "java.lang.Short") "MAX_VALUE")) "addComponent" (self.inputAutomationModuleInterface:getConfigurationJPanel) GroupLayout.PREFERRED_SIZE GroupLayout.DEFAULT_SIZE GroupLayout.PREFERRED_SIZE))
          (layout:setVerticalGroup (: (: (layout:createParallelGroup GroupLayout.Alignment.LEADING) "addGap" 0 256 (. (require "java.lang.Short") "MAX_VALUE")) "addComponent" (self.inputAutomationModuleInterface:getConfigurationJPanel) GroupLayout.PREFERRED_SIZE GroupLayout.DEFAULT_SIZE GroupLayout.PREFERRED_SIZE))
          (self.gameRobotJTabbedPane:setEnabledAt 1 true)
          (self.logUtil:putF (.. ((. (require "allbinary_java") "to_string") (.. ((. (require "allbinary_java") "to_string") "Setting Module: ") ((. (require "allbinary_java") "to_string") gameAutomationRobotModuleNameString))) ((. (require "allbinary_java") "to_string") " and Configuration JPanel")) self "gameAutomationRobotModuleJListValueChanged"))
        (do
          (self.logUtil:putF "Module name was null" self "gameAutomationRobotModuleJListValueChanged")
          (self.gameRobotJTabbedPane:setEnabledAt 1 false))))))
  (if (not try_ok)
    (do
      (var e try_error)
      (if (not= (type e) "table")
        (do
          (set e ((. (require "java.lang.RuntimeException") "new") (tostring e)))))
      (self.logUtil:put self.commonStrings.EXCEPTION self "gameAutomationRobotModuleJListValueChanged" e))))
(do
  (java_overload InputAutomationJFrame "inputAutomationModuleJListValueChanged" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "ListSelectionEvent"))))))
(fn InputAutomationJFrame.stopJMenuItemActionPerformed [self evt]
  (if (not (rawequal self.runnableInterface nil))
    (do
      (self.runnableInterface:setRunning false))
    (do
      (self.noModuleSelectedJDialog:setVisible true)
      (self.noModuleSelectedJDialog:setLocationRelativeTo self))))
(do
  (java_overload InputAutomationJFrame "stopJMenuItemActionPerformed" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "ActionEvent"))))))
(fn InputAutomationJFrame.startJMenuItemActionPerformed [self evt]
  (var (try_ok try_error try_value) (pcall (fn []
      (self.logUtil:putF "Starting" self "startJMenuItemActionPerformed")
      (if (not (rawequal self.inputAutomationModuleInterface nil))
        (do
          (set self.runnableInterface (self.inputAutomationModuleInterface:getInstance))
          (if (not (rawequal self.runnableInterface nil))
            (do
              (set self.thread ((. (require "java.lang.Thread") "new") self.runnableInterface))
              (self.thread:setPriority (+ (. (require "java.lang.Thread") "MIN_PRIORITY") 1))
              (self.thread:start))
            (do
              (self.logUtil:putF "Runnnable was null" self "startJMenuItemActionPerformed")
              (self.noModuleSelectedJDialog:setVisible true)
              (self.noModuleSelectedJDialog:setLocationRelativeTo self))))
        (do
          (self.logUtil:putF "InputAutomationModuleInterface was null" self "startJMenuItemActionPerformed")
          (self.noModuleSelectedJDialog:setVisible true)
          (self.noModuleSelectedJDialog:setLocationRelativeTo self))))))
  (if (not try_ok)
    (do
      (var e try_error)
      (if (not= (type e) "table")
        (do
          (set e ((. (require "java.lang.RuntimeException") "new") (tostring e)))))
      (self.logUtil:put self.commonStrings.EXCEPTION self "startJMenuItemActionPerformed" e))))
(do
  (java_overload InputAutomationJFrame "startJMenuItemActionPerformed" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "ActionEvent"))))))
(fn InputAutomationJFrame.getInstance []
  InputAutomationJFrame.INPUTAUTOMATION_JFRAME)
(fn InputAutomationJFrame.destroy []
  (InputAutomationJFrame.INPUTAUTOMATION_JFRAME:setVisible false)
  (values))
(fn InputAutomationJFrame.create [inputAutomationBundleActivatorListenerInterface]
  (LogConfigTypeFactory.getInstance)
  (var appUrlGlobals (AppUrlGlobals.new))
  (appUrlGlobals:setWebappPath "G:/mnt/bc/mydev/work_automation/automation/run/")
  (URLGLOBALS.init appUrlGlobals)
  (WebappClassLoaderInfo.setLoader ((. (require "java.lang.ClassLoader") "getSystemClassLoader")))
  (EventQueue.invokeLater ((fn []
      (var java_outer_self self)
      (var o (or (and ARunnable.new (ARunnable.new)) (setmetatable {} {"__index" ARunnable})))
      (fn o.run [self]
        (var logUtil (LogUtil.getInstance))
        (var commonStrings (CommonStrings.getInstance))
        (var (try_ok try_error try_value) (pcall (fn []
      (logUtil:putF "Running" self commonStrings.RUN)
      (set InputAutomationJFrame.INPUTAUTOMATION_JFRAME (InputAutomationJFrame.new))
      (: (InputRobotFactory.getInstance) "addListener" (InputAutomationJFrame.getInstance))
      (if (not (rawequal inputAutomationBundleActivatorListenerInterface nil))
        (do
          (inputAutomationBundleActivatorListenerInterface:registerAsService)
          (inputAutomationBundleActivatorListenerInterface:useServices)))
      (InputAutomationJFrame.INPUTAUTOMATION_JFRAME:setVisible true)
      (values))))
        (if (not try_ok)
          (do
            (var e try_error)
            (if (not= (type e) "table")
              (do
                (set e ((. (require "java.lang.RuntimeException") "new") (tostring e)))))
            (logUtil:put commonStrings.EXCEPTION self commonStrings.RUN e))))
      (java_overload o "run" 0)
      o)))
  (values))
(fn InputAutomationJFrame.main [args]
  (InputAutomationJFrame.create nil)
  (values))
(fn InputAutomationJFrame.getAutomationModuleConfigurationJPanel [self]
  self.automationModuleConfigurationJPanel)
(java_overload InputAutomationJFrame "getAutomationModuleConfigurationJPanel" 0)
(fn InputAutomationJFrame.setAutomationModuleConfigurationJPanel [self automationModuleConfigurationJPanel]
  (set self.automationModuleConfigurationJPanel automationModuleConfigurationJPanel))
(do
  (java_overload InputAutomationJFrame "setAutomationModuleConfigurationJPanel" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "JPanel"))))))
(fn InputAutomationJFrame.onAdd_j1_1 [self inputAutomationRobotChangeEvent]
  (var (try_ok try_error try_value) (pcall (fn []
      (self.logUtil:putF self.commonStrings.START self "onAdd")
      (: (InputRobotFactory.getInstance) "add" (: (inputAutomationRobotChangeEvent:getInputAutomationRobotInterfaceWrapper) "getInputRobotInterface"))
      (values))))
  (if (not try_ok)
    (do
      (var e try_error)
      (if (not= (type e) "table")
        (do
          (set e ((. (require "java.lang.RuntimeException") "new") (tostring e)))))
      (self.logUtil:put self.commonStrings.EXCEPTION self "onAdd" e))))
(fn InputAutomationJFrame.onRemove_j1_1 [self inputAutomationRobotChangeEvent]
  (var (try_ok try_error try_value) (pcall (fn []
      (self.logUtil:putF self.commonStrings.START self "onRemove")
      (: (InputRobotFactory.getInstance) "add" (: (inputAutomationRobotChangeEvent:getInputAutomationRobotInterfaceWrapper) "getInputRobotInterface"))
      (values))))
  (if (not try_ok)
    (do
      (var e try_error)
      (if (not= (type e) "table")
        (do
          (set e ((. (require "java.lang.RuntimeException") "new") (tostring e)))))
      (self.logUtil:put self.commonStrings.EXCEPTION self "onRemove" e))))
(fn InputAutomationJFrame.onAdd_j1_2 [self inputAutomationConfigurationChangeEvent]
  (var (try_ok try_error try_value) (pcall (fn []
      (self.logUtil:putF self.commonStrings.START self "onAdd")
      (self.inputAutomationModuleConfigurations:add (inputAutomationConfigurationChangeEvent:getInputAutomationModuleConfiguration))
      (self:init)
      (values))))
  (if (not try_ok)
    (do
      (var e try_error)
      (if (not= (type e) "table")
        (do
          (set e ((. (require "java.lang.RuntimeException") "new") (tostring e)))))
      (self.logUtil:put self.commonStrings.EXCEPTION self "onAdd" e))))
(fn InputAutomationJFrame.onAdd [self ...]
  (var count (select "#" ...))
  (if (= count 1)
    (do
      (self:onAdd_j1 ...))
    (do
      (var parent (. (getmetatable InputAutomationJFrame) "__index"))
      (if parent.onAdd
        (do
          (parent.onAdd self ...))
        (do
          (error (.. "No method onAdd takes " (.. count " arguments")))
          (values))))))
(set InputAutomationJFrame.onAdd__jdispatcher InputAutomationJFrame.onAdd)
(fn InputAutomationJFrame.onAdd_j1 [self ...]
  (var java_a1 ...)
  (if (and true (or (= java_a1 nil) (java_is java_a1 "InputAutomationRobotChangeEvent")))
    (do
      (InputAutomationJFrame.onAdd_j1_1 self ...))
    (do
      (InputAutomationJFrame.onAdd_j1_2 self ...))))
(fn InputAutomationJFrame.onRemove_j1_2 [self inputAutomationConfigurationChangeEvent]
  (var (try_ok try_error try_value) (pcall (fn []
      (self.logUtil:putF self.commonStrings.START self "onRemove")
      (var inputAutomationConfiguration (. (InputAutomationConfigurationFactory.getInstance) "inputAutomationConfiguration"))
      (var inputAutomationModuleConfigurationList (inputAutomationConfiguration:getInputAutomationModuleConfigurationList))
      (if (rawequal inputAutomationModuleConfigurationList nil)
        (do
          (var logUtil (LogUtil.getInstance))
          (var commonStrings (CommonStrings.getInstance))
          (logUtil:putF (.. ((. (require "allbinary_java") "to_string") "inputAutomationModuleConfigurationList: ") ((. (require "allbinary_java") "to_string") inputAutomationModuleConfigurationList)) self commonStrings.INIT)
          (error ((. (require "java.lang.Exception") "new")) 0)))
      (var inputAutomationModuleConfigurations (InputAutomationModuleConfigurations.new (inputAutomationConfiguration:getInputAutomationModuleConfigurationList)))
      (inputAutomationModuleConfigurations:remove (inputAutomationConfigurationChangeEvent:getInputAutomationModuleConfiguration))
      (self:init)
      (values))))
  (if (not try_ok)
    (do
      (var e try_error)
      (if (not= (type e) "table")
        (do
          (set e ((. (require "java.lang.RuntimeException") "new") (tostring e)))))
      (self.logUtil:put self.commonStrings.EXCEPTION self "onRemove" e))))
(fn InputAutomationJFrame.onRemove [self ...]
  (var count (select "#" ...))
  (if (= count 1)
    (do
      (self:onRemove_j1 ...))
    (do
      (var parent (. (getmetatable InputAutomationJFrame) "__index"))
      (if parent.onRemove
        (do
          (parent.onRemove self ...))
        (do
          (error (.. "No method onRemove takes " (.. count " arguments")))
          (values))))))
(set InputAutomationJFrame.onRemove__jdispatcher InputAutomationJFrame.onRemove)
(fn InputAutomationJFrame.onRemove_j1 [self ...]
  (var java_a1 ...)
  (if (and true (or (= java_a1 nil) (java_is java_a1 "InputAutomationRobotChangeEvent")))
    (do
      (InputAutomationJFrame.onRemove_j1_1 self ...))
    (do
      (InputAutomationJFrame.onRemove_j1_2 self ...))))
(set InputAutomationJFrame.INPUTAUTOMATION_JFRAME nil)
InputAutomationJFrame

