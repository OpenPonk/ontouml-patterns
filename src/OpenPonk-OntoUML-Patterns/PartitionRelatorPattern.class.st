"
I represent the OntoUML Relator Partition pattern. I generate a model where a Relator is divided into a disjoint generalization set of specific sub-relators.
"
Class {
	#name : 'PartitionRelatorPattern',
	#superclass : 'OntoUMLAbstractPattern',
	#category : 'OpenPonk-OntoUML-Patterns-Patterns',
	#package : 'OpenPonk-OntoUML-Patterns',
	#tag : 'Patterns'
}

{ #category : 'model creation' }
PartitionRelatorPattern class >> getModel [

	^ self createPartitionModelWithGeneral: OntoUMLRelator specific: OntoUMLRelator
]
