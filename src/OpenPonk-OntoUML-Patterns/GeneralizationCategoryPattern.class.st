"
I represent the OntoUML Category Generalization pattern. I generate a model where a rigid Category provides essential properties to multiple specific rigid sortals.
"
Class {
	#name : 'GeneralizationCategoryPattern',
	#superclass : 'OntoUMLAbstractPattern',
	#category : 'OpenPonk-OntoUML-Patterns-Patterns',
	#package : 'OpenPonk-OntoUML-Patterns',
	#tag : 'Patterns'
}

{ #category : 'model creation' }
GeneralizationCategoryPattern class >> getModel [

	^ self createGeneralizationModelWithGeneral: OntoUMLCategory specifics: {
			  ('SpecificA' -> OntoUMLKind).
			  ('SpecificB' -> OntoUMLCategory) }
]
