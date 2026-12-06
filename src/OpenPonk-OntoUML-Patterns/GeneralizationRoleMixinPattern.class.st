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

	^ self createGeneralizationModelWithGeneral: OntoUMLRoleMixin specifics: {
			  ('Role/RoleMixinA' -> OntoUMLRole).
			  ('Role/RoleMixinB' -> OntoUMLRoleMixin) }
]
