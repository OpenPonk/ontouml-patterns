"
I represent the OntoUML RoleMixin Partition pattern. I generate a model where a RoleMixin is divided into a disjoint generalization set of specific sub-role mixins.
"
Class {
	#name : 'PartitionRoleMixinPattern',
	#superclass : 'OntoUMLAbstractPattern',
	#category : 'OpenPonk-OntoUML-Patterns-Patterns',
	#package : 'OpenPonk-OntoUML-Patterns',
	#tag : 'Patterns'
}

{ #category : 'model creation' }
PartitionRoleMixinPattern class >> getModel [

	^ self createPartitionModelWithGeneral: OntoUMLRoleMixin specific: OntoUMLRoleMixin
]
