"
I represent the OntoUML Mixin Generalization pattern. I generate a model where a semi-rigid Mixin acts as a general classifier for multiple specific classes of different kinds.
"
Class {
	#name : 'GeneralizationMixinPattern',
	#superclass : 'OntoUMLAbstractPattern',
	#category : 'OpenPonk-OntoUML-Patterns-Patterns',
	#package : 'OpenPonk-OntoUML-Patterns',
	#tag : 'Patterns'
}

{ #category : 'model creation' }
GeneralizationMixinPattern class >> getModel [

	| model general specificA specificB |
	model := OntoUMLPatternController getEmptyModel.
	model name: self name asString , ' Model'.
	general := self createClass: 'General' withStereotype: OntoUMLMixin.
	specificA := self createClass: 'Rigid type' withStereotype: OntoUMLKind.
	specificB := self createClass: 'Non-rigid type' withStereotype: OntoUMLRoleMixin.
	self createGeneralizationFor: general withSpecific: specificA.
	self createGeneralizationFor: general withSpecific: specificB.
	model packagedElements
		add: general;
		add: specificA;
		add: specificB.
	^ model
]
