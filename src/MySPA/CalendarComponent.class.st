Class {
	#name : 'CalendarComponent',
	#superclass : 'WAComponent',
	#category : 'MySPA',
	#package : 'MySPA'
}

{ #category : 'class initialization' }
CalendarComponent class >> initialize [
    "self initialize"
    WAAdmin register: self asApplicationAt: 'spa'

]

{ #category : 'scripting' }
CalendarComponent >> calendarScript [

	^ 'function initCal() {
         const el = document.getElementById("cal");
         if (!el) return;
         el.innerHTML = "";                       // remove old nodes
         new FullCalendar.Calendar(el, {
             initialView: "dayGridMonth",
             events: "/seaside/rest/events"
         }).render();
       };
       initCal();' "call immediately on first load"
]

{ #category : 'rendering' }
CalendarComponent >> renderCalendarOn: html [

	html div
		id: 'cal';
		style: 'max-width:900px;margin:40px auto;'.
	html script: self calendarScript
]

{ #category : 'rendering' }
CalendarComponent >> renderContentOn: html [
	"----- anchor that fetches new fragment -----"

	html anchor
		url: '#';
		onClick: 'fetch(''/seaside/calendar/fragment'')
                    .then(r => r.text())
                    .then(html => {
                        document.getElementById(''cal'').innerHTML = html;
                        initCal();          // re-init calendar
                    });
                 return false;';
		with: 'Refresh calendar'.

	"----- calendar region -----"
	html div
		id: 'cal';
		style: 'max-width:900px;margin:40px auto;'.
	html script: self calendarScript
]

{ #category : 'updating' }
CalendarComponent >> updateRoot: anHtmlRoot [

	super updateRoot: anHtmlRoot.
	anHtmlRoot javascript url:
		'https://cdn.jsdelivr.net/npm/fullcalendar@6/index.global.min.js'.
	anHtmlRoot stylesheet url:
		'https://cdn.jsdelivr.net/npm/fullcalendar@6/index.global.min.css'
]
