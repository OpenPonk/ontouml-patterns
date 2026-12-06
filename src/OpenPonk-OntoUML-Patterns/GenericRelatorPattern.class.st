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

	| model endurantA endurantB relator |
	model := self createModel.
	endurantA := self createClass: 'EndurantA' withStereotype: OntoUMLKind.
	endurantB := self createClass: 'EndurantB' withStereotype: OntoUMLKind.
	relator := self createClass: 'Relator' withStereotype: OntoUMLRelator.
	model packagedElements
		add: endurantA;
		add: relator;
		add: endurantB.
	self
		addRelatorAssociationsFor: relator
		between: endurantA
		and: endurantB
		to: model.
	^ model
]
