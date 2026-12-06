"
I represent the OntoUML Role Partition pattern. I generate a model where a Role is divided into a disjoint generalization set of specific sub-roles.
"
Class {
	#name : 'PartitionRolePattern',
	#superclass : 'OntoUMLAbstractPattern',
	#category : 'OpenPonk-OntoUML-Patterns-Patterns',
	#package : 'OpenPonk-OntoUML-Patterns',
	#tag : 'Patterns'
}

{ #category : 'model creation' }
PartitionRolePattern class >> getModel [

	^ self createPartitionModelWithGeneral: OntoUMLKind specific: OntoUMLRole
]
