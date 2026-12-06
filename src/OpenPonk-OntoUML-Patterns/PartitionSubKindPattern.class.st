"
I represent the OntoUML SubKind Partition pattern. I generate a model where a rigid sortal (such as a Kind) is divided into a disjoint generalization set of SubKinds.
"
Class {
	#name : 'PartitionSubKindPattern',
	#superclass : 'OntoUMLAbstractPattern',
	#category : 'OpenPonk-OntoUML-Patterns-Patterns',
	#package : 'OpenPonk-OntoUML-Patterns',
	#tag : 'Patterns'
}

{ #category : 'model creation' }
PartitionSubKindPattern class >> getModel [

	^ self createPartitionModelWithGeneral: OntoUMLKind specific: OntoUMLSubKind
]
