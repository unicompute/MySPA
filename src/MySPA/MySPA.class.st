Class {
	#name : 'MySPA',
	#superclass : 'WAComponent',
	#instVars : [
		'currentView'
	],
	#category : 'MySPA',
	#package : 'MySPA'
}

{ #category : 'initialization' }
MySPA >> initialize [

	super initialize.
	currentView := #home
]

{ #category : 'rendering' }
MySPA >> renderContentOn: html [

	html anchor
		callback: [ currentView := #home ];
		with: 'Home'.
	html space.
	html anchor
		callback: [ currentView := #profile ];
		with: 'Profile'.

	html horizontalRule.
	currentView == #home ifTrue: [ html render: HomeComponent new ].
	currentView == #profile ifTrue: [ html render: ProfileComponent new ]
]

{ #category : 'rendering' }
MySPA >> renderViewOn: html [

	currentView == #home ifTrue: [ html render: HomeComponent new ].
	currentView == #profile ifTrue: [ html render: ProfileComponent new ]
]
