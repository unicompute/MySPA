Class {
	#name : 'HomeComponent',
	#superclass : 'Object',
	#category : 'MySPA',
	#package : 'MySPA'
}

{ #category : 'rendering' }
HomeComponent >> renderContentOn: html [
    html heading: 'Welcome to the Seaside SPA'.
    html paragraph: 'Use the toolbar to switch pages without reloading.'

]
