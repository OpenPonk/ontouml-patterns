"
I represent a generic OntoUML Relator pattern. I generate a standard structural template for material relations and their deriving relators.
"
Class {
	#name : 'GenericRelatorPattern',
	#superclass : 'OntoUMLAbstractPattern',
	#category : 'OpenPonk-OntoUML-Patterns-Patterns',
	#package : 'OpenPonk-OntoUML-Patterns',
	#tag : 'Patterns'
}

{ #category : 'model creation' }
GenericRelatorPattern class >> getModel [

	| model endurantA endurantB relator mediationA mediationB material derivation |
	model := OntoUMLPatternController getEmptyModel.
	model name: self name asString , ' Model'.
	endurantA := self createClass: 'EndurantA' withStereotype: OntoUMLKind.
	endurantB := self createClass: 'EndurantB' withStereotype: OntoUMLKind.
	relator := self createClass: 'Relator' withStereotype: OntoUMLRelator.
	mediationA := self createAssociationFrom: relator to: endurantA with: OntoUMLMediation new.
	mediationB := self createAssociationFrom: relator to: endurantB with: OntoUMLMediation new.
	material := self createAssociationFrom: endurantA to: endurantB with: OntoUMLMaterial new.
	derivation := self createAssociationFrom: relator to: material with: OntoUMLDerivation new.
	model packagedElements
		add: endurantA;
		add: relator;
		add: endurantB;
		add: mediationA;
		add: mediationB;
		add: material;
		add: derivation.
	^ model
]
