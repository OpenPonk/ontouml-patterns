"
I represent the OntoUML Category Partition pattern. I generate a model where a Category is divided into a disjoint and complete generalization set of specific subtypes.
"
Class {
	#name : 'PartitionCategoryPattern',
	#superclass : 'OntoUMLAbstractPattern',
	#category : 'OpenPonk-OntoUML-Patterns-Patterns',
	#package : 'OpenPonk-OntoUML-Patterns',
	#tag : 'Patterns'
}

{ #category : 'model creation' }
PartitionCategoryPattern class >> getModel [

	^ self createPartitionModelWithGeneral: OntoUMLCategory specific: OntoUMLCategory
]
