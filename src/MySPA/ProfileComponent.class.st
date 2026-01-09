Class {
	#name : 'ProfileComponent',
	#superclass : 'Object',
	#category : 'MySPA',
	#package : 'MySPA'
}

{ #category : 'rendering' }
ProfileComponent >> renderContentOn: html [
    html heading: 'Profile'.
    html paragraph: 'This is the profile page—still no full reload!'

]
