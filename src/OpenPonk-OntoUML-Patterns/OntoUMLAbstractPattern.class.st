"
I am the abstract base class for programmatic OntoUML modeling patterns. I provide utility methods to generate standard structural models, instantiate stereotyped classes, and create associations or generalizations.
"
Class {
	#name : 'OntoUMLAbstractPattern',
	#superclass : 'Object',
	#category : 'OpenPonk-OntoUML-Patterns-Patterns',
	#package : 'OpenPonk-OntoUML-Patterns',
	#tag : 'Patterns'
}

{ #category : 'model creation' }
OntoUMLAbstractPattern class >> addRelatorAssociationsFor: aRelator between: firstEndurant and: secondEndurant to: aModel [

	| mediationA mediationB material derivation |
	mediationA := self createAssociationFrom: aRelator to: firstEndurant with: OntoUMLMediation new.
	mediationB := self createAssociationFrom: aRelator to: secondEndurant with: OntoUMLMediation new.
	material := self createAssociationFrom: firstEndurant to: secondEndurant with: OntoUMLMaterial new.
	derivation := self createAssociationFrom: aRelator to: material with: OntoUMLDerivation new.
	aModel packagedElements
		add: mediationA;
		add: mediationB;
		add: material;
		add: derivation
]

{ #category : 'model creation' }
OntoUMLAbstractPattern class >> createAssociationFrom: aSource to: aEnd [

	| association |
	association := OPUMLAssociation new.
	OPUMLProperty new
		name: '';
		lowerValue: (OPUMLLiteralInteger new value: 1);
		upperValue: (OPUMLLiteralUnlimitedNatural new value: 1);
		owningAssociation: association;
		type: aSource.
	OPUMLProperty new
		name: '';
		lowerValue: (OPUMLLiteralInteger new value: 1);
		upperValue: (OPUMLLiteralUnlimitedNatural new value: 1);
		owningAssociation: association;
		type: aEnd.
	association memberEnds addAll: association ownedEnds.
	^ association
]

{ #category : 'model creation' }
OntoUMLAbstractPattern class >> createAssociationFrom: aSource to: aEnd with: aStereotype [ 
	| association |
	association := self createAssociationFrom: aSource to: aEnd.
	association applyStereotype: aStereotype.
	^ association.
]

{ #category : 'model creation' }
OntoUMLAbstractPattern class >> createClass: aName withStereotype: aStereotype [
	| result |
	result := OPUMLClass new.
	result applyStereotype: aStereotype new.
	result name: aName.
	^ result.
]

{ #category : 'model creation' }
OntoUMLAbstractPattern class >> createGeneralizationFor: aGeneral withSpecific: aSpecific [
	| generalization |
	generalization := OPUMLGeneralization new.
	generalization general: aGeneral;
	specific: aSpecific.
	^ generalization.
]

{ #category : 'model creation' }
OntoUMLAbstractPattern class >> createGeneralizationModelWithGeneral: aGeneralStereotype specifics: aCollection [

	| model general |
	model := self createModel.
	general := self createClass: 'General' withStereotype: aGeneralStereotype.
	model packagedElements add: general.
	aCollection do: [ :each |
			| specific |
			specific := self createClass: each key withStereotype: each value.
			self createGeneralizationFor: general withSpecific: specific.
			model packagedElements add: specific ].
	^ model
]

{ #category : 'model creation' }
OntoUMLAbstractPattern class >> createModel [

	| model |
	model := OntoUMLPatternController getEmptyModel.
	model name: self name asString , ' Model'.
	^ model
]

{ #category : 'model creation' }
OntoUMLAbstractPattern class >> createPartitionModelWithGeneral: aGeneralStereotype specific: aSpecificStereotype [

	| model general specificA specificB generalizationA generalizationB generalizationSet |
	model := self createModel.
	general := self createClass: 'General' withStereotype: aGeneralStereotype.
	specificA := self createClass: 'SpecificA' withStereotype: aSpecificStereotype.
	specificB := self createClass: 'SpecificB' withStereotype: aSpecificStereotype.
	generalizationA := self createGeneralizationFor: general withSpecific: specificA.
	generalizationB := self createGeneralizationFor: general withSpecific: specificB.
	generalizationSet := OPUMLGeneralizationSet new.
	generalizationSet isDisjoint: true.
	generalizationSet isCovering: true.
	generalizationSet generalizations: {
			generalizationA.
			generalizationB }.
	model packagedElements
		add: general;
		add: specificA;
		add: specificB;
		add: generalizationSet.
	^ model
]

{ #category : 'model creation' }
OntoUMLAbstractPattern class >> getModel [
	self subclassResponsibility.
]
