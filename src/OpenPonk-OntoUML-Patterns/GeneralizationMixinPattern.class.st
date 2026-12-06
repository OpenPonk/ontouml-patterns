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

	^ self createGeneralizationModelWithGeneral: OntoUMLMixin specifics: {
			  ('Rigid type' -> OntoUMLKind).
			  ('Non-rigid type' -> OntoUMLRoleMixin) }
]
