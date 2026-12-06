"
I represent a general OntoUML Relator pattern. I generate a structural model where a central relator entity connects to multiple mediated entities via mediation relations.
"
Class {
	#name : 'GeneralRelatorPattern',
	#superclass : 'OntoUMLAbstractPattern',
	#category : 'OpenPonk-OntoUML-Patterns-Patterns',
	#package : 'OpenPonk-OntoUML-Patterns',
	#tag : 'Patterns'
}

{ #category : 'model creation' }
GeneralRelatorPattern class >> getModel [

	| model generalA generalB roleA roleB relator mediationA mediationB material derivation |
	model := OntoUMLPatternController getEmptyModel.
	model name: self name asString , ' Model'.
	generalA := self createClass: 'GeneralA' withStereotype: OntoUMLKind.
	generalB := self createClass: 'GeneralB' withStereotype: OntoUMLKind.
	roleA := self createClass: 'SpecificA' withStereotype: OntoUMLRole.
	roleB := self createClass: 'SpecificB' withStereotype: OntoUMLRole.
	relator := self createClass: 'Relator' withStereotype: OntoUMLRelator.
	mediationA := self createAssociationFrom: relator to: roleA with: OntoUMLMediation new.
	mediationB := self createAssociationFrom: relator to: roleB with: OntoUMLMediation new.
	material := self createAssociationFrom: roleA to: roleB with: OntoUMLMaterial new.
	derivation := self createAssociationFrom: relator to: material with: OntoUMLDerivation new.
	self createGeneralizationFor: generalA withSpecific: roleA.
	self createGeneralizationFor: generalB withSpecific: roleB.
	model packagedElements
		add: generalA;
		add: roleA;
		add: relator;
		add: roleB;
		add: generalB;
		add: mediationA;
		add: mediationB;
		add: material;
		add: derivation.
	^ model
]
