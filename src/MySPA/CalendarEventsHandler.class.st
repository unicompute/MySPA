Class {
	#name : 'CalendarEventsHandler',
	#superclass : 'WARestfulHandler',
	#category : 'MySPA',
	#package : 'MySPA'
}

{ #category : 'class initialization' }
CalendarEventsHandler class >> initialize [
	"self initialize"

	WAAdmin defaultDispatcher register: self new at: 'rest/events'
]

{ #category : 'request handling' }
CalendarEventsHandler >> handleGet: request [
	"answer JSON"

	| json |
	json := Array with: (Dictionary new
			         at: 'title' put: 'Seaside sprint';
			         at: 'start' put: '2025-06-09T10:00:00';
			         at: 'end' put: '2025-06-09T16:00:00';
			         yourself).
	request respond: [ :res |
			res contentType: WAMimeType applicationJson.
			res nextPutAll: (STONJSON toStringPretty: json) ]
]
