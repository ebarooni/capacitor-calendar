import EventKit
import Combine
import EventKitUI
import Capacitor

class CapacitorCalendar: NSObject {
    private var createEventWithPromptContinuation: CheckedContinuation<CreateEventWithPromptResult, Error>?
    private let eventStore = EKEventStore()
    private var modifyEventWithPromptContinuation: CheckedContinuation<ModifyEventWithPromptResult, Error>?
    private let plugin: CapacitorCalendarPlugin
    private var selectCalendarsWithPromptCompletion: ((SelectCalendarsWithPromptResult?, Error?) -> Void)?

    private lazy var calendarChangeObserver = CalendarChangeObserver(
        eventStore: eventStore,
        hasListeners: { [weak plugin] in plugin?.hasListeners("calendarChanged") ?? false },
        emit: { [weak plugin] payload in plugin?.notifyListeners("calendarChanged", data: payload) }
    )

    init(plugin: CapacitorCalendarPlugin) {
        self.plugin = plugin
    }

    func checkPermission(input: CheckPermissionInput) throws -> CheckPermissionResult {
        let scope = input.getScope()
        let state: EKAuthorizationStatus

        switch scope {
        case .readCalendar, .writeCalendar:
            state = EKEventStore.authorizationStatus(for: .event)
        case .readReminders, .writeReminders:
            state = EKEventStore.authorizationStatus(for: .reminder)
        }

        let detectedState = try ImplementationHelper.permissionStateToResult(state: state, scope: scope)
        return CheckPermissionResult(status: detectedState)
    }

    func checkAllPermissions() throws -> CheckAllPermissionsResult {
        let calendarState = EKEventStore.authorizationStatus(for: .event)
        let remindersState = EKEventStore.authorizationStatus(for: .reminder)
        var permissionsResult: [String: String] = [:]

        for scope in CalendarPermissionScope.allCases {
            let state: EKAuthorizationStatus

            switch scope {
            case .readCalendar, .writeCalendar:
                state = calendarState
            case .readReminders, .writeReminders:
                state = remindersState
            }

            let detectedState = try ImplementationHelper.permissionStateToResult(state: state, scope: scope)
            permissionsResult[scope.rawValue] = detectedState.rawValue
        }

        return CheckAllPermissionsResult(statesDict: permissionsResult)
    }

    func createRemindersList(_ input: CreateRemindersListInput, completion: @escaping (CreateRemindersListResult?, Error?) -> Void) {
        let calendar = EKCalendar(for: .reminder, eventStore: eventStore)
        calendar.title = input.getTitle()
        if let color = input.getColor() {
            calendar.cgColor = color
        }

        let sources = eventStore.sources
        if let sourceId = input.getSourceId(), let customSource = sources.first(where: { $0.sourceIdentifier == sourceId }) {
            calendar.source = customSource
        } else if let iCloudSource = sources.first(where: { $0.sourceType == .calDAV && $0.title == "iCloud" }) {
            calendar.source = iCloudSource
        } else if let localSource = sources.first(where: { $0.sourceType == .local }) {
            calendar.source = localSource
        }

        do {
            try eventStore.saveCalendar(calendar, commit: input.getCommit())
            completion(CreateRemindersListResult(id: calendar.calendarIdentifier), nil)
        } catch {
            completion(nil, error)
        }
    }

    func deleteRemindersList(_ input: DeleteRemindersListInput, completion: @escaping (Error?) -> Void) throws {
        guard let list = eventStore.calendar(withIdentifier: input.getId()) else {
            completion(PluginError.listNotFound)
            return
        }

        do {
            try eventStore.removeCalendar(list, commit: input.getCommit())
            completion(nil)
        } catch {
            completion(error)
        }
    }

    func requestionPermission(input: RequestPermissionInput) async throws -> RequestPermissionResult {
        let scope = input.getScope()
        var state: CAPPermissionState
        var result: RequestPermissionResult

        switch scope {
        case .writeCalendar:
            state = try await ImplementationHelper.requestWriteOnlyCalendarAccess(eventStore: eventStore)
            result = RequestPermissionResult(state: state)
        case .readCalendar:
            state = try await ImplementationHelper.requestFullCalendarAccess(eventStore: eventStore)
            result = RequestPermissionResult(state: state)
        case .writeReminders, .readReminders:
            state = try await ImplementationHelper.requestFullRemindersAccess(eventStore: eventStore)
            result = RequestPermissionResult(state: state)
        }

        return result
    }

    func requestAllPermissions() async throws -> RequestAllPermissionsResult {
        let calendarState = try await ImplementationHelper.requestFullCalendarAccess(eventStore: eventStore)
        let remindersState = try await ImplementationHelper.requestFullRemindersAccess(eventStore: eventStore)
        let result = RequestAllPermissionsResult(calendarState: calendarState, remindersState: remindersState)
        return result
    }

    func requestWriteOnlyCalendarAccess() async throws -> RequestPermissionResult {
        let state = try await ImplementationHelper.requestWriteOnlyCalendarAccess(eventStore: eventStore)
        let result = RequestPermissionResult(state: state)
        return result
    }

    func requestFullCalendarAccess() async throws -> RequestPermissionResult {
        let state = try await  ImplementationHelper.requestFullCalendarAccess(eventStore: eventStore)
        let result = RequestPermissionResult(state: state)
        return result
    }

    func requestFullRemindersAccess() async throws -> RequestPermissionResult {
        let state = try await  ImplementationHelper.requestFullRemindersAccess(eventStore: eventStore)
        let result = RequestPermissionResult(state: state)
        return result
    }

    func createEventWithPrompt(with input: CreateEventWithPromptInput) async throws -> CreateEventWithPromptResult {
        let event = EKEvent(eventStore: eventStore)
        event.title = input.getTitle()
        event.alarms = input.getAlerts()
        event.isAllDay = input.getIsAllDay()
        event.calendar = input.getCalendar(from: eventStore)
        event.location = input.getLocation()
        event.startDate = input.getStartDate()
        event.endDate = input.getEndDate()
        event.url = input.getUrl()
        event.notes = input.getDescription()
        event.recurrenceRules = input.getRecurrenceRule()

        if let availability = input.getAvailability() {
            event.availability = availability
        }
        guard let viewController = plugin.bridge?.viewController else {
            throw PluginError.viewControllerMissing
        }

        return try await withCheckedThrowingContinuation { continuation in
            Task { @MainActor in
                let eventEditViewController = EKEventEditViewController()
                eventEditViewController.event = event
                eventEditViewController.eventStore = eventStore
                eventEditViewController.editViewDelegate = self
                viewController.present(eventEditViewController, animated: true) {
                    self.createEventWithPromptContinuation = continuation
                }
            }
        }
    }

    func modifyEventWithPrompt(input: ModifyEventWithPromptInput) async throws -> ModifyEventWithPromptResult {
        let event = try input.getEvent(from: eventStore)
        if let title = input.getTitle() {
            event.title = title
        }
        if let calendar = input.getCalendar(from: eventStore) {
            event.calendar = calendar
        }
        if let location = input.getLocation() {
            event.location = location
        }
        if let startDate = input.getStartDate() {
            event.startDate = startDate
        }
        if let endDate = input.getEndDate() {
            event.endDate = endDate
        }
        if let isAllDay = input.getIsAllDay() {
            event.isAllDay = isAllDay
        }
        if let url = input.getUrl() {
            event.url = url
        }
        if let description = input.getDescription() {
            event.notes = description
        }
        if let availability = input.getAvailability() {
            event.availability = availability
        }
        if let alerts = input.getAlerts() {
            event.alarms = alerts
        }
        if let recurrenceRules = input.getRecurrenceRule() {
            event.recurrenceRules = recurrenceRules
        }
        guard let viewController = plugin.bridge?.viewController else {
            throw PluginError.viewControllerMissing
        }
        return try await withCheckedThrowingContinuation { continuation in
            Task { @MainActor in
                let eventEditViewController = EKEventEditViewController()
                eventEditViewController.event = event
                eventEditViewController.eventStore = eventStore
                eventEditViewController.editViewDelegate = self
                viewController.present(eventEditViewController, animated: true) {
                    self.modifyEventWithPromptContinuation = continuation
                }
            }
        }
    }

    func createEvent(input: CreateEventInput) throws -> CreateEventResult {
        let event = EKEvent(eventStore: eventStore)
        event.title = input.getTitle()
        event.alarms = input.getAlerts()
        event.isAllDay = input.getIsAllDay()
        event.calendar = input.getCalendar(from: eventStore)
        event.location = input.getLocation()
        event.startDate = input.getStartDate()
        event.endDate = input.getEndDate()
        event.url = input.getUrl()
        event.notes = input.getDescription()
        event.recurrenceRules = input.getRecurrenceRule()

        if let availability = input.getAvailability() {
            event.availability = availability
        }
        try eventStore.save(event, span: .thisEvent, commit: input.getCommit())
        return try CreateEventResult(id: event.eventIdentifier)
    }

    func commit() throws {
        try eventStore.commit()
    }

    func modifyEvent(input: ModifyEventInput) throws {
        let event = try input.getEvent(from: eventStore)
        // With a new rule and `.thisEvent`, EventKit makes the occurrence a new series and removes the old one.
        if input.targetsOccurrence(), input.getRecurrenceRule() != nil, input.getSpan() == .thisEvent,
           event.hasRecurrenceRules {
            throw PluginError.recurrenceNotChangeableForOccurrence
        }
        if let title = input.getTitle() {
            event.title = title
        }
        if let calendar = input.getCalendar(from: eventStore) {
            event.calendar = calendar
        }
        if let location = input.getLocation() {
            event.location = location
        }
        if let startDate = input.getStartDate() {
            event.startDate = startDate
        }
        if let endDate = input.getEndDate() {
            event.endDate = endDate
        }
        if let isAllDay = input.getIsAllDay() {
            event.isAllDay = isAllDay
        }
        if let url = input.getUrl() {
            event.url = url
        }
        if let description = input.getDescription() {
            event.notes = description
        }
        if let availability = input.getAvailability() {
            event.availability = availability
        }
        if let alerts = input.getAlerts() {
            event.alarms = alerts
        }
        if let recurrenceRules = input.getRecurrenceRule() {
            event.recurrenceRules = recurrenceRules
        }

        try eventStore.save(event, span: input.getSpan())
    }

    func selectCalendarsWithPrompt(
        input: SelectCalendarsWithPromptInput,
        completion: @escaping (SelectCalendarsWithPromptResult?, Error?) -> Void
    ) {
        guard let viewController = plugin.bridge?.viewController else {
            completion(nil, PluginError.viewControllerMissing)
            return
        }
        guard selectCalendarsWithPromptCompletion == nil else {
            completion(nil, PluginError.calendarChooserAlreadyPresented)
            return
        }

        selectCalendarsWithPromptCompletion = completion

        Task { @MainActor in
            let calendarChooser = EKCalendarChooser(
                selectionStyle: input.getSelectionStyle(),
                displayStyle: input.getDisplayStyle(),
                eventStore: eventStore
            )
            calendarChooser.showsDoneButton = true
            calendarChooser.showsCancelButton = true
            calendarChooser.delegate = self

            viewController.present(UINavigationController(rootViewController: calendarChooser), animated: true)
        }
    }

    func fetchAllCalendarSources() throws -> FetchAllCalendarSourcesResult {
        return FetchAllCalendarSourcesResult(eventStore.sources)
    }

    func listCalendars(completion: @escaping (ListCalendarsResult?, Error?) -> Void) {
        completion(ListCalendarsResult(eventStore.calendars(for: .event)), nil)
    }

    func openReminders() async throws {
        guard let url = URL(string: "x-apple-reminderkit://") else {
            throw PluginError.invalidUrl
        }
        guard await UIApplication.shared.canOpenURL(url) else {
            throw PluginError.unableToOpenUrl
        }
        let success = await UIApplication.shared.open(url, options: [:])
        if !success {
            throw PluginError.failedToLaunchReminders
        }
    }

    func openCalendar(input: OpenCalendarInput) async throws {
        guard let url = URL(string: "calshow:\(input.getDate())") else {
            throw PluginError.invalidUrl
        }
        let success = await UIApplication.shared.open(url, options: [:])
        if !success {
            throw PluginError.failedToLaunchCalendar
        }
    }

    func createCalendar(input: CreateCalendarInput) throws -> CreateCalendarResult {
        let newCalendar = EKCalendar(for: .event, eventStore: eventStore)
        newCalendar.title = input.getTitle()
        newCalendar.cgColor = input.getColor()

        let sources = eventStore.sources
        if let sourceId = input.getSourceId() {
            guard let customSource = sources.first(where: { $0.sourceIdentifier == sourceId }) else {
                throw PluginError.calendarSourceNotFound
            }
            newCalendar.source = customSource
        } else if let iCloudSource = sources.first(where: { $0.sourceType == .calDAV && $0.title == "iCloud" }) {
            newCalendar.source = iCloudSource
        } else if let localSource = sources.first(where: { $0.sourceType == .local }) {
            newCalendar.source = localSource
        }

        try eventStore.saveCalendar(newCalendar, commit: true)
        return try CreateCalendarResult(id: newCalendar.calendarIdentifier)
    }

    func getDefaultCalendar(
        input: GetDefaultCalendarInput,
        completion: @escaping (GetDefaultCalendarResult?, Error?) -> Void
    ) {
        if let calendar = eventStore.defaultCalendarForNewEvents {
            completion(GetDefaultCalendarResult(calendar: calendar), nil)
            return
        }
        if input.getUseFallbackCalendar() {
            completion(GetDefaultCalendarResult(calendar: eventStore.calendars(for: .event).first), nil)
            return
        }
        completion(GetDefaultCalendarResult(calendar: nil), nil)
    }

    func getDefaultRemindersList() throws -> GetDefaultCalendarResult {
        return GetDefaultCalendarResult(calendar: eventStore.defaultCalendarForNewReminders(), resultKey: "result")
    }

    func getRemindersLists() throws -> ListCalendarsResult {
        return ListCalendarsResult(eventStore.calendars(for: .reminder), resultKey: "result")
    }

    func deleteCalendar(input: DeleteCalendarInput) throws {
        if let calendar = eventStore.calendar(withIdentifier: input.getId()) {
            try eventStore.removeCalendar(calendar, commit: true)
        } else {
            throw PluginError.calendarNotFound
        }
    }

    func createReminder(input: CreateReminderInput) throws -> CreateReminderResult {
        let reminder = EKReminder(eventStore: eventStore)
        reminder.title = input.getTitle()
        if let listId = input.getListId(from: eventStore) {
            guard let list = eventStore.calendar(withIdentifier: listId) else {
                throw PluginError.listNotFound
            }
            reminder.calendar = list
        }
        if let prio = input.getPriority() {
            reminder.priority = prio
        }
        reminder.isCompleted = input.getIsCompleted()
        if let startDate = input.getStartDate() {
            reminder.startDateComponents = startDate
        }
        if let dueDate = input.getDueDate() {
            reminder.dueDateComponents = dueDate
        }
        // On iOS, Event Kit requires a start date when a due date is set.
        // Relative alerts also resolve against start, so copy due when start is omitted.
        if reminder.dueDateComponents != nil, reminder.startDateComponents == nil {
            reminder.startDateComponents = reminder.dueDateComponents
        }
        if let completionDate = input.getCompletionDate() {
            reminder.completionDate = completionDate
        }
        reminder.notes = input.getNotes()
        reminder.url = input.getUrl()
        reminder.location = input.getLocation()
        reminder.alarms = input.getAlerts()
        reminder.recurrenceRules = input.getRecurrenceRule()
        try eventStore.save(reminder, commit: input.getCommit())
        return CreateReminderResult(reminder: reminder)
    }

    func deleteRemindersById(_ input: DeleteRemindersByIdInput) throws -> DeleteRemindersByIdResult {
        var result = DeleteRemindersByIdResult()
        input.getIds().forEach { id in
            do {
                try ImplementationHelper.deleteReminder(reminderId: id, eventStore: eventStore)
                result.deleted(id)
            } catch {
                result.failed(id)
            }
        }
        return result
    }

    func deleteReminder(_ input: DeleteReminderInput) throws {
        try ImplementationHelper.deleteReminder(
            reminderId: input.getId(),
            eventStore: eventStore,
            commit: input.getCommit()
        )
    }

    func modifyReminder(_ input: ModifyReminderInput) throws {
        guard let reminder = eventStore.calendarItem(withIdentifier: input.getId()) as? EKReminder else {
            throw PluginError.reminderNotFound
        }
        if let title = input.getTitle() {
            reminder.title = title
        }
        if let listId = input.getListId() {
            guard let list = eventStore.calendar(withIdentifier: listId) else {
                throw PluginError.listNotFound
            }
            reminder.calendar = list
        }
        if let prio = input.getPriority() {
            reminder.priority = prio
        }
        if let isCompleted = input.getIsCompleted() {
            reminder.isCompleted = isCompleted
        }
        if input.isStartDatePresent() {
            reminder.startDateComponents = input.getStartDate()
        }
        if input.isDueDatePresent() {
            reminder.dueDateComponents = input.getDueDate()
        }
        // On iOS, Event Kit requires a start date when a due date is set.
        // Relative alerts also resolve against start, so copy due when start is omitted or cleared.
        if reminder.dueDateComponents != nil, reminder.startDateComponents == nil {
            reminder.startDateComponents = reminder.dueDateComponents
        }
        if input.isCompletionDatePresent() {
            reminder.completionDate = input.getCompletionDate()
        }
        if input.isNotesPresent() {
            reminder.notes = input.getNotes()
        }
        if input.isUrlPresent() {
            reminder.url = input.getUrl()
        }
        if input.isLocationPresent() {
            reminder.location = input.getLocation()
        }
        if reminder.startDateComponents == nil, reminder.dueDateComponents == nil {
            // Relative alerts need a start; drop them when scheduling is fully cleared
            // (including when alerts were passed in the same call).
            reminder.alarms = nil
        } else if input.isAlertsPresent() {
            reminder.alarms = input.getAlerts()
        }
        if input.isRecurrencePresent() {
            reminder.recurrenceRules = input.getRecurrenceRule()
        }
        try eventStore.save(reminder, commit: input.getCommit())
    }

    func getReminderById(_ input: GetReminderByIdInput) throws -> GetReminderByIdResult {
        let reminder = eventStore.calendarItem(withIdentifier: input.getId()) as? EKReminder
        return try GetReminderByIdResult(reminder: reminder)
    }

    func getRemindersFromLists(_ input: GetRemindersFromListsInput) async throws -> GetRemindersFromListsResult {
        let lists = try input.getLists(from: eventStore)
        let predicate = eventStore.predicateForReminders(in: lists)
        return try await withCheckedThrowingContinuation { continuation in
            eventStore.fetchReminders(matching: predicate) { reminders in
                continuation.resume(returning: GetRemindersFromListsResult(reminders: reminders))
            }
        }
    }

    func deleteEventsById(_ input: DeleteEventsByIdInput) throws -> DeleteEventsByIdResult {
        var result = DeleteEventsByIdResult()
        input.getIds().forEach { id in
            do {
                try ImplementationHelper.deleteEvent(commit: input.getCommit(), id, input.getSpan(), eventStore)
                result.deleted(id)
            } catch {
                result.failed(id)
            }
        }
        return result
    }

    func deleteEvent(_ input: DeleteEventInput) throws {
        try ImplementationHelper.deleteEvent(
            commit: input.getCommit(),
            input.getId(),
            input.getSpan(),
            eventStore,
            instanceDate: input.getInstanceDate()
        )
    }

    func deleteEventWithPrompt(_ input: DeleteEventWithPromptInput) async throws -> DeleteEventWithPromptResult {
        guard let viewController = plugin.bridge?.viewController else {
            throw PluginError.viewControllerMissing
        }
        // Reject before the dialog opens when the event or the occurrence does not exist.
        _ = try ImplementationHelper.findEvent(
            id: input.getId(),
            instanceDate: input.getInstanceDate(),
            eventStore: eventStore
        )

        return try await withCheckedThrowingContinuation { continuation in
            Task { @MainActor in
                let alert = UIAlertController(
                    title: input.getTitle(),
                    message: input.getMessage(),
                    preferredStyle: .alert
                )

                alert.addAction(UIAlertAction(title: input.getCancelButtonText(), style: .cancel, handler: { _ in
                    continuation.resume(returning: DeleteEventWithPromptResult(deleted: false))
                }))

                alert.addAction(UIAlertAction(title: input.getConfirmButtonText(), style: .destructive, handler: { _ in
                    do {
                        try ImplementationHelper.deleteEvent(
                            commit: input.getCommit(),
                            input.getId(),
                            input.getSpan(),
                            self.eventStore,
                            instanceDate: input.getInstanceDate()
                        )
                        continuation.resume(returning: DeleteEventWithPromptResult(deleted: true))
                    } catch let error {
                        continuation.resume(throwing: error)
                    }
                }))

                viewController.present(alert, animated: true)
            }
        }
    }

    func listEventsInRange(_ input: ListEventsInRangeInput) throws -> ListEventsInRangeResult {
        let predicate = eventStore.predicateForEvents(
            withStart: input.getFrom(),
            end: input.getTo(),
            calendars: try input.getCalendars(from: eventStore)
        )
        let events = eventStore.events(matching: predicate)
        return ListEventsInRangeResult(events, eventStore: eventStore)
    }

    func startListening(_ input: StartListeningInput) throws {
        try calendarChangeObserver.start(input)
    }

    func stopListening() {
        calendarChangeObserver.stop()
    }

    func getEventById(
        _ input: GetEventByIdInput,
        completion: @escaping (GetEventByIdResult?, Error?) -> Void
    ) {
        let event = eventStore.event(withIdentifier: input.getId())
        completion(GetEventByIdResult(event, eventStore: eventStore), nil)
    }

    func modifyCalendar(_ input: ModifyCalendarInput) throws {
        guard let calendar = eventStore.calendar(withIdentifier: input.getId()) else {
            throw PluginError.calendarNotFound
        }
        guard calendar.allowsContentModifications else {
            throw PluginError.calendarNotModifiable
        }
        if let title = input.getTitle() {
            calendar.title = title
        }
        if let color = input.getColor() {
            calendar.cgColor = color
        }
        try eventStore.saveCalendar(calendar, commit: true)
    }

    func deleteReminderWithPrompt(_ input: DeleteReminderWithPromptInput, completion: @escaping (Result<DeleteEventWithPromptResult, Error>) -> Void) throws {
        guard let viewController = plugin.bridge?.viewController else {
            throw PluginError.viewControllerMissing
        }
        guard let _ = eventStore.calendarItem(withIdentifier: input.getId()) as? EKReminder else {
            throw PluginError.reminderNotFound
        }

        Task { @MainActor in
            let alert = UIAlertController(
                title: input.getTitle(),
                message: input.getMessage(),
                preferredStyle: .alert
            )
            alert.addAction(UIAlertAction(title: input.getCancelButtonText(), style: .cancel, handler: { _ in
                completion(.success(DeleteEventWithPromptResult(deleted: false)))
            }))
            alert.addAction(UIAlertAction(title: input.getConfirmButtonText(), style: .destructive, handler: { _ in
                do {
                    try ImplementationHelper.deleteReminder(reminderId: input.getId(), eventStore: self.eventStore)
                    completion(.success(DeleteEventWithPromptResult(deleted: true)))
                } catch let error {
                    completion(.failure(error))
                }
            }))
            viewController.present(alert, animated: true)
        }
    }

    func updateRemindersList(_ input: UpdateRemindersListInput, completion: @escaping (UpdateRemindersListResult?, Error?) -> Void) throws {
        guard let calendar = eventStore.calendar(withIdentifier: input.getId()) else {
            completion(nil, PluginError.listNotFound)
            return
        }
        guard calendar.allowsContentModifications else {
            completion(nil, PluginError.listNotModifiable)
            return
        }

        if let title = input.getTitle() {
            calendar.title = title
        }
        if let color = input.getColor() {
            calendar.cgColor = color
        }

        do {
            try eventStore.saveCalendar(calendar, commit: input.getCommit())
            completion(UpdateRemindersListResult(id: calendar.calendarIdentifier), nil)
        } catch {
            completion(nil, error)
        }
    }
}

extension CapacitorCalendar: EKCalendarChooserDelegate {
    func calendarChooserDidFinish(_ calendarChooser: EKCalendarChooser) {
        let completion = selectCalendarsWithPromptCompletion
        selectCalendarsWithPromptCompletion = nil
        completion?(SelectCalendarsWithPromptResult(calendarChooser.selectedCalendars), nil)
        plugin.bridge?.viewController?.dismiss(animated: true)
    }

    func calendarChooserDidCancel(_ calendarChooser: EKCalendarChooser) {
        let completion = selectCalendarsWithPromptCompletion
        selectCalendarsWithPromptCompletion = nil
        completion?(SelectCalendarsWithPromptResult([]), nil)
        plugin.bridge?.viewController?.dismiss(animated: true)
    }
}

extension CapacitorCalendar: EKEventEditViewDelegate {
    func eventEditViewController(_ controller: EKEventEditViewController, didCompleteWith action: EKEventEditViewAction) {
        let identifier = controller.event?.eventIdentifier

        switch action {
        case .saved:
            createEventWithPromptContinuation?.resume(returning: CreateEventWithPromptResult(id: identifier))
        case .canceled, .cancelled, .deleted:
            createEventWithPromptContinuation?.resume(returning: CreateEventWithPromptResult(id: identifier))
        @unknown default:
            createEventWithPromptContinuation?.resume(throwing: PluginError.processFailed)
        }

        do {
            modifyEventWithPromptContinuation?.resume(returning: try ModifyEventWithPromptResult(action: action))
        } catch let error {
            modifyEventWithPromptContinuation?.resume(throwing: error)
        }

        controller.dismiss(animated: true) {
            self.createEventWithPromptContinuation = nil
            self.modifyEventWithPromptContinuation = nil
        }
    }
}
