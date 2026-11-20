"
I represent the OntoUML RoleMixin Generalization pattern. I generate a model where an anti-rigid RoleMixin abstracts shared relational properties of multiple specific Roles.
"
Class {
	#name : 'GeneralizationRoleMixinPattern',
	#superclass : 'OntoUMLAbstractPattern',
	#category : 'OpenPonk-OntoUML-Patterns-Patterns',
	#package : 'OpenPonk-OntoUML-Patterns',
	#tag : 'Patterns'
}

{ #category : 'model creation' }
GeneralizationRoleMixinPattern class >> getModel [

	| model general specificA specificB |
	model := OntoUMLPatternController getEmptyModel.
	model name: self name asString , ' Model'.
	general := self createClass: 'General' withStereotype: OntoUMLRoleMixin.
	specificA := self createClass: 'Role/RoleMixinA' withStereotype: OntoUMLRole.
	specificB := self createClass: 'Role/RoleMixinB' withStereotype: OntoUMLRoleMixin.
	self createGeneralizationFor: general withSpecific: specificA.
	self createGeneralizationFor: general withSpecific: specificB.
	model packagedElements
		add: general;
		add: specificA;
		add: specificB.
	^ model
]
