"
Verifies model generation, stereotypes, associations, generalizations, generalization sets, and profile application across all OntoUML ontology design patterns.
"
Class {
	#name : 'OntoUMLPatternsTest',
	#superclass : 'TestCase',
	#category : 'OpenPonk-OntoUML-Patterns-Tests-Patterns',
	#package : 'OpenPonk-OntoUML-Patterns-Tests',
	#tag : 'Patterns'
}

{ #category : 'helpers' }
OntoUMLPatternsTest >> assertAssociation: anAssociation from: sourceName to: targetName stereotype: stereotypeClass [

	self assert: anAssociation ownedEnds size equals: 2.
	self assert: anAssociation memberEnds size equals: 2.
	self assert: anAssociation ownedEnds first type name equals: sourceName.
	self assert: anAssociation ownedEnds second type name equals: targetName.
	anAssociation ownedEnds do: [ :eachEnd |
			self assert: eachEnd name equals: ''.
			self assert: eachEnd lowerValue value equals: 1.
			self assert: eachEnd upperValue value equals: 1 ].
	stereotypeClass ifNil: [ self assertEmpty: anAssociation appliedStereotypes ] ifNotNil: [
			self assert: anAssociation appliedStereotypes size equals: 1.
			self assert: anAssociation appliedStereotypes first class equals: stereotypeClass ]
]

{ #category : 'helpers' }
OntoUMLPatternsTest >> assertClassesIn: aModel matchSpecs: classSpecs [

	| classes |
	classes := aModel packagedElements select: [ :eachElement | eachElement isKindOf: OPUMLClass ].
	self assert: classes size equals: classSpecs size.
	classSpecs do: [ :eachSpec |
			| matchingClass |
			matchingClass := classes detect: [ :eachClass | eachClass name = eachSpec first ].
			self assert: matchingClass appliedStereotypes size equals: 1.
			self assert: matchingClass appliedStereotypes first class equals: eachSpec second ]
]

{ #category : 'helpers' }
OntoUMLPatternsTest >> assertDerivation: anAssociation from: expectedSource to: expectedTarget [

	self assert: anAssociation ownedEnds size equals: 2.
	self assert: anAssociation memberEnds size equals: 2.
	self assert: anAssociation ownedEnds first type identicalTo: expectedSource.
	self assert: anAssociation ownedEnds second type identicalTo: expectedTarget.
	anAssociation ownedEnds do: [ :eachEnd |
			self assert: eachEnd name equals: ''.
			self assert: eachEnd lowerValue value equals: 1.
			self assert: eachEnd upperValue value equals: 1 ].
	self assert: anAssociation appliedStereotypes size equals: 1.
	self assert: anAssociation appliedStereotypes first class equals: OntoUMLDerivation
]

{ #category : 'helpers' }
OntoUMLPatternsTest >> assertGeneralizationOf: specificClass to: generalName [

	| generalization |
	self assert: specificClass generalizations size equals: 1.
	generalization := specificClass generalizations first.
	self assert: generalization specific identicalTo: specificClass.
	self assert: generalization general name equals: generalName
]

{ #category : 'helpers' }
OntoUMLPatternsTest >> assertPartitionPattern: aPatternClass generalStereotype: generalStereotypeClass specificStereotype: specificStereotypeClass [

	| model specificA specificB generalizationSets generalizationSet |
	model := aPatternClass getModel.
	self assertValidPatternModel: model forPatternClass: aPatternClass.
	self assertClassesIn: model matchSpecs: {
			{
				'General'.
				generalStereotypeClass }.
			{
				'SpecificA'.
				specificStereotypeClass }.
			{
				'SpecificB'.
				specificStereotypeClass } }.
	self assertEmpty: (model packagedElements select: [ :eachElement | eachElement isKindOf: OPUMLAssociation ]).
	specificA := self classNamed: 'SpecificA' in: model.
	specificB := self classNamed: 'SpecificB' in: model.
	self assertGeneralizationOf: specificA to: 'General'.
	self assertGeneralizationOf: specificB to: 'General'.
	generalizationSets := model packagedElements select: [ :eachElement | eachElement isKindOf: OPUMLGeneralizationSet ].
	self assert: generalizationSets size equals: 1.
	generalizationSet := generalizationSets first.
	self assert: generalizationSet isDisjoint description: 'Partition generalization set must be disjoint'.
	self assert: generalizationSet isCovering description: 'Partition generalization set must be covering'.
	self assertCollection: generalizationSet generalizations hasSameElements: {
			specificA generalizations first.
			specificB generalizations first }
]

{ #category : 'helpers' }
OntoUMLPatternsTest >> assertValidPatternModel: aModel forPatternClass: aPatternClass [

	self assert: aModel class equals: OPUMLPackage.
	self assert: aModel name class equals: ByteString.
	self assert: aModel name equals: aPatternClass name asString , ' Model'.
	self assert: aModel profileApplications size equals: 1.
	self assert: aModel profileApplications first appliedProfile equals: OntoUMLProfileFactory profile.
	self assertEmpty: (aModel packagedElements select: [ :eachElement | eachElement isKindOf: OPUMLGeneralization ])
]

{ #category : 'helpers' }
OntoUMLPatternsTest >> classNamed: aName in: aModel [

	^ aModel packagedElements detect: [ :eachElement | (eachElement isKindOf: OPUMLClass) and: [ eachElement name = aName ] ]
]

{ #category : 'tests' }
OntoUMLPatternsTest >> testAbstractPatternHelpersAndSubclassResponsibility [

	| sourceClass targetClass plainAssociation stereotypedAssociation generalization |
	sourceClass := OntoUMLAbstractPattern createClass: 'Person' withStereotype: OntoUMLKind.
	targetClass := OntoUMLAbstractPattern createClass: 'Student' withStereotype: OntoUMLRole.
	self assert: sourceClass name equals: 'Person'.
	self assert: sourceClass appliedStereotypes size equals: 1.
	self assert: sourceClass appliedStereotypes first class equals: OntoUMLKind.
	plainAssociation := OntoUMLAbstractPattern createAssociationFrom: sourceClass to: targetClass.
	self
		assertAssociation: plainAssociation
		from: 'Person'
		to: 'Student'
		stereotype: nil.
	stereotypedAssociation := OntoUMLAbstractPattern createAssociationFrom: sourceClass to: targetClass with: OntoUMLMediation new.
	self
		assertAssociation: stereotypedAssociation
		from: 'Person'
		to: 'Student'
		stereotype: OntoUMLMediation.
	generalization := OntoUMLAbstractPattern createGeneralizationFor: sourceClass withSpecific: targetClass.
	self assert: generalization general identicalTo: sourceClass.
	self assert: generalization specific identicalTo: targetClass.
	self assertCollection: targetClass generalizations hasSameElements: { generalization }.
	self should: [ OntoUMLAbstractPattern getModel ] raise: SubclassResponsibility
]

{ #category : 'tests' }
OntoUMLPatternsTest >> testCharacterizationPatternModel [

	| model associations |
	model := CharacterizationPattern getModel.
	self assertValidPatternModel: model forPatternClass: CharacterizationPattern.
	self assertClassesIn: model matchSpecs: {
			{
				'Mode'.
				OntoUMLMode }.
			{
				'Characterized'.
				OntoUMLKind } }.
	associations := model packagedElements select: [ :eachElement | eachElement isKindOf: OPUMLAssociation ].
	self assert: associations size equals: 1.
	self
		assertAssociation: associations first
		from: 'Characterized'
		to: 'Mode'
		stereotype: OntoUMLCharacterization
]

{ #category : 'tests' }
OntoUMLPatternsTest >> testFormalRelationPatternModel [

	| model associations |
	model := FormalRelationPattern getModel.
	self assertValidPatternModel: model forPatternClass: FormalRelationPattern.
	self assertClassesIn: model matchSpecs: {
			{
				'Endurant/Moment A'.
				OntoUMLKind }.
			{
				'Endurant/Moment B'.
				OntoUMLKind } }.
	associations := model packagedElements select: [ :eachElement | eachElement isKindOf: OPUMLAssociation ].
	self assert: associations size equals: 1.
	self
		assertAssociation: associations first
		from: 'Endurant/Moment A'
		to: 'Endurant/Moment B'
		stereotype: OntoUMLDomainFormal
]

{ #category : 'tests' }
OntoUMLPatternsTest >> testGeneralRelatorPatternModel [

	| model associations mediations materials derivations relator |
	model := GeneralRelatorPattern getModel.
	self assertValidPatternModel: model forPatternClass: GeneralRelatorPattern.
	self assertClassesIn: model matchSpecs: {
			{
				'GeneralA'.
				OntoUMLKind }.
			{
				'GeneralB'.
				OntoUMLKind }.
			{
				'SpecificA'.
				OntoUMLRole }.
			{
				'SpecificB'.
				OntoUMLRole }.
			{
				'Relator'.
				OntoUMLRelator } }.
	self assertGeneralizationOf: (self classNamed: 'SpecificA' in: model) to: 'GeneralA'.
	self assertGeneralizationOf: (self classNamed: 'SpecificB' in: model) to: 'GeneralB'.
	relator := self classNamed: 'Relator' in: model.
	associations := model packagedElements select: [ :eachElement | eachElement isKindOf: OPUMLAssociation ].
	self assert: associations size equals: 4.
	mediations := associations select: [ :eachAssociation | eachAssociation appliedStereotypes first class = OntoUMLMediation ].
	materials := associations select: [ :eachAssociation | eachAssociation appliedStereotypes first class = OntoUMLMaterial ].
	derivations := associations select: [ :eachAssociation | eachAssociation appliedStereotypes first class = OntoUMLDerivation ].
	self assert: mediations size equals: 2.
	self assert: materials size equals: 1.
	self assert: derivations size equals: 1.
	self
		assertAssociation: mediations first
		from: 'Relator'
		to: 'SpecificA'
		stereotype: OntoUMLMediation.
	self
		assertAssociation: mediations second
		from: 'Relator'
		to: 'SpecificB'
		stereotype: OntoUMLMediation.
	self
		assertAssociation: materials first
		from: 'SpecificA'
		to: 'SpecificB'
		stereotype: OntoUMLMaterial.
	self assertDerivation: derivations first from: relator to: materials first
]

{ #category : 'tests' }
OntoUMLPatternsTest >> testGeneralizationCategoryPatternModel [

	| model |
	model := GeneralizationCategoryPattern getModel.
	self assertValidPatternModel: model forPatternClass: GeneralizationCategoryPattern.
	self assertClassesIn: model matchSpecs: {
			{
				'General'.
				OntoUMLCategory }.
			{
				'SpecificA'.
				OntoUMLKind }.
			{
				'SpecificB'.
				OntoUMLCategory } }.
	self assertGeneralizationOf: (self classNamed: 'SpecificA' in: model) to: 'General'.
	self assertGeneralizationOf: (self classNamed: 'SpecificB' in: model) to: 'General'
]

{ #category : 'tests' }
OntoUMLPatternsTest >> testGeneralizationMixinPatternModel [

	| model |
	model := GeneralizationMixinPattern getModel.
	self assertValidPatternModel: model forPatternClass: GeneralizationMixinPattern.
	self assertClassesIn: model matchSpecs: {
			{
				'General'.
				OntoUMLMixin }.
			{
				'Rigid type'.
				OntoUMLKind }.
			{
				'Non-rigid type'.
				OntoUMLRoleMixin } }.
	self assertGeneralizationOf: (self classNamed: 'Rigid type' in: model) to: 'General'.
	self assertGeneralizationOf: (self classNamed: 'Non-rigid type' in: model) to: 'General'
]

{ #category : 'tests' }
OntoUMLPatternsTest >> testGeneralizationRoleMixinPatternModel [

	| model |
	model := GeneralizationRoleMixinPattern getModel.
	self assertValidPatternModel: model forPatternClass: GeneralizationRoleMixinPattern.
	self assertClassesIn: model matchSpecs: {
			{
				'General'.
				OntoUMLRoleMixin }.
			{
				'Role/RoleMixinA'.
				OntoUMLRole }.
			{
				'Role/RoleMixinB'.
				OntoUMLRoleMixin } }.
	self assertGeneralizationOf: (self classNamed: 'Role/RoleMixinA' in: model) to: 'General'.
	self assertGeneralizationOf: (self classNamed: 'Role/RoleMixinB' in: model) to: 'General'
]

{ #category : 'tests' }
OntoUMLPatternsTest >> testGenericRelatorPatternModel [

	| model associations mediations materials derivations relator |
	model := GenericRelatorPattern getModel.
	self assertValidPatternModel: model forPatternClass: GenericRelatorPattern.
	self assertClassesIn: model matchSpecs: {
			{
				'EndurantA'.
				OntoUMLKind }.
			{
				'EndurantB'.
				OntoUMLKind }.
			{
				'Relator'.
				OntoUMLRelator } }.
	relator := self classNamed: 'Relator' in: model.
	associations := model packagedElements select: [ :eachElement | eachElement isKindOf: OPUMLAssociation ].
	self assert: associations size equals: 4.
	mediations := associations select: [ :eachAssociation | eachAssociation appliedStereotypes first class = OntoUMLMediation ].
	materials := associations select: [ :eachAssociation | eachAssociation appliedStereotypes first class = OntoUMLMaterial ].
	derivations := associations select: [ :eachAssociation | eachAssociation appliedStereotypes first class = OntoUMLDerivation ].
	self assert: mediations size equals: 2.
	self assert: materials size equals: 1.
	self assert: derivations size equals: 1.
	self
		assertAssociation: mediations first
		from: 'Relator'
		to: 'EndurantA'
		stereotype: OntoUMLMediation.
	self
		assertAssociation: mediations second
		from: 'Relator'
		to: 'EndurantB'
		stereotype: OntoUMLMediation.
	self
		assertAssociation: materials first
		from: 'EndurantA'
		to: 'EndurantB'
		stereotype: OntoUMLMaterial.
	self assertDerivation: derivations first from: relator to: materials first
]

{ #category : 'tests' }
OntoUMLPatternsTest >> testPartitionCategoryPatternModel [

	self assertPartitionPattern: PartitionCategoryPattern generalStereotype: OntoUMLCategory specificStereotype: OntoUMLCategory
]

{ #category : 'tests' }
OntoUMLPatternsTest >> testPartitionModePatternModel [

	self assertPartitionPattern: PartitionModePattern generalStereotype: OntoUMLMode specificStereotype: OntoUMLMode
]

{ #category : 'tests' }
OntoUMLPatternsTest >> testPartitionPhasePatternModel [

	self assertPartitionPattern: PartitionPhasePattern generalStereotype: OntoUMLKind specificStereotype: OntoUMLPhase
]

{ #category : 'tests' }
OntoUMLPatternsTest >> testPartitionRelatorPatternModel [

	self assertPartitionPattern: PartitionRelatorPattern generalStereotype: OntoUMLRelator specificStereotype: OntoUMLRelator
]

{ #category : 'tests' }
OntoUMLPatternsTest >> testPartitionRoleMixinPatternModel [

	self assertPartitionPattern: PartitionRoleMixinPattern generalStereotype: OntoUMLRoleMixin specificStereotype: OntoUMLRoleMixin
]

{ #category : 'tests' }
OntoUMLPatternsTest >> testPartitionRolePatternModel [

	self assertPartitionPattern: PartitionRolePattern generalStereotype: OntoUMLKind specificStereotype: OntoUMLRole
]

{ #category : 'tests' }
OntoUMLPatternsTest >> testPartitionSubKindPatternModel [

	self assertPartitionPattern: PartitionSubKindPattern generalStereotype: OntoUMLKind specificStereotype: OntoUMLSubKind
]

{ #category : 'tests' }
OntoUMLPatternsTest >> testPatternControllerProfileAndEmptyModel [

	| emptyModel customPackage |
	self assert: OntoUMLPatternController profile equals: OntoUMLProfileFactory profile.
	emptyModel := OntoUMLPatternController getEmptyModel.
	self assert: emptyModel class equals: OPUMLPackage.
	self assert: emptyModel name equals: 'OntoUML Pattern Model'.
	self assertEmpty: emptyModel packagedElements.
	self assert: emptyModel profileApplications size equals: 1.
	self assert: emptyModel profileApplications first appliedProfile equals: OntoUMLProfileFactory profile.
	customPackage := OPUMLPackage new name: 'Custom'.
	OntoUMLPatternController applyProfileTo: customPackage.
	self assert: customPackage profileApplications size equals: 1.
	self assert: customPackage profileApplications first appliedProfile equals: OntoUMLProfileFactory profile
]
