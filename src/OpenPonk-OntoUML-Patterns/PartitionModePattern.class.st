"
I represent the OntoUML Mode Partition pattern. I generate a model where a Mode is divided into a disjoint generalization set of specific sub-modes.
"
Class {
	#name : 'PartitionModePattern',
	#superclass : 'OntoUMLAbstractPattern',
	#category : 'OpenPonk-OntoUML-Patterns-Patterns',
	#package : 'OpenPonk-OntoUML-Patterns',
	#tag : 'Patterns'
}

{ #category : 'model creation' }
PartitionModePattern class >> getModel [

	^ self createPartitionModelWithGeneral: OntoUMLMode specific: OntoUMLMode
]
