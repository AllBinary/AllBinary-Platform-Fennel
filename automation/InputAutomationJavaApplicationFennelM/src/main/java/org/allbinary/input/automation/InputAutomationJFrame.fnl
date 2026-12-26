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
        (var jf_ret_20 false)
        (var jf_val_20 nil)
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
                (var jf_brk_21 false)
                (while (and (not (or jf_brk_21 jf_ret_20)) (= (type current) "table"))
                  (if (not= (rawget current mangled) nil)
                    (do
                      (if (= (rawget current signatureKey) signature)
                        (do
                          (set jf_ret_20 true) (set jf_val_20 false)))
                      (when (not jf_ret_20)
                        (set jf_brk_21 true))))
                  (when (not (or jf_brk_21 jf_ret_20))
                    (var up (getmetatable current))
                    (set up (and up up.__index))
                    (if (= up current)
                      (do
                        (set up nil)))
                    (set current up)))))
            (if jf_ret_20 jf_val_20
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
  (set self.inputAutomationModuleConfigurations_pInputAutomationJFrame (InputAutomationModuleConfigurations.new))
  (if (= self.inputAutomationModuleFactory_pInputAutomationJFrame nil)
    (do
      (set self.inputAutomationModuleFactory_pInputAutomationJFrame nil)))
  (if (= self.inputAutomationModuleInterface_pInputAutomationJFrame nil)
    (do
      (set self.inputAutomationModuleInterface_pInputAutomationJFrame nil)))
  (if (= self.runnableInterface_pInputAutomationJFrame nil)
    (do
      (set self.runnableInterface_pInputAutomationJFrame nil)))
  (if (= self.thread_pInputAutomationJFrame nil)
    (do
      (set self.thread_pInputAutomationJFrame nil)))
  (if (= self.helpSet_pInputAutomationJFrame nil)
    (do
      (set self.helpSet_pInputAutomationJFrame nil)))
  (set self.uri_pInputAutomationJFrame (URI.new "http://geocities.com/allbinary/"))
  (if (= self.aboutJMenuItem_pInputAutomationJFrame nil)
    (do
      (set self.aboutJMenuItem_pInputAutomationJFrame nil)))
  (if (= self.automationModuleConfigurationJPanel_pInputAutomationJFrame nil)
    (do
      (set self.automationModuleConfigurationJPanel_pInputAutomationJFrame nil)))
  (if (= self.gameRobotJTabbedPane_pInputAutomationJFrame nil)
    (do
      (set self.gameRobotJTabbedPane_pInputAutomationJFrame nil)))
  (if (= self.helpJMenuItem_pInputAutomationJFrame nil)
    (do
      (set self.helpJMenuItem_pInputAutomationJFrame nil)))
  (if (= self.inputAutomationModuleJList_pInputAutomationJFrame nil)
    (do
      (set self.inputAutomationModuleJList_pInputAutomationJFrame nil)))
  (if (= self.inputAutomationModuleJPanel_pInputAutomationJFrame nil)
    (do
      (set self.inputAutomationModuleJPanel_pInputAutomationJFrame nil)))
  (if (= self.jScrollPane1_pInputAutomationJFrame nil)
    (do
      (set self.jScrollPane1_pInputAutomationJFrame nil)))
  (if (= self.mainJMenuBar_pInputAutomationJFrame nil)
    (do
      (set self.mainJMenuBar_pInputAutomationJFrame nil)))
  (if (= self.modulesJMenuItem_pInputAutomationJFrame nil)
    (do
      (set self.modulesJMenuItem_pInputAutomationJFrame nil)))
  (if (= self.noModuleSelectedJDialog_pInputAutomationJFrame nil)
    (do
      (set self.noModuleSelectedJDialog_pInputAutomationJFrame nil)))
  (if (= self.noModuleSelectedJLabel_pInputAutomationJFrame nil)
    (do
      (set self.noModuleSelectedJLabel_pInputAutomationJFrame nil)))
  (if (= self.optionsJMenu_pInputAutomationJFrame nil)
    (do
      (set self.optionsJMenu_pInputAutomationJFrame nil)))
  (if (= self.processingJMenu_pInputAutomationJFrame nil)
    (do
      (set self.processingJMenu_pInputAutomationJFrame nil)))
  (if (= self.startJMenuItem_pInputAutomationJFrame nil)
    (do
      (set self.startJMenuItem_pInputAutomationJFrame nil)))
  (if (= self.stopJMenuItem_pInputAutomationJFrame nil)
    (do
      (set self.stopJMenuItem_pInputAutomationJFrame nil)))
  (if (= self.stopOnFocusJCheckBoxMenuItem_pInputAutomationJFrame nil)
    (do
      (set self.stopOnFocusJCheckBoxMenuItem_pInputAutomationJFrame nil)))
  (if (= self.subscriptionJMenuItem_pInputAutomationJFrame nil)
    (do
      (set self.subscriptionJMenuItem_pInputAutomationJFrame nil)))
  (if (= self.toolsJMenu_pInputAutomationJFrame nil)
    (do
      (set self.toolsJMenu_pInputAutomationJFrame nil)))
  (if (= self.updatesJMenuItem_pInputAutomationJFrame nil)
    (do
      (set self.updatesJMenuItem_pInputAutomationJFrame nil))))
(fn InputAutomationJFrame._jinit [self]
  (java_super_init JFrame self)
  (InputAutomationJFrame._init_fields self)
  (self:initComponents)
  (var url ((. (require "java.lang.ClassLoader") "classResource") (getmetatable self) "/help/Help.hs" false))
  (self.logUtil:putF (.. "URL: " ((. (require "allbinary_java") "to_string") url)) self self.commonStrings.CONSTRUCTOR)
  (set self.helpSet_pInputAutomationJFrame (: (JavaHelpUtil.getInstance) "getHelpSet" url))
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
  (self.helpSet_pInputAutomationJFrame:add (helpSetEvent:getHelpSet))
  (values))
(do
  (java_overload InputAutomationJFrame "helpSetAdded" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "HelpSetEvent")))) "ClassOrInterfaceType:HelpSetEvent"))
(fn InputAutomationJFrame.helpSetRemoved [self helpSetEvent]
  (self.helpSet_pInputAutomationJFrame:remove (helpSetEvent:getHelpSet))
  (values))
(do
  (java_overload InputAutomationJFrame "helpSetRemoved" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "HelpSetEvent")))) "ClassOrInterfaceType:HelpSetEvent"))
(fn InputAutomationJFrame.init [self]
  (var inputAutomationConfigurationFactory (InputAutomationConfigurationFactory.getInstance))
  (inputAutomationConfigurationFactory:init (InputAutomationClientInformationFactory.getInstance))
  (var inputAutomationModuleConfigurationList (inputAutomationConfigurationFactory.inputAutomationConfiguration:getInputAutomationModuleConfigurationList))
  (if (rawequal inputAutomationModuleConfigurationList nil)
    nil
    (do
      (set self.inputAutomationModuleConfigurations_pInputAutomationJFrame (InputAutomationModuleConfigurations.new inputAutomationModuleConfigurationList))))
  (set self.inputAutomationModuleFactory_pInputAutomationJFrame (InputAutomationModuleFactoryFactory.new self.inputAutomationModuleConfigurations_pInputAutomationJFrame self))
  (: (pick-values 1 (JListSwingWorker.new self.inputAutomationModuleJList_pInputAutomationJFrame (self.inputAutomationModuleFactory_pInputAutomationJFrame:getListModel))) "execute")
  (self.gameRobotJTabbedPane_pInputAutomationJFrame:setEnabledAt 1 false)
  (self.gameRobotJTabbedPane_pInputAutomationJFrame:setSelectedIndex 0)
  (values))
(java_overload InputAutomationJFrame "init" 0 nil "")
(fn InputAutomationJFrame.initComponents [self]
  (set self.noModuleSelectedJDialog_pInputAutomationJFrame (JDialog.new))
  (set self.noModuleSelectedJLabel_pInputAutomationJFrame (JLabel.new))
  (set self.gameRobotJTabbedPane_pInputAutomationJFrame (JTabbedPane.new))
  (set self.inputAutomationModuleJPanel_pInputAutomationJFrame (JPanel.new))
  (set self.jScrollPane1_pInputAutomationJFrame (JScrollPane.new))
  (set self.inputAutomationModuleJList_pInputAutomationJFrame (JList.new))
  (set self.automationModuleConfigurationJPanel_pInputAutomationJFrame (JPanel.new))
  (set self.mainJMenuBar_pInputAutomationJFrame (JMenuBar.new))
  (set self.processingJMenu_pInputAutomationJFrame (JMenu.new))
  (set self.startJMenuItem_pInputAutomationJFrame (JMenuItem.new))
  (set self.stopJMenuItem_pInputAutomationJFrame (JMenuItem.new))
  (set self.optionsJMenu_pInputAutomationJFrame (JMenu.new))
  (set self.stopOnFocusJCheckBoxMenuItem_pInputAutomationJFrame (JCheckBoxMenuItem.new))
  (set self.toolsJMenu_pInputAutomationJFrame (JMenu.new))
  (set self.helpJMenuItem_pInputAutomationJFrame (JMenuItem.new))
  (set self.updatesJMenuItem_pInputAutomationJFrame (JMenuItem.new))
  (set self.subscriptionJMenuItem_pInputAutomationJFrame (JMenuItem.new))
  (set self.modulesJMenuItem_pInputAutomationJFrame (JMenuItem.new))
  (set self.aboutJMenuItem_pInputAutomationJFrame (JMenuItem.new))
  (self.noModuleSelectedJDialog_pInputAutomationJFrame:setMinimumSize (Dimension.new 200 100))
  (self.noModuleSelectedJLabel_pInputAutomationJFrame:setText "Please Select A Module")
  (var noModuleSelectedJDialogLayout (GroupLayout.new (self.noModuleSelectedJDialog_pInputAutomationJFrame:getContentPane)))
  (: (self.noModuleSelectedJDialog_pInputAutomationJFrame:getContentPane) "setLayout" noModuleSelectedJDialogLayout)
  (noModuleSelectedJDialogLayout:setHorizontalGroup (: (noModuleSelectedJDialogLayout:createParallelGroup GroupLayout.Alignment.LEADING) "addGroup" (: (: (: (noModuleSelectedJDialogLayout:createSequentialGroup) "addContainerGap") "addComponent" self.noModuleSelectedJLabel_pInputAutomationJFrame) "addContainerGap" GroupLayout.DEFAULT_SIZE (. (require "java.lang.Short") "MAX_VALUE"))))
  (noModuleSelectedJDialogLayout:setVerticalGroup (: (noModuleSelectedJDialogLayout:createParallelGroup GroupLayout.Alignment.LEADING) "addComponent" self.noModuleSelectedJLabel_pInputAutomationJFrame GroupLayout.Alignment.TRAILING GroupLayout.DEFAULT_SIZE 48 (. (require "java.lang.Short") "MAX_VALUE")))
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
      (and true (or (= java_a1 nil) (java_is java_a1 "WindowEvent")))) "ClassOrInterfaceType:WindowEvent")
      (fn o.windowLostFocus [self evt]
        (: (or (and self.formWindowLostFocus self) java_outer_self) "formWindowLostFocus" evt)
        (values))
      (java_overload o "windowLostFocus" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "WindowEvent")))) "ClassOrInterfaceType:WindowEvent")
      o)))
  (self:addFocusListener ((fn []
      (var java_outer_self self)
      (var o (or (and FocusAdapter.new (FocusAdapter.new)) (setmetatable {} {"__index" FocusAdapter})))
      (fn o.focusGained [self evt]
        (: (or (and self.formFocusGained self) java_outer_self) "formFocusGained" evt)
        (values))
      (java_overload o "focusGained" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "FocusEvent")))) "ClassOrInterfaceType:FocusEvent")
      (fn o.focusLost [self evt]
        (: (or (and self.formFocusLost self) java_outer_self) "formFocusLost" evt)
        (values))
      (java_overload o "focusLost" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "FocusEvent")))) "ClassOrInterfaceType:FocusEvent")
      o)))
  (self.gameRobotJTabbedPane_pInputAutomationJFrame:setMinimumSize (Dimension.new 320 200))
  (self.inputAutomationModuleJList_pInputAutomationJFrame:setMinimumSize (Dimension.new 200 0))
  (self.inputAutomationModuleJList_pInputAutomationJFrame:addListSelectionListener ((fn []
      (var java_outer_self self)
      (var o (or (and ListSelectionListener.new (ListSelectionListener.new)) (setmetatable {} {"__index" ListSelectionListener})))
      (fn o.valueChanged [self evt]
        (: (or (and self.inputAutomationModuleJListValueChanged self) java_outer_self) "inputAutomationModuleJListValueChanged" evt)
        (values))
      (java_overload o "valueChanged" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "ListSelectionEvent")))) "ClassOrInterfaceType:ListSelectionEvent")
      o)))
  (self.jScrollPane1_pInputAutomationJFrame:setViewportView self.inputAutomationModuleJList_pInputAutomationJFrame)
  (var inputAutomationModuleJPanelLayout (GroupLayout.new self.inputAutomationModuleJPanel_pInputAutomationJFrame))
  (self.inputAutomationModuleJPanel_pInputAutomationJFrame:setLayout inputAutomationModuleJPanelLayout)
  (inputAutomationModuleJPanelLayout:setHorizontalGroup (: (inputAutomationModuleJPanelLayout:createParallelGroup GroupLayout.Alignment.LEADING) "addGroup" (: (: (inputAutomationModuleJPanelLayout:createSequentialGroup) "addComponent" self.jScrollPane1_pInputAutomationJFrame GroupLayout.PREFERRED_SIZE 199 GroupLayout.PREFERRED_SIZE) "addContainerGap" 367 (. (require "java.lang.Short") "MAX_VALUE"))))
  (inputAutomationModuleJPanelLayout:setVerticalGroup (: (inputAutomationModuleJPanelLayout:createParallelGroup GroupLayout.Alignment.LEADING) "addGroup" (: (: (inputAutomationModuleJPanelLayout:createSequentialGroup) "addComponent" self.jScrollPane1_pInputAutomationJFrame GroupLayout.PREFERRED_SIZE 330 GroupLayout.PREFERRED_SIZE) "addContainerGap" GroupLayout.DEFAULT_SIZE (. (require "java.lang.Short") "MAX_VALUE"))))
  (self.gameRobotJTabbedPane_pInputAutomationJFrame:addTab "Modules" self.inputAutomationModuleJPanel_pInputAutomationJFrame)
  (var automationModuleConfigurationJPanelLayout (GroupLayout.new self.automationModuleConfigurationJPanel_pInputAutomationJFrame))
  (self.automationModuleConfigurationJPanel_pInputAutomationJFrame:setLayout automationModuleConfigurationJPanelLayout)
  (automationModuleConfigurationJPanelLayout:setHorizontalGroup (: (automationModuleConfigurationJPanelLayout:createParallelGroup GroupLayout.Alignment.LEADING) "addGap" 0 566 (. (require "java.lang.Short") "MAX_VALUE")))
  (automationModuleConfigurationJPanelLayout:setVerticalGroup (: (automationModuleConfigurationJPanelLayout:createParallelGroup GroupLayout.Alignment.LEADING) "addGap" 0 334 (. (require "java.lang.Short") "MAX_VALUE")))
  (self.gameRobotJTabbedPane_pInputAutomationJFrame:addTab "Configuration" self.automationModuleConfigurationJPanel_pInputAutomationJFrame)
  (self.processingJMenu_pInputAutomationJFrame:setText "Processing")
  (self.processingJMenu_pInputAutomationJFrame:setToolTipText "Set module processing state")
  (self.startJMenuItem_pInputAutomationJFrame:setText self.commonStrings.START)
  (self.startJMenuItem_pInputAutomationJFrame:addActionListener ((fn []
      (var java_outer_self self)
      (var o (or (and ActionListener.new (ActionListener.new)) (setmetatable {} {"__index" ActionListener})))
      (fn o.actionPerformed [self evt]
        (: (or (and self.startJMenuItemActionPerformed self) java_outer_self) "startJMenuItemActionPerformed" evt)
        (values))
      (java_overload o "actionPerformed" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "ActionEvent")))) "ClassOrInterfaceType:ActionEvent")
      o)))
  (self.processingJMenu_pInputAutomationJFrame:add self.startJMenuItem_pInputAutomationJFrame)
  (self.stopJMenuItem_pInputAutomationJFrame:setText "Stop")
  (self.stopJMenuItem_pInputAutomationJFrame:addActionListener ((fn []
      (var java_outer_self self)
      (var o (or (and ActionListener.new (ActionListener.new)) (setmetatable {} {"__index" ActionListener})))
      (fn o.actionPerformed [self evt]
        (: (or (and self.stopJMenuItemActionPerformed self) java_outer_self) "stopJMenuItemActionPerformed" evt)
        (values))
      (java_overload o "actionPerformed" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "ActionEvent")))) "ClassOrInterfaceType:ActionEvent")
      o)))
  (self.processingJMenu_pInputAutomationJFrame:add self.stopJMenuItem_pInputAutomationJFrame)
  (self.mainJMenuBar_pInputAutomationJFrame:add self.processingJMenu_pInputAutomationJFrame)
  (self.optionsJMenu_pInputAutomationJFrame:setText "Options")
  (self.optionsJMenu_pInputAutomationJFrame:addActionListener ((fn []
      (var java_outer_self self)
      (var o (or (and ActionListener.new (ActionListener.new)) (setmetatable {} {"__index" ActionListener})))
      (fn o.actionPerformed [self evt]
        (: (or (and self.optionsJMenuActionPerformed self) java_outer_self) "optionsJMenuActionPerformed" evt)
        (values))
      (java_overload o "actionPerformed" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "ActionEvent")))) "ClassOrInterfaceType:ActionEvent")
      o)))
  (self.stopOnFocusJCheckBoxMenuItem_pInputAutomationJFrame:setSelected true)
  (self.stopOnFocusJCheckBoxMenuItem_pInputAutomationJFrame:setEnabled false)
  (self.stopOnFocusJCheckBoxMenuItem_pInputAutomationJFrame:setLabel "Stop Module On Focus")
  (self.stopOnFocusJCheckBoxMenuItem_pInputAutomationJFrame:addActionListener ((fn []
      (var java_outer_self self)
      (var o (or (and ActionListener.new (ActionListener.new)) (setmetatable {} {"__index" ActionListener})))
      (fn o.actionPerformed [self evt]
        (: (or (and self.stopOnFocusJCheckBoxMenuItemActionPerformed self) java_outer_self) "stopOnFocusJCheckBoxMenuItemActionPerformed" evt)
        (values))
      (java_overload o "actionPerformed" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "ActionEvent")))) "ClassOrInterfaceType:ActionEvent")
      o)))
  (self.optionsJMenu_pInputAutomationJFrame:add self.stopOnFocusJCheckBoxMenuItem_pInputAutomationJFrame)
  (self.mainJMenuBar_pInputAutomationJFrame:add self.optionsJMenu_pInputAutomationJFrame)
  (self.toolsJMenu_pInputAutomationJFrame:setText "Help")
  (self.helpJMenuItem_pInputAutomationJFrame:setText "Help")
  (self.helpJMenuItem_pInputAutomationJFrame:addActionListener ((fn []
      (var java_outer_self self)
      (var o (or (and ActionListener.new (ActionListener.new)) (setmetatable {} {"__index" ActionListener})))
      (fn o.actionPerformed [self evt]
        (: (or (and self.helpJMenuItemActionPerformed self) java_outer_self) "helpJMenuItemActionPerformed" evt)
        (values))
      (java_overload o "actionPerformed" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "ActionEvent")))) "ClassOrInterfaceType:ActionEvent")
      o)))
  (self.toolsJMenu_pInputAutomationJFrame:add self.helpJMenuItem_pInputAutomationJFrame)
  (self.updatesJMenuItem_pInputAutomationJFrame:setText "Updates")
  (self.updatesJMenuItem_pInputAutomationJFrame:addActionListener ((fn []
      (var java_outer_self self)
      (var o (or (and ActionListener.new (ActionListener.new)) (setmetatable {} {"__index" ActionListener})))
      (fn o.actionPerformed [self evt]
        (: (or (and self.updatesJMenuItemActionPerformed self) java_outer_self) "updatesJMenuItemActionPerformed" evt)
        (values))
      (java_overload o "actionPerformed" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "ActionEvent")))) "ClassOrInterfaceType:ActionEvent")
      o)))
  (self.toolsJMenu_pInputAutomationJFrame:add self.updatesJMenuItem_pInputAutomationJFrame)
  (self.subscriptionJMenuItem_pInputAutomationJFrame:setText "Subscription")
  (self.subscriptionJMenuItem_pInputAutomationJFrame:addActionListener ((fn []
      (var java_outer_self self)
      (var o (or (and ActionListener.new (ActionListener.new)) (setmetatable {} {"__index" ActionListener})))
      (fn o.actionPerformed [self evt]
        (: (or (and self.subscriptionJMenuItemActionPerformed self) java_outer_self) "subscriptionJMenuItemActionPerformed" evt)
        (values))
      (java_overload o "actionPerformed" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "ActionEvent")))) "ClassOrInterfaceType:ActionEvent")
      o)))
  (self.toolsJMenu_pInputAutomationJFrame:add self.subscriptionJMenuItem_pInputAutomationJFrame)
  (self.modulesJMenuItem_pInputAutomationJFrame:setText "Module Manager")
  (self.modulesJMenuItem_pInputAutomationJFrame:addActionListener ((fn []
      (var java_outer_self self)
      (var o (or (and ActionListener.new (ActionListener.new)) (setmetatable {} {"__index" ActionListener})))
      (fn o.actionPerformed [self evt]
        (: (or (and self.modulesJMenuItemActionPerformed self) java_outer_self) "modulesJMenuItemActionPerformed" evt)
        (values))
      (java_overload o "actionPerformed" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "ActionEvent")))) "ClassOrInterfaceType:ActionEvent")
      o)))
  (self.toolsJMenu_pInputAutomationJFrame:add self.modulesJMenuItem_pInputAutomationJFrame)
  (self.aboutJMenuItem_pInputAutomationJFrame:setText "About")
  (self.aboutJMenuItem_pInputAutomationJFrame:addActionListener ((fn []
      (var java_outer_self self)
      (var o (or (and ActionListener.new (ActionListener.new)) (setmetatable {} {"__index" ActionListener})))
      (fn o.actionPerformed [self evt]
        (: (or (and self.aboutJMenuItemActionPerformed self) java_outer_self) "aboutJMenuItemActionPerformed" evt)
        (values))
      (java_overload o "actionPerformed" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "ActionEvent")))) "ClassOrInterfaceType:ActionEvent")
      o)))
  (self.toolsJMenu_pInputAutomationJFrame:add self.aboutJMenuItem_pInputAutomationJFrame)
  (self.mainJMenuBar_pInputAutomationJFrame:add self.toolsJMenu_pInputAutomationJFrame)
  (self:setJMenuBar self.mainJMenuBar_pInputAutomationJFrame)
  (var layout (GroupLayout.new (self:getContentPane)))
  (: (self:getContentPane) "setLayout" layout)
  (layout:setHorizontalGroup (: (layout:createParallelGroup GroupLayout.Alignment.LEADING) "addComponent" self.gameRobotJTabbedPane_pInputAutomationJFrame GroupLayout.Alignment.TRAILING GroupLayout.DEFAULT_SIZE 571 (. (require "java.lang.Short") "MAX_VALUE")))
  (layout:setVerticalGroup (: (layout:createParallelGroup GroupLayout.Alignment.LEADING) "addComponent" self.gameRobotJTabbedPane_pInputAutomationJFrame GroupLayout.Alignment.TRAILING GroupLayout.DEFAULT_SIZE 359 (. (require "java.lang.Short") "MAX_VALUE")))
  (self:pack)
  (values))
(java_overload InputAutomationJFrame "initComponents" 0 nil "")
(fn InputAutomationJFrame.subscriptionJMenuItemActionPerformed [self evt]
  (var (try_ok try_error try_value) (pcall (fn []
      (: (Desktop.getDesktop) "browse" self.uri_pInputAutomationJFrame)
      (values))))
  (if (not try_ok)
    (do
      (set try_error ((. (require "allbinary_java") "throwable") try_error))
      (if ((. (require "allbinary_java") "catches") try_error "Exception")
        (do
          (set try_ok true)
          (var e try_error)
          (self.logUtil:put self.commonStrings.EXCEPTION self "subscriptionJMenuItemActionPerformed" e)))))
  (if (not try_ok)
    (do
      (error try_error 0))))
(do
  (java_overload InputAutomationJFrame "subscriptionJMenuItemActionPerformed" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "ActionEvent")))) "ClassOrInterfaceType:ActionEvent"))
(fn InputAutomationJFrame.updatesJMenuItemActionPerformed [self evt]
  (var (try_ok try_error try_value) (pcall (fn []
      (: (Desktop.getDesktop) "browse" self.uri_pInputAutomationJFrame)
      (values))))
  (if (not try_ok)
    (do
      (set try_error ((. (require "allbinary_java") "throwable") try_error))
      (if ((. (require "allbinary_java") "catches") try_error "Exception")
        (do
          (set try_ok true)
          (var e try_error)
          (self.logUtil:put self.commonStrings.EXCEPTION self "updatesJMenuItemActionPerformed" e)))))
  (if (not try_ok)
    (do
      (error try_error 0))))
(do
  (java_overload InputAutomationJFrame "updatesJMenuItemActionPerformed" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "ActionEvent")))) "ClassOrInterfaceType:ActionEvent"))
(fn InputAutomationJFrame.aboutJMenuItemActionPerformed [self evt]
  (var textJDialog (BasicTextJDialog.new "Copyright (c) 2002-2007 AllBinary"))
  (textJDialog:setVisible true)
  (textJDialog:setLocationRelativeTo self)
  (values))
(do
  (java_overload InputAutomationJFrame "aboutJMenuItemActionPerformed" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "ActionEvent")))) "ClassOrInterfaceType:ActionEvent"))
(fn InputAutomationJFrame.modulesJMenuItemActionPerformed [self evt]
  (var (try_ok try_error try_value) (pcall (fn []
      (: (DesktopBundle.new) "start")
      (values))))
  (if (not try_ok)
    (do
      (set try_error ((. (require "allbinary_java") "throwable") try_error))
      (if ((. (require "allbinary_java") "catches") try_error "Exception")
        (do
          (set try_ok true)
          (var e try_error)
          (self.logUtil:put self.commonStrings.EXCEPTION self "modulesJMenuItemActionPerformed" e)))))
  (if (not try_ok)
    (do
      (error try_error 0))))
(do
  (java_overload InputAutomationJFrame "modulesJMenuItemActionPerformed" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "ActionEvent")))) "ClassOrInterfaceType:ActionEvent"))
(fn InputAutomationJFrame.helpJMenuItemActionPerformed [self evt]
  (: (JavaHelpUtil.getInstance) "show" self.helpSet_pInputAutomationJFrame)
  (values))
(do
  (java_overload InputAutomationJFrame "helpJMenuItemActionPerformed" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "ActionEvent")))) "ClassOrInterfaceType:ActionEvent"))
(fn InputAutomationJFrame.stopOnFocusJCheckBoxMenuItemActionPerformed [self evt] nil)
(do
  (java_overload InputAutomationJFrame "stopOnFocusJCheckBoxMenuItemActionPerformed" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "ActionEvent")))) "ClassOrInterfaceType:ActionEvent"))
(fn InputAutomationJFrame.optionsJMenuActionPerformed [self evt] nil)
(do
  (java_overload InputAutomationJFrame "optionsJMenuActionPerformed" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "ActionEvent")))) "ClassOrInterfaceType:ActionEvent"))
(fn InputAutomationJFrame.formWindowLostFocus [self evt]
  (self.logUtil:putF "Nothing" self "focusLost")
  (values))
(do
  (java_overload InputAutomationJFrame "formWindowLostFocus" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "WindowEvent")))) "ClassOrInterfaceType:WindowEvent"))
(fn InputAutomationJFrame.formWindowGainedFocus [self evt]
  (if (self.stopOnFocusJCheckBoxMenuItem_pInputAutomationJFrame:isSelected)
    (do
      (self.logUtil:putF "Stopping" self "focusGained")
      (if (not (rawequal self.runnableInterface_pInputAutomationJFrame nil))
        (do
          (self.runnableInterface_pInputAutomationJFrame:setRunning false))))))
(do
  (java_overload InputAutomationJFrame "formWindowGainedFocus" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "WindowEvent")))) "ClassOrInterfaceType:WindowEvent"))
(fn InputAutomationJFrame.formFocusLost [self evt] nil)
(do
  (java_overload InputAutomationJFrame "formFocusLost" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "FocusEvent")))) "ClassOrInterfaceType:FocusEvent"))
(fn InputAutomationJFrame.formFocusGained [self evt] nil)
(do
  (java_overload InputAutomationJFrame "formFocusGained" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "FocusEvent")))) "ClassOrInterfaceType:FocusEvent"))
(fn InputAutomationJFrame.inputAutomationModuleJListValueChanged [self evt]
  (var (try_ok try_error try_value) (pcall (fn []
      (var gameAutomationRobotModuleNameString (self.inputAutomationModuleJList_pInputAutomationJFrame:getSelectedValue))
      (if (not (rawequal gameAutomationRobotModuleNameString nil))
        (do
          (set self.inputAutomationModuleInterface_pInputAutomationJFrame (self.inputAutomationModuleFactory_pInputAutomationJFrame:getInstance gameAutomationRobotModuleNameString))
          (: (self:getAutomationModuleConfigurationJPanel) "removeAll")
          (var layout (: (self:getAutomationModuleConfigurationJPanel) "getLayout"))
          (layout:setHorizontalGroup (: (: (layout:createParallelGroup GroupLayout.Alignment.LEADING) "addGap" 0 395 (. (require "java.lang.Short") "MAX_VALUE")) "addComponent" (self.inputAutomationModuleInterface_pInputAutomationJFrame:getConfigurationJPanel) GroupLayout.PREFERRED_SIZE GroupLayout.DEFAULT_SIZE GroupLayout.PREFERRED_SIZE))
          (layout:setVerticalGroup (: (: (layout:createParallelGroup GroupLayout.Alignment.LEADING) "addGap" 0 256 (. (require "java.lang.Short") "MAX_VALUE")) "addComponent" (self.inputAutomationModuleInterface_pInputAutomationJFrame:getConfigurationJPanel) GroupLayout.PREFERRED_SIZE GroupLayout.DEFAULT_SIZE GroupLayout.PREFERRED_SIZE))
          (self.gameRobotJTabbedPane_pInputAutomationJFrame:setEnabledAt 1 true)
          (self.logUtil:putF (.. "Setting Module: " (.. ((. (require "allbinary_java") "to_string") gameAutomationRobotModuleNameString) " and Configuration JPanel")) self "gameAutomationRobotModuleJListValueChanged"))
        (do
          (self.logUtil:putF "Module name was null" self "gameAutomationRobotModuleJListValueChanged")
          (self.gameRobotJTabbedPane_pInputAutomationJFrame:setEnabledAt 1 false))))))
  (if (not try_ok)
    (do
      (set try_error ((. (require "allbinary_java") "throwable") try_error))
      (if ((. (require "allbinary_java") "catches") try_error "Exception")
        (do
          (set try_ok true)
          (var e try_error)
          (self.logUtil:put self.commonStrings.EXCEPTION self "gameAutomationRobotModuleJListValueChanged" e)))))
  (if (not try_ok)
    (do
      (error try_error 0))))
(do
  (java_overload InputAutomationJFrame "inputAutomationModuleJListValueChanged" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "ListSelectionEvent")))) "ClassOrInterfaceType:ListSelectionEvent"))
(fn InputAutomationJFrame.stopJMenuItemActionPerformed [self evt]
  (if (not (rawequal self.runnableInterface_pInputAutomationJFrame nil))
    (do
      (self.runnableInterface_pInputAutomationJFrame:setRunning false))
    (do
      (self.noModuleSelectedJDialog_pInputAutomationJFrame:setVisible true)
      (self.noModuleSelectedJDialog_pInputAutomationJFrame:setLocationRelativeTo self))))
(do
  (java_overload InputAutomationJFrame "stopJMenuItemActionPerformed" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "ActionEvent")))) "ClassOrInterfaceType:ActionEvent"))
(fn InputAutomationJFrame.startJMenuItemActionPerformed [self evt]
  (var (try_ok try_error try_value) (pcall (fn []
      (self.logUtil:putF "Starting" self "startJMenuItemActionPerformed")
      (if (not (rawequal self.inputAutomationModuleInterface_pInputAutomationJFrame nil))
        (do
          (set self.runnableInterface_pInputAutomationJFrame (self.inputAutomationModuleInterface_pInputAutomationJFrame:getInstance))
          (if (not (rawequal self.runnableInterface_pInputAutomationJFrame nil))
            (do
              (set self.thread_pInputAutomationJFrame ((. (require "java.lang.Thread") "new") self.runnableInterface_pInputAutomationJFrame))
              (self.thread_pInputAutomationJFrame:setPriority (+ (. (require "java.lang.Thread") "MIN_PRIORITY") 1))
              (self.thread_pInputAutomationJFrame:start))
            (do
              (self.logUtil:putF "Runnnable was null" self "startJMenuItemActionPerformed")
              (self.noModuleSelectedJDialog_pInputAutomationJFrame:setVisible true)
              (self.noModuleSelectedJDialog_pInputAutomationJFrame:setLocationRelativeTo self))))
        (do
          (self.logUtil:putF "InputAutomationModuleInterface was null" self "startJMenuItemActionPerformed")
          (self.noModuleSelectedJDialog_pInputAutomationJFrame:setVisible true)
          (self.noModuleSelectedJDialog_pInputAutomationJFrame:setLocationRelativeTo self))))))
  (if (not try_ok)
    (do
      (set try_error ((. (require "allbinary_java") "throwable") try_error))
      (if ((. (require "allbinary_java") "catches") try_error "Exception")
        (do
          (set try_ok true)
          (var e try_error)
          (self.logUtil:put self.commonStrings.EXCEPTION self "startJMenuItemActionPerformed" e)))))
  (if (not try_ok)
    (do
      (error try_error 0))))
(do
  (java_overload InputAutomationJFrame "startJMenuItemActionPerformed" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "ActionEvent")))) "ClassOrInterfaceType:ActionEvent"))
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
      (var java_outer_self nil)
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
            (set try_error ((. (require "allbinary_java") "throwable") try_error))
            (if ((. (require "allbinary_java") "catches") try_error "Exception")
              (do
                (set try_ok true)
                (var e try_error)
                (logUtil:put commonStrings.EXCEPTION self commonStrings.RUN e)))))
        (if (not try_ok)
          (do
            (error try_error 0))))
      (java_overload o "run" 0 nil "")
      o)))
  (values))
(fn InputAutomationJFrame.main [args]
  (InputAutomationJFrame.create nil)
  (values))
(fn InputAutomationJFrame.getAutomationModuleConfigurationJPanel [self]
  self.automationModuleConfigurationJPanel_pInputAutomationJFrame)
(java_overload InputAutomationJFrame "getAutomationModuleConfigurationJPanel" 0 nil "")
(fn InputAutomationJFrame.setAutomationModuleConfigurationJPanel [self automationModuleConfigurationJPanel]
  (set self.automationModuleConfigurationJPanel_pInputAutomationJFrame automationModuleConfigurationJPanel))
(do
  (java_overload InputAutomationJFrame "setAutomationModuleConfigurationJPanel" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "JPanel")))) "ClassOrInterfaceType:JPanel"))
(fn InputAutomationJFrame.onAdd_j1_1 [self inputAutomationRobotChangeEvent]
  (var (try_ok try_error try_value) (pcall (fn []
      (self.logUtil:putF self.commonStrings.START self "onAdd")
      (: (InputRobotFactory.getInstance) "add" (: (inputAutomationRobotChangeEvent:getInputAutomationRobotInterfaceWrapper) "getInputRobotInterface"))
      (values))))
  (if (not try_ok)
    (do
      (set try_error ((. (require "allbinary_java") "throwable") try_error))
      (if ((. (require "allbinary_java") "catches") try_error "Exception")
        (do
          (set try_ok true)
          (var e try_error)
          (self.logUtil:put self.commonStrings.EXCEPTION self "onAdd" e)))))
  (if (not try_ok)
    (do
      (error try_error 0))))
(fn InputAutomationJFrame.onRemove_j1_1 [self inputAutomationRobotChangeEvent]
  (var (try_ok try_error try_value) (pcall (fn []
      (self.logUtil:putF self.commonStrings.START self "onRemove")
      (: (InputRobotFactory.getInstance) "add" (: (inputAutomationRobotChangeEvent:getInputAutomationRobotInterfaceWrapper) "getInputRobotInterface"))
      (values))))
  (if (not try_ok)
    (do
      (set try_error ((. (require "allbinary_java") "throwable") try_error))
      (if ((. (require "allbinary_java") "catches") try_error "Exception")
        (do
          (set try_ok true)
          (var e try_error)
          (self.logUtil:put self.commonStrings.EXCEPTION self "onRemove" e)))))
  (if (not try_ok)
    (do
      (error try_error 0))))
(fn InputAutomationJFrame.onAdd_j1_2 [self inputAutomationConfigurationChangeEvent]
  (var (try_ok try_error try_value) (pcall (fn []
      (self.logUtil:putF self.commonStrings.START self "onAdd")
      (self.inputAutomationModuleConfigurations_pInputAutomationJFrame:add (inputAutomationConfigurationChangeEvent:getInputAutomationModuleConfiguration))
      (self:init)
      (values))))
  (if (not try_ok)
    (do
      (set try_error ((. (require "allbinary_java") "throwable") try_error))
      (if ((. (require "allbinary_java") "catches") try_error "Exception")
        (do
          (set try_ok true)
          (var e try_error)
          (self.logUtil:put self.commonStrings.EXCEPTION self "onAdd" e)))))
  (if (not try_ok)
    (do
      (error try_error 0))))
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
          (logUtil:putF (.. "inputAutomationModuleConfigurationList: " ((. (require "allbinary_java") "to_string") inputAutomationModuleConfigurationList)) self commonStrings.INIT)
          (error ((. (require "java.lang.Exception") "new")) 0)))
      (var inputAutomationModuleConfigurations (InputAutomationModuleConfigurations.new (inputAutomationConfiguration:getInputAutomationModuleConfigurationList)))
      (inputAutomationModuleConfigurations:remove (inputAutomationConfigurationChangeEvent:getInputAutomationModuleConfiguration))
      (self:init)
      (values))))
  (if (not try_ok)
    (do
      (set try_error ((. (require "allbinary_java") "throwable") try_error))
      (if ((. (require "allbinary_java") "catches") try_error "Exception")
        (do
          (set try_ok true)
          (var e try_error)
          (self.logUtil:put self.commonStrings.EXCEPTION self "onRemove" e)))))
  (if (not try_ok)
    (do
      (error try_error 0))))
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

