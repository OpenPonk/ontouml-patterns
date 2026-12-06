"
Verifies Commander menu registration, activation guards, metadata, and execution behavior of OntoUML pattern commands.
"
Class {
	#name : 'OPOntoUMLPatternsModelMenuTest',
	#superclass : 'TestCase',
	#instVars : [
		'toolbarPresenter',
		'mockWorkbench',
		'projectController'
	],
	#category : 'OpenPonk-OntoUML-Patterns-Tests-Commands',
	#package : 'OpenPonk-OntoUML-Patterns-Tests',
	#tag : 'Commands'
}

{ #category : 'tests' }
OPOntoUMLPatternsModelMenuTest >> assertRelatorPatternCommand: aCommandClass rendersControllerCount: expectedControllerCount [

	| openedEditor patternModel material derivation derivationShape |
	openedEditor := self executePatternCommand: aCommandClass.
	patternModel := projectController project models first.
	self assert: openedEditor diagramController controllers size equals: expectedControllerCount.
	material := patternModel packagedElements detect: [ :eachElement |
			            (eachElement isKindOf: OPUMLAssociation) and: [
				            eachElement appliedStereotypes anySatisfy: [ :eachStereotype | eachStereotype class = OntoUMLMaterial ] ] ].
	derivation := patternModel packagedElements detect: [ :eachElement |
			              (eachElement isKindOf: OPUMLAssociation) and: [
				              eachElement appliedStereotypes anySatisfy: [ :eachStereotype | eachStereotype class = OntoUMLDerivation ] ] ].
	derivationShape := (openedEditor diagramController controllerForModel: derivation) diagramElement.
	self assert: derivationShape isRendered description: 'Derivation edge must be rendered on the diagram'.
	self assert: derivationShape isDerivation description: 'Derivation shape must recognize Derivation stereotype'.
	self assert: derivationShape source modelElement name equals: 'Relator'.
	self assert: derivationShape target modelElement identicalTo: material.
	self
		assert: derivationShape targetEndpointAnchor isNotNil
		description: 'Derivation edge must attach an endpoint anchor onto the material edge'
]

{ #category : 'tests' }
OPOntoUMLPatternsModelMenuTest >> executePatternCommand: aCommandClass [

	| umlPlugin testEditor openedEditor context command |
	umlPlugin := OPUmlClassEditorPlugin new.
	testEditor := (OPEditor on: umlPlugin)
		              workbench: mockWorkbench;
		              yourself.
	testEditor openEmptyModel: OntoUMLPatternController getEmptyModel.
	openedEditor := nil.
	(mockWorkbench stub openEditorOnDiagram: Any) will: [ :aDiagram |
			openedEditor := (OPEditor on: umlPlugin)
				                workbench: mockWorkbench;
				                yourself.
			openedEditor openEmptyModel: aDiagram modelElement.
			openedEditor diagramController
				canvasPresenter: OPHeadlessCanvasPresenter new;
				diagramElement: aDiagram.
			openedEditor ].
	context := CmdSimpleToolContext for: testEditor.
	command := aCommandClass new.
	command readParametersFromContext: context.
	command prepareFullExecutionInContext: context.
	command execute.
	^ openedEditor
]

{ #category : 'running' }
OPOntoUMLPatternsModelMenuTest >> setUp [

	super setUp.
	projectController := OPProjectController forProject: OPProject new.
	mockWorkbench := Mock new.
	mockWorkbench stub projectController willReturn: projectController.
	mockWorkbench stub workbench willReturn: mockWorkbench.
	mockWorkbench stub announcer willReturn: Announcer new.
	projectController workbench: mockWorkbench.
	toolbarPresenter := OPWorkbenchToolbar newApplication: SpApplication defaultApplication.
	toolbarPresenter owner: mockWorkbench
]

{ #category : 'running' }
OPOntoUMLPatternsModelMenuTest >> tearDown [
	toolbarPresenter := nil.
	mockWorkbench := nil.
	projectController := nil.
	super tearDown
]

{ #category : 'tests' }
OPOntoUMLPatternsModelMenuTest >> testAllPatternCommandsExposeActivationMetadataAndPatternClass [

	| commandClasses sortedCommands expectedIcon |
	commandClasses := OPOntoUMLPatternCommand subclasses.
	expectedIcon := OntoUMLIcons ontoumlIcon.
	self assert: commandClasses size equals: 14.
	self assert: OPOntoUMLPatternCommand isAbstract description: 'Base pattern command must be abstract'.
	self should: [ OPOntoUMLPatternCommand new patternClass ] raise: SubclassResponsibility.
	sortedCommands := commandClasses sorted: [ :firstClass :secondClass |
		                  firstClass modelMenuActivation menuItemOrder <= secondClass modelMenuActivation menuItemOrder ].
	self
		assert: (sortedCommands collect: [ :eachClass | eachClass modelMenuActivation menuItemOrder ] as: Array)
		equals: #( 10 20 30 40 50 60 70 80 90 100 110 120 130 140 ).
	sortedCommands do: [ :eachClass |
			| activation command |
			activation := eachClass modelMenuActivation.
			self assert: activation menuGroup equals: OPOntoUMLPatternMenuGroup.
			self deny: eachClass isAbstract description: 'Concrete pattern command must not be abstract'.
			command := eachClass new.
			self denyEmpty: command defaultMenuItemName.
			self assert: command defaultMenuIcon extent equals: expectedIcon extent.
			self assert: command defaultMenuIcon bits equals: expectedIcon bits.
			self
				assert: (command patternClass inheritsFrom: OntoUMLAbstractPattern)
				description: 'Pattern command must target an OntoUMLAbstractPattern subclass' ].
	self
		assertCollection: (commandClasses collect: [ :eachClass | eachClass new patternClass ])
		hasSameElements: OntoUMLAbstractPattern subclasses
]

{ #category : 'tests' }
OPOntoUMLPatternsModelMenuTest >> testExecuteCommandAddsPatternModelDiagramAnnouncesAndShowsElementsWithoutOrphanController [

	| umlPlugin testEditor umlPackage announcedModels announcedDiagrams openedDiagram openedEditor context command patternModel |
	umlPlugin := OPUmlClassEditorPlugin new.
	testEditor := (OPEditor on: umlPlugin)
		              workbench: mockWorkbench;
		              yourself.
	umlPackage := OntoUMLPatternController getEmptyModel.
	testEditor openEmptyModel: umlPackage.

	announcedModels := OrderedCollection new.
	announcedDiagrams := OrderedCollection new.
	openedDiagram := nil.
	openedEditor := nil.
	projectController project announcer
		when: OPModelAdded do: [ :announcement | announcedModels add: announcement model ] for: self;
		when: OPDiagramAdded do: [ :announcement | announcedDiagrams add: announcement diagram ] for: self.

	[
		(mockWorkbench stub openEditorOnDiagram: Any) will: [ :aDiagram |
				openedDiagram := aDiagram.
				openedEditor := (OPEditor on: umlPlugin)
					                workbench: mockWorkbench;
					                yourself.
				openedEditor openEmptyModel: aDiagram modelElement.
				openedEditor diagramController
					canvasPresenter: OPHeadlessCanvasPresenter new;
					diagramElement: aDiagram.
				openedEditor ].

		context := CmdSimpleToolContext for: testEditor.
		command := OPCharacterizationPatternCommand new.
		command readParametersFromContext: context.
		command prepareFullExecutionInContext: context.
		command execute.

		self assert: projectController project models size equals: 1.
		patternModel := projectController project models first.
		self assert: patternModel name equals: 'CharacterizationPattern Model'.
		self assert: projectController project diagrams size equals: 1.
		self assert: openedDiagram identicalTo: projectController project diagrams first.
		self assert: openedDiagram modelElement identicalTo: patternModel.
		self assertCollection: announcedModels hasSameElements: { patternModel }.
		self assertCollection: announcedDiagrams hasSameElements: { openedDiagram }.
		self assert: projectController controllers size equals: 2.
		self assert: openedEditor diagramController controllers size equals: 3 ] ensure: [
		projectController project announcer unsubscribe: self ]
]

{ #category : 'tests' }
OPOntoUMLPatternsModelMenuTest >> testExecuteGeneralRelatorPatternCommandRendersAndLayoutsDerivation [

	self assertRelatorPatternCommand: OPGeneralRelatorPatternCommand rendersControllerCount: 11
]

{ #category : 'tests' }
OPOntoUMLPatternsModelMenuTest >> testExecuteGenericRelatorPatternCommandRendersAndLayoutsDerivation [

	self assertRelatorPatternCommand: OPGenericRelatorPatternCommand rendersControllerCount: 7
]

{ #category : 'tests' }
OPOntoUMLPatternsModelMenuTest >> testPatternsSubMenuAbsentWithoutOntoUmlProfile [

	| umlPlugin testEditor plainPackage modelMenuItem patternsItems |
	umlPlugin := OPUmlClassEditorPlugin new.
	testEditor := (OPEditor on: umlPlugin)
		              workbench: mockWorkbench;
		              yourself.
	plainPackage := OPUMLPackage new name: 'Plain UML'.
	testEditor openEmptyModel: plainPackage.

	self
		deny: (OPCharacterizationPatternCommand canBeExecutedInEditor: testEditor)
		description: 'Pattern command must not be executable without OntoUML profile'.
	self
		deny: (OPOntoUMLPatternCommand canBeExecutedInEditor: testEditor)
		description: 'Abstract pattern command must never be executable'.

	toolbarPresenter focusedEditor: testEditor.
	modelMenuItem := toolbarPresenter menu menuGroups first menuItems detect: [ :eachMenuItem | eachMenuItem name = 'Model' ].
	patternsItems := modelMenuItem subMenu menuGroups flatCollect: [ :eachGroup |
		                 eachGroup menuItems select: [ :eachItem | eachItem name = 'Patterns' ] ].
	self assertEmpty: patternsItems
]

{ #category : 'tests' }
OPOntoUMLPatternsModelMenuTest >> testPatternsSubMenuContainsAllFourteenPatternsWhenOntoUmlProfileApplied [

	| umlPlugin testEditor umlPackage modelMenuItem patternsItems patternNames menuGroup expectedIcon |
	umlPlugin := OPUmlClassEditorPlugin new.
	testEditor := (OPEditor on: umlPlugin)
		              workbench: mockWorkbench;
		              yourself.
	umlPackage := OntoUMLPatternController getEmptyModel.
	testEditor openEmptyModel: umlPackage.

	self
		deny: (OPOntoUMLPatternCommand canBeExecutedInEditor: testEditor)
		description: 'Abstract base pattern command must not be executable even when OntoUML profile is applied'.
	expectedIcon := OntoUMLIcons ontoumlIcon.
	menuGroup := OPOntoUMLPatternMenuGroup new.
	self assert: menuGroup name equals: 'Patterns'.
	self assert: menuGroup order equals: 20.
	self assert: menuGroup icon extent equals: expectedIcon extent.
	self assert: menuGroup icon bits equals: expectedIcon bits.

	toolbarPresenter focusedEditor: testEditor.
	modelMenuItem := toolbarPresenter menu menuGroups first menuItems detect: [ :eachMenuItem | eachMenuItem name = 'Model' ].
	patternsItems := modelMenuItem subMenu menuGroups flatCollect: [ :eachGroup |
		                 eachGroup menuItems select: [ :eachItem | eachItem name = 'Patterns' ] ].
	self assert: patternsItems size equals: 1.
	patternNames := patternsItems first subMenu menuGroups flatCollect: [ :eachGroup |
		                eachGroup menuItems collect: [ :eachItem | eachItem name ] ].
	self
		assert: patternNames asArray
		equals: #( 'Characterisation pattern' 'Formal relation pattern' 'General relator pattern' 'Generalization category pattern'
			   'Generalization mixin pattern' 'Generalization rolemixin pattern' 'Generic relator pattern' 'Partition category pattern'
			   'Partition mode pattern' 'Partition phase pattern' 'Partition relator pattern' 'Partition rolemixin pattern'
			   'Partition role pattern' 'Partition subkind pattern' )
]
