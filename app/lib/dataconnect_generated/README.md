# sahakara SDK

## Installation
```sh
flutter pub get firebase_data_connect
flutterfire configure
```
For more information, see [Flutter for Firebase installation documentation](https://firebase.google.com/docs/data-connect/flutter-sdk#use-core).

## Data Connect instance
Each connector creates a static class, with an instance of the `DataConnect` class that can be used to connect to your Data Connect backend and call operations.

### Connecting to the emulator

```dart
String host = 'localhost'; // or your host name
int port = 9399; // or your port number
SahakaraConnector.instance.dataConnect.useDataConnectEmulator(host, port);
```

You can also call queries and mutations by using the connector class.
## Queries

### MyProfile
#### Required Arguments
```dart
// No required arguments
SahakaraConnector.instance.myProfile().execute();
```



#### Return Type
`execute()` returns a `QueryResult<MyProfileData, void>`
```dart
/// Result of an Operation Request (query/mutation).
class OperationResult<Data, Variables> {
  OperationResult(this.dataConnect, this.data, this.ref);
  Data data;
  OperationRef<Data, Variables> ref;
  FirebaseDataConnect dataConnect;
}

/// Result of a query request. Created to hold extra variables in the future.
class QueryResult<Data, Variables> extends OperationResult<Data, Variables> {
  QueryResult(super.dataConnect, super.data, super.ref);
}

final result = await SahakaraConnector.instance.myProfile();
MyProfileData data = result.data;
final ref = result.ref;
```

#### Getting the Ref
Each builder returns an `execute` function, which is a helper function that creates a `Ref` object, and executes the underlying operation.
An example of how to use the `Ref` object is shown below:
```dart
final ref = SahakaraConnector.instance.myProfile().ref();
ref.execute();

ref.subscribe(...);
```


### MyChatContacts
#### Required Arguments
```dart
// No required arguments
SahakaraConnector.instance.myChatContacts().execute();
```



#### Return Type
`execute()` returns a `QueryResult<MyChatContactsData, void>`
```dart
/// Result of an Operation Request (query/mutation).
class OperationResult<Data, Variables> {
  OperationResult(this.dataConnect, this.data, this.ref);
  Data data;
  OperationRef<Data, Variables> ref;
  FirebaseDataConnect dataConnect;
}

/// Result of a query request. Created to hold extra variables in the future.
class QueryResult<Data, Variables> extends OperationResult<Data, Variables> {
  QueryResult(super.dataConnect, super.data, super.ref);
}

final result = await SahakaraConnector.instance.myChatContacts();
MyChatContactsData data = result.data;
final ref = result.ref;
```

#### Getting the Ref
Each builder returns an `execute` function, which is a helper function that creates a `Ref` object, and executes the underlying operation.
An example of how to use the `Ref` object is shown below:
```dart
final ref = SahakaraConnector.instance.myChatContacts().ref();
ref.execute();

ref.subscribe(...);
```


### MyChatThreads
#### Required Arguments
```dart
// No required arguments
SahakaraConnector.instance.myChatThreads().execute();
```



#### Return Type
`execute()` returns a `QueryResult<MyChatThreadsData, void>`
```dart
/// Result of an Operation Request (query/mutation).
class OperationResult<Data, Variables> {
  OperationResult(this.dataConnect, this.data, this.ref);
  Data data;
  OperationRef<Data, Variables> ref;
  FirebaseDataConnect dataConnect;
}

/// Result of a query request. Created to hold extra variables in the future.
class QueryResult<Data, Variables> extends OperationResult<Data, Variables> {
  QueryResult(super.dataConnect, super.data, super.ref);
}

final result = await SahakaraConnector.instance.myChatThreads();
MyChatThreadsData data = result.data;
final ref = result.ref;
```

#### Getting the Ref
Each builder returns an `execute` function, which is a helper function that creates a `Ref` object, and executes the underlying operation.
An example of how to use the `Ref` object is shown below:
```dart
final ref = SahakaraConnector.instance.myChatThreads().ref();
ref.execute();

ref.subscribe(...);
```


### ChatThreadForPair
#### Required Arguments
```dart
String ownerId = ...;
String maidId = ...;
SahakaraConnector.instance.chatThreadForPair(
  ownerId: ownerId,
  maidId: maidId,
).execute();
```



#### Return Type
`execute()` returns a `QueryResult<ChatThreadForPairData, ChatThreadForPairVariables>`
```dart
/// Result of an Operation Request (query/mutation).
class OperationResult<Data, Variables> {
  OperationResult(this.dataConnect, this.data, this.ref);
  Data data;
  OperationRef<Data, Variables> ref;
  FirebaseDataConnect dataConnect;
}

/// Result of a query request. Created to hold extra variables in the future.
class QueryResult<Data, Variables> extends OperationResult<Data, Variables> {
  QueryResult(super.dataConnect, super.data, super.ref);
}

final result = await SahakaraConnector.instance.chatThreadForPair(
  ownerId: ownerId,
  maidId: maidId,
);
ChatThreadForPairData data = result.data;
final ref = result.ref;
```

#### Getting the Ref
Each builder returns an `execute` function, which is a helper function that creates a `Ref` object, and executes the underlying operation.
An example of how to use the `Ref` object is shown below:
```dart
String ownerId = ...;
String maidId = ...;

final ref = SahakaraConnector.instance.chatThreadForPair(
  ownerId: ownerId,
  maidId: maidId,
).ref();
ref.execute();

ref.subscribe(...);
```


### ChatMessages
#### Required Arguments
```dart
String threadId = ...;
Timestamp since = ...;
SahakaraConnector.instance.chatMessages(
  threadId: threadId,
  since: since,
).execute();
```



#### Return Type
`execute()` returns a `QueryResult<ChatMessagesData, ChatMessagesVariables>`
```dart
/// Result of an Operation Request (query/mutation).
class OperationResult<Data, Variables> {
  OperationResult(this.dataConnect, this.data, this.ref);
  Data data;
  OperationRef<Data, Variables> ref;
  FirebaseDataConnect dataConnect;
}

/// Result of a query request. Created to hold extra variables in the future.
class QueryResult<Data, Variables> extends OperationResult<Data, Variables> {
  QueryResult(super.dataConnect, super.data, super.ref);
}

final result = await SahakaraConnector.instance.chatMessages(
  threadId: threadId,
  since: since,
);
ChatMessagesData data = result.data;
final ref = result.ref;
```

#### Getting the Ref
Each builder returns an `execute` function, which is a helper function that creates a `Ref` object, and executes the underlying operation.
An example of how to use the `Ref` object is shown below:
```dart
String threadId = ...;
Timestamp since = ...;

final ref = SahakaraConnector.instance.chatMessages(
  threadId: threadId,
  since: since,
).ref();
ref.execute();

ref.subscribe(...);
```


### TaskNotificationDetails
#### Required Arguments
```dart
String taskId = ...;
SahakaraConnector.instance.taskNotificationDetails(
  taskId: taskId,
).execute();
```



#### Return Type
`execute()` returns a `QueryResult<TaskNotificationDetailsData, TaskNotificationDetailsVariables>`
```dart
/// Result of an Operation Request (query/mutation).
class OperationResult<Data, Variables> {
  OperationResult(this.dataConnect, this.data, this.ref);
  Data data;
  OperationRef<Data, Variables> ref;
  FirebaseDataConnect dataConnect;
}

/// Result of a query request. Created to hold extra variables in the future.
class QueryResult<Data, Variables> extends OperationResult<Data, Variables> {
  QueryResult(super.dataConnect, super.data, super.ref);
}

final result = await SahakaraConnector.instance.taskNotificationDetails(
  taskId: taskId,
);
TaskNotificationDetailsData data = result.data;
final ref = result.ref;
```

#### Getting the Ref
Each builder returns an `execute` function, which is a helper function that creates a `Ref` object, and executes the underlying operation.
An example of how to use the `Ref` object is shown below:
```dart
String taskId = ...;

final ref = SahakaraConnector.instance.taskNotificationDetails(
  taskId: taskId,
).ref();
ref.execute();

ref.subscribe(...);
```


### MyMembership
#### Required Arguments
```dart
// No required arguments
SahakaraConnector.instance.myMembership().execute();
```



#### Return Type
`execute()` returns a `QueryResult<MyMembershipData, void>`
```dart
/// Result of an Operation Request (query/mutation).
class OperationResult<Data, Variables> {
  OperationResult(this.dataConnect, this.data, this.ref);
  Data data;
  OperationRef<Data, Variables> ref;
  FirebaseDataConnect dataConnect;
}

/// Result of a query request. Created to hold extra variables in the future.
class QueryResult<Data, Variables> extends OperationResult<Data, Variables> {
  QueryResult(super.dataConnect, super.data, super.ref);
}

final result = await SahakaraConnector.instance.myMembership();
MyMembershipData data = result.data;
final ref = result.ref;
```

#### Getting the Ref
Each builder returns an `execute` function, which is a helper function that creates a `Ref` object, and executes the underlying operation.
An example of how to use the `Ref` object is shown below:
```dart
final ref = SahakaraConnector.instance.myMembership().ref();
ref.execute();

ref.subscribe(...);
```


### PendingMyMembership
#### Required Arguments
```dart
// No required arguments
SahakaraConnector.instance.pendingMyMembership().execute();
```



#### Return Type
`execute()` returns a `QueryResult<PendingMyMembershipData, void>`
```dart
/// Result of an Operation Request (query/mutation).
class OperationResult<Data, Variables> {
  OperationResult(this.dataConnect, this.data, this.ref);
  Data data;
  OperationRef<Data, Variables> ref;
  FirebaseDataConnect dataConnect;
}

/// Result of a query request. Created to hold extra variables in the future.
class QueryResult<Data, Variables> extends OperationResult<Data, Variables> {
  QueryResult(super.dataConnect, super.data, super.ref);
}

final result = await SahakaraConnector.instance.pendingMyMembership();
PendingMyMembershipData data = result.data;
final ref = result.ref;
```

#### Getting the Ref
Each builder returns an `execute` function, which is a helper function that creates a `Ref` object, and executes the underlying operation.
An example of how to use the `Ref` object is shown below:
```dart
final ref = SahakaraConnector.instance.pendingMyMembership().ref();
ref.execute();

ref.subscribe(...);
```


### MyMembershipById
#### Required Arguments
```dart
String id = ...;
SahakaraConnector.instance.myMembershipById(
  id: id,
).execute();
```



#### Return Type
`execute()` returns a `QueryResult<MyMembershipByIdData, MyMembershipByIdVariables>`
```dart
/// Result of an Operation Request (query/mutation).
class OperationResult<Data, Variables> {
  OperationResult(this.dataConnect, this.data, this.ref);
  Data data;
  OperationRef<Data, Variables> ref;
  FirebaseDataConnect dataConnect;
}

/// Result of a query request. Created to hold extra variables in the future.
class QueryResult<Data, Variables> extends OperationResult<Data, Variables> {
  QueryResult(super.dataConnect, super.data, super.ref);
}

final result = await SahakaraConnector.instance.myMembershipById(
  id: id,
);
MyMembershipByIdData data = result.data;
final ref = result.ref;
```

#### Getting the Ref
Each builder returns an `execute` function, which is a helper function that creates a `Ref` object, and executes the underlying operation.
An example of how to use the `Ref` object is shown below:
```dart
String id = ...;

final ref = SahakaraConnector.instance.myMembershipById(
  id: id,
).ref();
ref.execute();

ref.subscribe(...);
```


### MyHouseholdInvites
#### Required Arguments
```dart
// No required arguments
SahakaraConnector.instance.myHouseholdInvites().execute();
```



#### Return Type
`execute()` returns a `QueryResult<MyHouseholdInvitesData, void>`
```dart
/// Result of an Operation Request (query/mutation).
class OperationResult<Data, Variables> {
  OperationResult(this.dataConnect, this.data, this.ref);
  Data data;
  OperationRef<Data, Variables> ref;
  FirebaseDataConnect dataConnect;
}

/// Result of a query request. Created to hold extra variables in the future.
class QueryResult<Data, Variables> extends OperationResult<Data, Variables> {
  QueryResult(super.dataConnect, super.data, super.ref);
}

final result = await SahakaraConnector.instance.myHouseholdInvites();
MyHouseholdInvitesData data = result.data;
final ref = result.ref;
```

#### Getting the Ref
Each builder returns an `execute` function, which is a helper function that creates a `Ref` object, and executes the underlying operation.
An example of how to use the `Ref` object is shown below:
```dart
final ref = SahakaraConnector.instance.myHouseholdInvites().ref();
ref.execute();

ref.subscribe(...);
```


### HouseholdMembers
#### Required Arguments
```dart
String householdId = ...;
SahakaraConnector.instance.householdMembers(
  householdId: householdId,
).execute();
```



#### Return Type
`execute()` returns a `QueryResult<HouseholdMembersData, HouseholdMembersVariables>`
```dart
/// Result of an Operation Request (query/mutation).
class OperationResult<Data, Variables> {
  OperationResult(this.dataConnect, this.data, this.ref);
  Data data;
  OperationRef<Data, Variables> ref;
  FirebaseDataConnect dataConnect;
}

/// Result of a query request. Created to hold extra variables in the future.
class QueryResult<Data, Variables> extends OperationResult<Data, Variables> {
  QueryResult(super.dataConnect, super.data, super.ref);
}

final result = await SahakaraConnector.instance.householdMembers(
  householdId: householdId,
);
HouseholdMembersData data = result.data;
final ref = result.ref;
```

#### Getting the Ref
Each builder returns an `execute` function, which is a helper function that creates a `Ref` object, and executes the underlying operation.
An example of how to use the `Ref` object is shown below:
```dart
String householdId = ...;

final ref = SahakaraConnector.instance.householdMembers(
  householdId: householdId,
).ref();
ref.execute();

ref.subscribe(...);
```


### UserIdByEmail
#### Required Arguments
```dart
String email = ...;
SahakaraConnector.instance.userIdByEmail(
  email: email,
).execute();
```



#### Return Type
`execute()` returns a `QueryResult<UserIdByEmailData, UserIdByEmailVariables>`
```dart
/// Result of an Operation Request (query/mutation).
class OperationResult<Data, Variables> {
  OperationResult(this.dataConnect, this.data, this.ref);
  Data data;
  OperationRef<Data, Variables> ref;
  FirebaseDataConnect dataConnect;
}

/// Result of a query request. Created to hold extra variables in the future.
class QueryResult<Data, Variables> extends OperationResult<Data, Variables> {
  QueryResult(super.dataConnect, super.data, super.ref);
}

final result = await SahakaraConnector.instance.userIdByEmail(
  email: email,
);
UserIdByEmailData data = result.data;
final ref = result.ref;
```

#### Getting the Ref
Each builder returns an `execute` function, which is a helper function that creates a `Ref` object, and executes the underlying operation.
An example of how to use the `Ref` object is shown below:
```dart
String email = ...;

final ref = SahakaraConnector.instance.userIdByEmail(
  email: email,
).ref();
ref.execute();

ref.subscribe(...);
```


### MaidProfileByEmail
#### Required Arguments
```dart
String email = ...;
SahakaraConnector.instance.maidProfileByEmail(
  email: email,
).execute();
```



#### Return Type
`execute()` returns a `QueryResult<MaidProfileByEmailData, MaidProfileByEmailVariables>`
```dart
/// Result of an Operation Request (query/mutation).
class OperationResult<Data, Variables> {
  OperationResult(this.dataConnect, this.data, this.ref);
  Data data;
  OperationRef<Data, Variables> ref;
  FirebaseDataConnect dataConnect;
}

/// Result of a query request. Created to hold extra variables in the future.
class QueryResult<Data, Variables> extends OperationResult<Data, Variables> {
  QueryResult(super.dataConnect, super.data, super.ref);
}

final result = await SahakaraConnector.instance.maidProfileByEmail(
  email: email,
);
MaidProfileByEmailData data = result.data;
final ref = result.ref;
```

#### Getting the Ref
Each builder returns an `execute` function, which is a helper function that creates a `Ref` object, and executes the underlying operation.
An example of how to use the `Ref` object is shown below:
```dart
String email = ...;

final ref = SahakaraConnector.instance.maidProfileByEmail(
  email: email,
).ref();
ref.execute();

ref.subscribe(...);
```


### AvailableMaids
#### Required Arguments
```dart
// No required arguments
SahakaraConnector.instance.availableMaids().execute();
```



#### Return Type
`execute()` returns a `QueryResult<AvailableMaidsData, void>`
```dart
/// Result of an Operation Request (query/mutation).
class OperationResult<Data, Variables> {
  OperationResult(this.dataConnect, this.data, this.ref);
  Data data;
  OperationRef<Data, Variables> ref;
  FirebaseDataConnect dataConnect;
}

/// Result of a query request. Created to hold extra variables in the future.
class QueryResult<Data, Variables> extends OperationResult<Data, Variables> {
  QueryResult(super.dataConnect, super.data, super.ref);
}

final result = await SahakaraConnector.instance.availableMaids();
AvailableMaidsData data = result.data;
final ref = result.ref;
```

#### Getting the Ref
Each builder returns an `execute` function, which is a helper function that creates a `Ref` object, and executes the underlying operation.
An example of how to use the `Ref` object is shown below:
```dart
final ref = SahakaraConnector.instance.availableMaids().ref();
ref.execute();

ref.subscribe(...);
```


### CurrentContract
#### Required Arguments
```dart
String memberId = ...;
SahakaraConnector.instance.currentContract(
  memberId: memberId,
).execute();
```



#### Return Type
`execute()` returns a `QueryResult<CurrentContractData, CurrentContractVariables>`
```dart
/// Result of an Operation Request (query/mutation).
class OperationResult<Data, Variables> {
  OperationResult(this.dataConnect, this.data, this.ref);
  Data data;
  OperationRef<Data, Variables> ref;
  FirebaseDataConnect dataConnect;
}

/// Result of a query request. Created to hold extra variables in the future.
class QueryResult<Data, Variables> extends OperationResult<Data, Variables> {
  QueryResult(super.dataConnect, super.data, super.ref);
}

final result = await SahakaraConnector.instance.currentContract(
  memberId: memberId,
);
CurrentContractData data = result.data;
final ref = result.ref;
```

#### Getting the Ref
Each builder returns an `execute` function, which is a helper function that creates a `Ref` object, and executes the underlying operation.
An example of how to use the `Ref` object is shown below:
```dart
String memberId = ...;

final ref = SahakaraConnector.instance.currentContract(
  memberId: memberId,
).ref();
ref.execute();

ref.subscribe(...);
```


### HouseholdTasksForDay
#### Required Arguments
```dart
String householdId = ...;
DateTime dueDate = ...;
SahakaraConnector.instance.householdTasksForDay(
  householdId: householdId,
  dueDate: dueDate,
).execute();
```



#### Return Type
`execute()` returns a `QueryResult<HouseholdTasksForDayData, HouseholdTasksForDayVariables>`
```dart
/// Result of an Operation Request (query/mutation).
class OperationResult<Data, Variables> {
  OperationResult(this.dataConnect, this.data, this.ref);
  Data data;
  OperationRef<Data, Variables> ref;
  FirebaseDataConnect dataConnect;
}

/// Result of a query request. Created to hold extra variables in the future.
class QueryResult<Data, Variables> extends OperationResult<Data, Variables> {
  QueryResult(super.dataConnect, super.data, super.ref);
}

final result = await SahakaraConnector.instance.householdTasksForDay(
  householdId: householdId,
  dueDate: dueDate,
);
HouseholdTasksForDayData data = result.data;
final ref = result.ref;
```

#### Getting the Ref
Each builder returns an `execute` function, which is a helper function that creates a `Ref` object, and executes the underlying operation.
An example of how to use the `Ref` object is shown below:
```dart
String householdId = ...;
DateTime dueDate = ...;

final ref = SahakaraConnector.instance.householdTasksForDay(
  householdId: householdId,
  dueDate: dueDate,
).ref();
ref.execute();

ref.subscribe(...);
```


### MyTasksForDay
#### Required Arguments
```dart
DateTime dueDate = ...;
SahakaraConnector.instance.myTasksForDay(
  dueDate: dueDate,
).execute();
```



#### Return Type
`execute()` returns a `QueryResult<MyTasksForDayData, MyTasksForDayVariables>`
```dart
/// Result of an Operation Request (query/mutation).
class OperationResult<Data, Variables> {
  OperationResult(this.dataConnect, this.data, this.ref);
  Data data;
  OperationRef<Data, Variables> ref;
  FirebaseDataConnect dataConnect;
}

/// Result of a query request. Created to hold extra variables in the future.
class QueryResult<Data, Variables> extends OperationResult<Data, Variables> {
  QueryResult(super.dataConnect, super.data, super.ref);
}

final result = await SahakaraConnector.instance.myTasksForDay(
  dueDate: dueDate,
);
MyTasksForDayData data = result.data;
final ref = result.ref;
```

#### Getting the Ref
Each builder returns an `execute` function, which is a helper function that creates a `Ref` object, and executes the underlying operation.
An example of how to use the `Ref` object is shown below:
```dart
DateTime dueDate = ...;

final ref = SahakaraConnector.instance.myTasksForDay(
  dueDate: dueDate,
).ref();
ref.execute();

ref.subscribe(...);
```


### LibraryTasks
#### Required Arguments
```dart
// No required arguments
SahakaraConnector.instance.libraryTasks().execute();
```



#### Return Type
`execute()` returns a `QueryResult<LibraryTasksData, void>`
```dart
/// Result of an Operation Request (query/mutation).
class OperationResult<Data, Variables> {
  OperationResult(this.dataConnect, this.data, this.ref);
  Data data;
  OperationRef<Data, Variables> ref;
  FirebaseDataConnect dataConnect;
}

/// Result of a query request. Created to hold extra variables in the future.
class QueryResult<Data, Variables> extends OperationResult<Data, Variables> {
  QueryResult(super.dataConnect, super.data, super.ref);
}

final result = await SahakaraConnector.instance.libraryTasks();
LibraryTasksData data = result.data;
final ref = result.ref;
```

#### Getting the Ref
Each builder returns an `execute` function, which is a helper function that creates a `Ref` object, and executes the underlying operation.
An example of how to use the `Ref` object is shown below:
```dart
final ref = SahakaraConnector.instance.libraryTasks().ref();
ref.execute();

ref.subscribe(...);
```


### Holidays
#### Required Arguments
```dart
// No required arguments
SahakaraConnector.instance.holidays().execute();
```



#### Return Type
`execute()` returns a `QueryResult<HolidaysData, void>`
```dart
/// Result of an Operation Request (query/mutation).
class OperationResult<Data, Variables> {
  OperationResult(this.dataConnect, this.data, this.ref);
  Data data;
  OperationRef<Data, Variables> ref;
  FirebaseDataConnect dataConnect;
}

/// Result of a query request. Created to hold extra variables in the future.
class QueryResult<Data, Variables> extends OperationResult<Data, Variables> {
  QueryResult(super.dataConnect, super.data, super.ref);
}

final result = await SahakaraConnector.instance.holidays();
HolidaysData data = result.data;
final ref = result.ref;
```

#### Getting the Ref
Each builder returns an `execute` function, which is a helper function that creates a `Ref` object, and executes the underlying operation.
An example of how to use the `Ref` object is shown below:
```dart
final ref = SahakaraConnector.instance.holidays().ref();
ref.execute();

ref.subscribe(...);
```


### MyAttendance
#### Required Arguments
```dart
// No required arguments
SahakaraConnector.instance.myAttendance().execute();
```



#### Return Type
`execute()` returns a `QueryResult<MyAttendanceData, void>`
```dart
/// Result of an Operation Request (query/mutation).
class OperationResult<Data, Variables> {
  OperationResult(this.dataConnect, this.data, this.ref);
  Data data;
  OperationRef<Data, Variables> ref;
  FirebaseDataConnect dataConnect;
}

/// Result of a query request. Created to hold extra variables in the future.
class QueryResult<Data, Variables> extends OperationResult<Data, Variables> {
  QueryResult(super.dataConnect, super.data, super.ref);
}

final result = await SahakaraConnector.instance.myAttendance();
MyAttendanceData data = result.data;
final ref = result.ref;
```

#### Getting the Ref
Each builder returns an `execute` function, which is a helper function that creates a `Ref` object, and executes the underlying operation.
An example of how to use the `Ref` object is shown below:
```dart
final ref = SahakaraConnector.instance.myAttendance().ref();
ref.execute();

ref.subscribe(...);
```


### HouseholdAttendance
#### Required Arguments
```dart
String householdId = ...;
SahakaraConnector.instance.householdAttendance(
  householdId: householdId,
).execute();
```



#### Return Type
`execute()` returns a `QueryResult<HouseholdAttendanceData, HouseholdAttendanceVariables>`
```dart
/// Result of an Operation Request (query/mutation).
class OperationResult<Data, Variables> {
  OperationResult(this.dataConnect, this.data, this.ref);
  Data data;
  OperationRef<Data, Variables> ref;
  FirebaseDataConnect dataConnect;
}

/// Result of a query request. Created to hold extra variables in the future.
class QueryResult<Data, Variables> extends OperationResult<Data, Variables> {
  QueryResult(super.dataConnect, super.data, super.ref);
}

final result = await SahakaraConnector.instance.householdAttendance(
  householdId: householdId,
);
HouseholdAttendanceData data = result.data;
final ref = result.ref;
```

#### Getting the Ref
Each builder returns an `execute` function, which is a helper function that creates a `Ref` object, and executes the underlying operation.
An example of how to use the `Ref` object is shown below:
```dart
String householdId = ...;

final ref = SahakaraConnector.instance.householdAttendance(
  householdId: householdId,
).ref();
ref.execute();

ref.subscribe(...);
```


### MyLeaveRequests
#### Required Arguments
```dart
// No required arguments
SahakaraConnector.instance.myLeaveRequests().execute();
```



#### Return Type
`execute()` returns a `QueryResult<MyLeaveRequestsData, void>`
```dart
/// Result of an Operation Request (query/mutation).
class OperationResult<Data, Variables> {
  OperationResult(this.dataConnect, this.data, this.ref);
  Data data;
  OperationRef<Data, Variables> ref;
  FirebaseDataConnect dataConnect;
}

/// Result of a query request. Created to hold extra variables in the future.
class QueryResult<Data, Variables> extends OperationResult<Data, Variables> {
  QueryResult(super.dataConnect, super.data, super.ref);
}

final result = await SahakaraConnector.instance.myLeaveRequests();
MyLeaveRequestsData data = result.data;
final ref = result.ref;
```

#### Getting the Ref
Each builder returns an `execute` function, which is a helper function that creates a `Ref` object, and executes the underlying operation.
An example of how to use the `Ref` object is shown below:
```dart
final ref = SahakaraConnector.instance.myLeaveRequests().ref();
ref.execute();

ref.subscribe(...);
```


### HouseholdLeaveRequests
#### Required Arguments
```dart
String householdId = ...;
SahakaraConnector.instance.householdLeaveRequests(
  householdId: householdId,
).execute();
```



#### Return Type
`execute()` returns a `QueryResult<HouseholdLeaveRequestsData, HouseholdLeaveRequestsVariables>`
```dart
/// Result of an Operation Request (query/mutation).
class OperationResult<Data, Variables> {
  OperationResult(this.dataConnect, this.data, this.ref);
  Data data;
  OperationRef<Data, Variables> ref;
  FirebaseDataConnect dataConnect;
}

/// Result of a query request. Created to hold extra variables in the future.
class QueryResult<Data, Variables> extends OperationResult<Data, Variables> {
  QueryResult(super.dataConnect, super.data, super.ref);
}

final result = await SahakaraConnector.instance.householdLeaveRequests(
  householdId: householdId,
);
HouseholdLeaveRequestsData data = result.data;
final ref = result.ref;
```

#### Getting the Ref
Each builder returns an `execute` function, which is a helper function that creates a `Ref` object, and executes the underlying operation.
An example of how to use the `Ref` object is shown below:
```dart
String householdId = ...;

final ref = SahakaraConnector.instance.householdLeaveRequests(
  householdId: householdId,
).ref();
ref.execute();

ref.subscribe(...);
```


### MySalaryPayments
#### Required Arguments
```dart
// No required arguments
SahakaraConnector.instance.mySalaryPayments().execute();
```



#### Return Type
`execute()` returns a `QueryResult<MySalaryPaymentsData, void>`
```dart
/// Result of an Operation Request (query/mutation).
class OperationResult<Data, Variables> {
  OperationResult(this.dataConnect, this.data, this.ref);
  Data data;
  OperationRef<Data, Variables> ref;
  FirebaseDataConnect dataConnect;
}

/// Result of a query request. Created to hold extra variables in the future.
class QueryResult<Data, Variables> extends OperationResult<Data, Variables> {
  QueryResult(super.dataConnect, super.data, super.ref);
}

final result = await SahakaraConnector.instance.mySalaryPayments();
MySalaryPaymentsData data = result.data;
final ref = result.ref;
```

#### Getting the Ref
Each builder returns an `execute` function, which is a helper function that creates a `Ref` object, and executes the underlying operation.
An example of how to use the `Ref` object is shown below:
```dart
final ref = SahakaraConnector.instance.mySalaryPayments().ref();
ref.execute();

ref.subscribe(...);
```


### HouseholdSalaryPayments
#### Required Arguments
```dart
String householdId = ...;
SahakaraConnector.instance.householdSalaryPayments(
  householdId: householdId,
).execute();
```



#### Return Type
`execute()` returns a `QueryResult<HouseholdSalaryPaymentsData, HouseholdSalaryPaymentsVariables>`
```dart
/// Result of an Operation Request (query/mutation).
class OperationResult<Data, Variables> {
  OperationResult(this.dataConnect, this.data, this.ref);
  Data data;
  OperationRef<Data, Variables> ref;
  FirebaseDataConnect dataConnect;
}

/// Result of a query request. Created to hold extra variables in the future.
class QueryResult<Data, Variables> extends OperationResult<Data, Variables> {
  QueryResult(super.dataConnect, super.data, super.ref);
}

final result = await SahakaraConnector.instance.householdSalaryPayments(
  householdId: householdId,
);
HouseholdSalaryPaymentsData data = result.data;
final ref = result.ref;
```

#### Getting the Ref
Each builder returns an `execute` function, which is a helper function that creates a `Ref` object, and executes the underlying operation.
An example of how to use the `Ref` object is shown below:
```dart
String householdId = ...;

final ref = SahakaraConnector.instance.householdSalaryPayments(
  householdId: householdId,
).ref();
ref.execute();

ref.subscribe(...);
```


### MyAdvanceRequests
#### Required Arguments
```dart
// No required arguments
SahakaraConnector.instance.myAdvanceRequests().execute();
```



#### Return Type
`execute()` returns a `QueryResult<MyAdvanceRequestsData, void>`
```dart
/// Result of an Operation Request (query/mutation).
class OperationResult<Data, Variables> {
  OperationResult(this.dataConnect, this.data, this.ref);
  Data data;
  OperationRef<Data, Variables> ref;
  FirebaseDataConnect dataConnect;
}

/// Result of a query request. Created to hold extra variables in the future.
class QueryResult<Data, Variables> extends OperationResult<Data, Variables> {
  QueryResult(super.dataConnect, super.data, super.ref);
}

final result = await SahakaraConnector.instance.myAdvanceRequests();
MyAdvanceRequestsData data = result.data;
final ref = result.ref;
```

#### Getting the Ref
Each builder returns an `execute` function, which is a helper function that creates a `Ref` object, and executes the underlying operation.
An example of how to use the `Ref` object is shown below:
```dart
final ref = SahakaraConnector.instance.myAdvanceRequests().ref();
ref.execute();

ref.subscribe(...);
```


### HouseholdAdvanceRequests
#### Required Arguments
```dart
String householdId = ...;
SahakaraConnector.instance.householdAdvanceRequests(
  householdId: householdId,
).execute();
```



#### Return Type
`execute()` returns a `QueryResult<HouseholdAdvanceRequestsData, HouseholdAdvanceRequestsVariables>`
```dart
/// Result of an Operation Request (query/mutation).
class OperationResult<Data, Variables> {
  OperationResult(this.dataConnect, this.data, this.ref);
  Data data;
  OperationRef<Data, Variables> ref;
  FirebaseDataConnect dataConnect;
}

/// Result of a query request. Created to hold extra variables in the future.
class QueryResult<Data, Variables> extends OperationResult<Data, Variables> {
  QueryResult(super.dataConnect, super.data, super.ref);
}

final result = await SahakaraConnector.instance.householdAdvanceRequests(
  householdId: householdId,
);
HouseholdAdvanceRequestsData data = result.data;
final ref = result.ref;
```

#### Getting the Ref
Each builder returns an `execute` function, which is a helper function that creates a `Ref` object, and executes the underlying operation.
An example of how to use the `Ref` object is shown below:
```dart
String householdId = ...;

final ref = SahakaraConnector.instance.householdAdvanceRequests(
  householdId: householdId,
).ref();
ref.execute();

ref.subscribe(...);
```


### AdminHouseholds
#### Required Arguments
```dart
// No required arguments
SahakaraConnector.instance.adminHouseholds().execute();
```



#### Return Type
`execute()` returns a `QueryResult<AdminHouseholdsData, void>`
```dart
/// Result of an Operation Request (query/mutation).
class OperationResult<Data, Variables> {
  OperationResult(this.dataConnect, this.data, this.ref);
  Data data;
  OperationRef<Data, Variables> ref;
  FirebaseDataConnect dataConnect;
}

/// Result of a query request. Created to hold extra variables in the future.
class QueryResult<Data, Variables> extends OperationResult<Data, Variables> {
  QueryResult(super.dataConnect, super.data, super.ref);
}

final result = await SahakaraConnector.instance.adminHouseholds();
AdminHouseholdsData data = result.data;
final ref = result.ref;
```

#### Getting the Ref
Each builder returns an `execute` function, which is a helper function that creates a `Ref` object, and executes the underlying operation.
An example of how to use the `Ref` object is shown below:
```dart
final ref = SahakaraConnector.instance.adminHouseholds().ref();
ref.execute();

ref.subscribe(...);
```


### AdminPaymentPlans
#### Required Arguments
```dart
// No required arguments
SahakaraConnector.instance.adminPaymentPlans().execute();
```



#### Return Type
`execute()` returns a `QueryResult<AdminPaymentPlansData, void>`
```dart
/// Result of an Operation Request (query/mutation).
class OperationResult<Data, Variables> {
  OperationResult(this.dataConnect, this.data, this.ref);
  Data data;
  OperationRef<Data, Variables> ref;
  FirebaseDataConnect dataConnect;
}

/// Result of a query request. Created to hold extra variables in the future.
class QueryResult<Data, Variables> extends OperationResult<Data, Variables> {
  QueryResult(super.dataConnect, super.data, super.ref);
}

final result = await SahakaraConnector.instance.adminPaymentPlans();
AdminPaymentPlansData data = result.data;
final ref = result.ref;
```

#### Getting the Ref
Each builder returns an `execute` function, which is a helper function that creates a `Ref` object, and executes the underlying operation.
An example of how to use the `Ref` object is shown below:
```dart
final ref = SahakaraConnector.instance.adminPaymentPlans().ref();
ref.execute();

ref.subscribe(...);
```


### GetGroceryItems
#### Required Arguments
```dart
String householdId = ...;
SahakaraConnector.instance.getGroceryItems(
  householdId: householdId,
).execute();
```



#### Return Type
`execute()` returns a `QueryResult<GetGroceryItemsData, GetGroceryItemsVariables>`
```dart
/// Result of an Operation Request (query/mutation).
class OperationResult<Data, Variables> {
  OperationResult(this.dataConnect, this.data, this.ref);
  Data data;
  OperationRef<Data, Variables> ref;
  FirebaseDataConnect dataConnect;
}

/// Result of a query request. Created to hold extra variables in the future.
class QueryResult<Data, Variables> extends OperationResult<Data, Variables> {
  QueryResult(super.dataConnect, super.data, super.ref);
}

final result = await SahakaraConnector.instance.getGroceryItems(
  householdId: householdId,
);
GetGroceryItemsData data = result.data;
final ref = result.ref;
```

#### Getting the Ref
Each builder returns an `execute` function, which is a helper function that creates a `Ref` object, and executes the underlying operation.
An example of how to use the `Ref` object is shown below:
```dart
String householdId = ...;

final ref = SahakaraConnector.instance.getGroceryItems(
  householdId: householdId,
).ref();
ref.execute();

ref.subscribe(...);
```


### ActiveTaskTemplates
#### Required Arguments
```dart
String householdId = ...;
SahakaraConnector.instance.activeTaskTemplates(
  householdId: householdId,
).execute();
```



#### Return Type
`execute()` returns a `QueryResult<ActiveTaskTemplatesData, ActiveTaskTemplatesVariables>`
```dart
/// Result of an Operation Request (query/mutation).
class OperationResult<Data, Variables> {
  OperationResult(this.dataConnect, this.data, this.ref);
  Data data;
  OperationRef<Data, Variables> ref;
  FirebaseDataConnect dataConnect;
}

/// Result of a query request. Created to hold extra variables in the future.
class QueryResult<Data, Variables> extends OperationResult<Data, Variables> {
  QueryResult(super.dataConnect, super.data, super.ref);
}

final result = await SahakaraConnector.instance.activeTaskTemplates(
  householdId: householdId,
);
ActiveTaskTemplatesData data = result.data;
final ref = result.ref;
```

#### Getting the Ref
Each builder returns an `execute` function, which is a helper function that creates a `Ref` object, and executes the underlying operation.
An example of how to use the `Ref` object is shown below:
```dart
String householdId = ...;

final ref = SahakaraConnector.instance.activeTaskTemplates(
  householdId: householdId,
).ref();
ref.execute();

ref.subscribe(...);
```

## Mutations

### ClaimInvitedProfile
#### Required Arguments
```dart
// No required arguments
SahakaraConnector.instance.claimInvitedProfile().execute();
```



#### Return Type
`execute()` returns a `OperationResult<ClaimInvitedProfileData, void>`
```dart
/// Result of an Operation Request (query/mutation).
class OperationResult<Data, Variables> {
  OperationResult(this.dataConnect, this.data, this.ref);
  Data data;
  OperationRef<Data, Variables> ref;
  FirebaseDataConnect dataConnect;
}

final result = await SahakaraConnector.instance.claimInvitedProfile();
ClaimInvitedProfileData data = result.data;
final ref = result.ref;
```

#### Getting the Ref
Each builder returns an `execute` function, which is a helper function that creates a `Ref` object, and executes the underlying operation.
An example of how to use the `Ref` object is shown below:
```dart
final ref = SahakaraConnector.instance.claimInvitedProfile().ref();
ref.execute();
```


### CreateMyProfile
#### Required Arguments
```dart
String name = ...;
AccountType accountType = ...;
SahakaraConnector.instance.createMyProfile(
  name: name,
  accountType: accountType,
).execute();
```



#### Return Type
`execute()` returns a `OperationResult<CreateMyProfileData, CreateMyProfileVariables>`
```dart
/// Result of an Operation Request (query/mutation).
class OperationResult<Data, Variables> {
  OperationResult(this.dataConnect, this.data, this.ref);
  Data data;
  OperationRef<Data, Variables> ref;
  FirebaseDataConnect dataConnect;
}

final result = await SahakaraConnector.instance.createMyProfile(
  name: name,
  accountType: accountType,
);
CreateMyProfileData data = result.data;
final ref = result.ref;
```

#### Getting the Ref
Each builder returns an `execute` function, which is a helper function that creates a `Ref` object, and executes the underlying operation.
An example of how to use the `Ref` object is shown below:
```dart
String name = ...;
AccountType accountType = ...;

final ref = SahakaraConnector.instance.createMyProfile(
  name: name,
  accountType: accountType,
).ref();
ref.execute();
```


### SetMyName
#### Required Arguments
```dart
String name = ...;
SahakaraConnector.instance.setMyName(
  name: name,
).execute();
```



#### Return Type
`execute()` returns a `OperationResult<SetMyNameData, SetMyNameVariables>`
```dart
/// Result of an Operation Request (query/mutation).
class OperationResult<Data, Variables> {
  OperationResult(this.dataConnect, this.data, this.ref);
  Data data;
  OperationRef<Data, Variables> ref;
  FirebaseDataConnect dataConnect;
}

final result = await SahakaraConnector.instance.setMyName(
  name: name,
);
SetMyNameData data = result.data;
final ref = result.ref;
```

#### Getting the Ref
Each builder returns an `execute` function, which is a helper function that creates a `Ref` object, and executes the underlying operation.
An example of how to use the `Ref` object is shown below:
```dart
String name = ...;

final ref = SahakaraConnector.instance.setMyName(
  name: name,
).ref();
ref.execute();
```


### SetMyProfile
#### Required Arguments
```dart
String name = ...;
String preferredAreas = ...;
AppLanguage spokenLanguages = ...;
SahakaraConnector.instance.setMyProfile(
  name: name,
  preferredAreas: preferredAreas,
  spokenLanguages: spokenLanguages,
).execute();
```

#### Optional Arguments
We return a builder for each query. For SetMyProfile, we created `SetMyProfileBuilder`. For queries and mutations with optional parameters, we return a builder class.
The builder pattern allows Data Connect to distinguish between fields that haven't been set and fields that have been set to null. A field can be set by calling its respective setter method like below:
```dart
class SetMyProfileVariablesBuilder {
  ...
   SetMyProfileVariablesBuilder workCategories(List<TaskCategory>? t) {
   _workCategories.value = t;
   return this;
  }
  SetMyProfileVariablesBuilder workArrangements(List<MaidWorkArrangement>? t) {
   _workArrangements.value = t;
   return this;
  }

  ...
}
SahakaraConnector.instance.setMyProfile(
  name: name,
  preferredAreas: preferredAreas,
  spokenLanguages: spokenLanguages,
)
.workCategories(workCategories)
.workArrangements(workArrangements)
.execute();
```

#### Return Type
`execute()` returns a `OperationResult<SetMyProfileData, SetMyProfileVariables>`
```dart
/// Result of an Operation Request (query/mutation).
class OperationResult<Data, Variables> {
  OperationResult(this.dataConnect, this.data, this.ref);
  Data data;
  OperationRef<Data, Variables> ref;
  FirebaseDataConnect dataConnect;
}

final result = await SahakaraConnector.instance.setMyProfile(
  name: name,
  preferredAreas: preferredAreas,
  spokenLanguages: spokenLanguages,
);
SetMyProfileData data = result.data;
final ref = result.ref;
```

#### Getting the Ref
Each builder returns an `execute` function, which is a helper function that creates a `Ref` object, and executes the underlying operation.
An example of how to use the `Ref` object is shown below:
```dart
String name = ...;
String preferredAreas = ...;
AppLanguage spokenLanguages = ...;

final ref = SahakaraConnector.instance.setMyProfile(
  name: name,
  preferredAreas: preferredAreas,
  spokenLanguages: spokenLanguages,
).ref();
ref.execute();
```


### SetMyProfilePhoto
#### Required Arguments
```dart
// No required arguments
SahakaraConnector.instance.setMyProfilePhoto().execute();
```

#### Optional Arguments
We return a builder for each query. For SetMyProfilePhoto, we created `SetMyProfilePhotoBuilder`. For queries and mutations with optional parameters, we return a builder class.
The builder pattern allows Data Connect to distinguish between fields that haven't been set and fields that have been set to null. A field can be set by calling its respective setter method like below:
```dart
class SetMyProfilePhotoVariablesBuilder {
  ...
 
  SetMyProfilePhotoVariablesBuilder profilePhoto(String? t) {
   _profilePhoto.value = t;
   return this;
  }

  ...
}
SahakaraConnector.instance.setMyProfilePhoto()
.profilePhoto(profilePhoto)
.execute();
```

#### Return Type
`execute()` returns a `OperationResult<SetMyProfilePhotoData, SetMyProfilePhotoVariables>`
```dart
/// Result of an Operation Request (query/mutation).
class OperationResult<Data, Variables> {
  OperationResult(this.dataConnect, this.data, this.ref);
  Data data;
  OperationRef<Data, Variables> ref;
  FirebaseDataConnect dataConnect;
}

final result = await SahakaraConnector.instance.setMyProfilePhoto();
SetMyProfilePhotoData data = result.data;
final ref = result.ref;
```

#### Getting the Ref
Each builder returns an `execute` function, which is a helper function that creates a `Ref` object, and executes the underlying operation.
An example of how to use the `Ref` object is shown below:
```dart
final ref = SahakaraConnector.instance.setMyProfilePhoto().ref();
ref.execute();
```


### SetMyLanguage
#### Required Arguments
```dart
AppLanguage language = ...;
SahakaraConnector.instance.setMyLanguage(
  language: language,
).execute();
```



#### Return Type
`execute()` returns a `OperationResult<SetMyLanguageData, SetMyLanguageVariables>`
```dart
/// Result of an Operation Request (query/mutation).
class OperationResult<Data, Variables> {
  OperationResult(this.dataConnect, this.data, this.ref);
  Data data;
  OperationRef<Data, Variables> ref;
  FirebaseDataConnect dataConnect;
}

final result = await SahakaraConnector.instance.setMyLanguage(
  language: language,
);
SetMyLanguageData data = result.data;
final ref = result.ref;
```

#### Getting the Ref
Each builder returns an `execute` function, which is a helper function that creates a `Ref` object, and executes the underlying operation.
An example of how to use the `Ref` object is shown below:
```dart
AppLanguage language = ...;

final ref = SahakaraConnector.instance.setMyLanguage(
  language: language,
).ref();
ref.execute();
```


### SaveMyFcmToken
#### Required Arguments
```dart
String token = ...;
SahakaraConnector.instance.saveMyFcmToken(
  token: token,
).execute();
```

#### Optional Arguments
We return a builder for each query. For SaveMyFcmToken, we created `SaveMyFcmTokenBuilder`. For queries and mutations with optional parameters, we return a builder class.
The builder pattern allows Data Connect to distinguish between fields that haven't been set and fields that have been set to null. A field can be set by calling its respective setter method like below:
```dart
class SaveMyFcmTokenVariablesBuilder {
  ...
   SaveMyFcmTokenVariablesBuilder previousToken(String? t) {
   _previousToken.value = t;
   return this;
  }

  ...
}
SahakaraConnector.instance.saveMyFcmToken(
  token: token,
)
.previousToken(previousToken)
.execute();
```

#### Return Type
`execute()` returns a `OperationResult<SaveMyFcmTokenData, SaveMyFcmTokenVariables>`
```dart
/// Result of an Operation Request (query/mutation).
class OperationResult<Data, Variables> {
  OperationResult(this.dataConnect, this.data, this.ref);
  Data data;
  OperationRef<Data, Variables> ref;
  FirebaseDataConnect dataConnect;
}

final result = await SahakaraConnector.instance.saveMyFcmToken(
  token: token,
);
SaveMyFcmTokenData data = result.data;
final ref = result.ref;
```

#### Getting the Ref
Each builder returns an `execute` function, which is a helper function that creates a `Ref` object, and executes the underlying operation.
An example of how to use the `Ref` object is shown below:
```dart
String token = ...;

final ref = SahakaraConnector.instance.saveMyFcmToken(
  token: token,
).ref();
ref.execute();
```


### RemoveMyFcmToken
#### Required Arguments
```dart
String token = ...;
SahakaraConnector.instance.removeMyFcmToken(
  token: token,
).execute();
```



#### Return Type
`execute()` returns a `OperationResult<RemoveMyFcmTokenData, RemoveMyFcmTokenVariables>`
```dart
/// Result of an Operation Request (query/mutation).
class OperationResult<Data, Variables> {
  OperationResult(this.dataConnect, this.data, this.ref);
  Data data;
  OperationRef<Data, Variables> ref;
  FirebaseDataConnect dataConnect;
}

final result = await SahakaraConnector.instance.removeMyFcmToken(
  token: token,
);
RemoveMyFcmTokenData data = result.data;
final ref = result.ref;
```

#### Getting the Ref
Each builder returns an `execute` function, which is a helper function that creates a `Ref` object, and executes the underlying operation.
An example of how to use the `Ref` object is shown below:
```dart
String token = ...;

final ref = SahakaraConnector.instance.removeMyFcmToken(
  token: token,
).ref();
ref.execute();
```


### RemoveInvalidFcmToken
#### Required Arguments
```dart
String token = ...;
SahakaraConnector.instance.removeInvalidFcmToken(
  token: token,
).execute();
```



#### Return Type
`execute()` returns a `OperationResult<RemoveInvalidFcmTokenData, RemoveInvalidFcmTokenVariables>`
```dart
/// Result of an Operation Request (query/mutation).
class OperationResult<Data, Variables> {
  OperationResult(this.dataConnect, this.data, this.ref);
  Data data;
  OperationRef<Data, Variables> ref;
  FirebaseDataConnect dataConnect;
}

final result = await SahakaraConnector.instance.removeInvalidFcmToken(
  token: token,
);
RemoveInvalidFcmTokenData data = result.data;
final ref = result.ref;
```

#### Getting the Ref
Each builder returns an `execute` function, which is a helper function that creates a `Ref` object, and executes the underlying operation.
An example of how to use the `Ref` object is shown below:
```dart
String token = ...;

final ref = SahakaraConnector.instance.removeInvalidFcmToken(
  token: token,
).ref();
ref.execute();
```


### DeleteExpiredChatMessages
#### Required Arguments
```dart
Timestamp expiredBefore = ...;
SahakaraConnector.instance.deleteExpiredChatMessages(
  expiredBefore: expiredBefore,
).execute();
```



#### Return Type
`execute()` returns a `OperationResult<DeleteExpiredChatMessagesData, DeleteExpiredChatMessagesVariables>`
```dart
/// Result of an Operation Request (query/mutation).
class OperationResult<Data, Variables> {
  OperationResult(this.dataConnect, this.data, this.ref);
  Data data;
  OperationRef<Data, Variables> ref;
  FirebaseDataConnect dataConnect;
}

final result = await SahakaraConnector.instance.deleteExpiredChatMessages(
  expiredBefore: expiredBefore,
);
DeleteExpiredChatMessagesData data = result.data;
final ref = result.ref;
```

#### Getting the Ref
Each builder returns an `execute` function, which is a helper function that creates a `Ref` object, and executes the underlying operation.
An example of how to use the `Ref` object is shown below:
```dart
Timestamp expiredBefore = ...;

final ref = SahakaraConnector.instance.deleteExpiredChatMessages(
  expiredBefore: expiredBefore,
).ref();
ref.execute();
```


### CreateChatThread
#### Required Arguments
```dart
String ownerId = ...;
String maidId = ...;
SahakaraConnector.instance.createChatThread(
  ownerId: ownerId,
  maidId: maidId,
).execute();
```



#### Return Type
`execute()` returns a `OperationResult<CreateChatThreadData, CreateChatThreadVariables>`
```dart
/// Result of an Operation Request (query/mutation).
class OperationResult<Data, Variables> {
  OperationResult(this.dataConnect, this.data, this.ref);
  Data data;
  OperationRef<Data, Variables> ref;
  FirebaseDataConnect dataConnect;
}

final result = await SahakaraConnector.instance.createChatThread(
  ownerId: ownerId,
  maidId: maidId,
);
CreateChatThreadData data = result.data;
final ref = result.ref;
```

#### Getting the Ref
Each builder returns an `execute` function, which is a helper function that creates a `Ref` object, and executes the underlying operation.
An example of how to use the `Ref` object is shown below:
```dart
String ownerId = ...;
String maidId = ...;

final ref = SahakaraConnector.instance.createChatThread(
  ownerId: ownerId,
  maidId: maidId,
).ref();
ref.execute();
```


### SendChatMessage
#### Required Arguments
```dart
String threadId = ...;
String body = ...;
SahakaraConnector.instance.sendChatMessage(
  threadId: threadId,
  body: body,
).execute();
```



#### Return Type
`execute()` returns a `OperationResult<SendChatMessageData, SendChatMessageVariables>`
```dart
/// Result of an Operation Request (query/mutation).
class OperationResult<Data, Variables> {
  OperationResult(this.dataConnect, this.data, this.ref);
  Data data;
  OperationRef<Data, Variables> ref;
  FirebaseDataConnect dataConnect;
}

final result = await SahakaraConnector.instance.sendChatMessage(
  threadId: threadId,
  body: body,
);
SendChatMessageData data = result.data;
final ref = result.ref;
```

#### Getting the Ref
Each builder returns an `execute` function, which is a helper function that creates a `Ref` object, and executes the underlying operation.
An example of how to use the `Ref` object is shown below:
```dart
String threadId = ...;
String body = ...;

final ref = SahakaraConnector.instance.sendChatMessage(
  threadId: threadId,
  body: body,
).ref();
ref.execute();
```


### SetHouseholdArea
#### Required Arguments
```dart
String householdId = ...;
SahakaraConnector.instance.setHouseholdArea(
  householdId: householdId,
).execute();
```

#### Optional Arguments
We return a builder for each query. For SetHouseholdArea, we created `SetHouseholdAreaBuilder`. For queries and mutations with optional parameters, we return a builder class.
The builder pattern allows Data Connect to distinguish between fields that haven't been set and fields that have been set to null. A field can be set by calling its respective setter method like below:
```dart
class SetHouseholdAreaVariablesBuilder {
  ...
   SetHouseholdAreaVariablesBuilder area(String? t) {
   _area.value = t;
   return this;
  }

  ...
}
SahakaraConnector.instance.setHouseholdArea(
  householdId: householdId,
)
.area(area)
.execute();
```

#### Return Type
`execute()` returns a `OperationResult<SetHouseholdAreaData, SetHouseholdAreaVariables>`
```dart
/// Result of an Operation Request (query/mutation).
class OperationResult<Data, Variables> {
  OperationResult(this.dataConnect, this.data, this.ref);
  Data data;
  OperationRef<Data, Variables> ref;
  FirebaseDataConnect dataConnect;
}

final result = await SahakaraConnector.instance.setHouseholdArea(
  householdId: householdId,
);
SetHouseholdAreaData data = result.data;
final ref = result.ref;
```

#### Getting the Ref
Each builder returns an `execute` function, which is a helper function that creates a `Ref` object, and executes the underlying operation.
An example of how to use the `Ref` object is shown below:
```dart
String householdId = ...;

final ref = SahakaraConnector.instance.setHouseholdArea(
  householdId: householdId,
).ref();
ref.execute();
```


### CreateHousehold
#### Required Arguments
```dart
String name = ...;
SahakaraConnector.instance.createHousehold(
  name: name,
).execute();
```

#### Optional Arguments
We return a builder for each query. For CreateHousehold, we created `CreateHouseholdBuilder`. For queries and mutations with optional parameters, we return a builder class.
The builder pattern allows Data Connect to distinguish between fields that haven't been set and fields that have been set to null. A field can be set by calling its respective setter method like below:
```dart
class CreateHouseholdVariablesBuilder {
  ...
   CreateHouseholdVariablesBuilder address(String? t) {
   _address.value = t;
   return this;
  }

  ...
}
SahakaraConnector.instance.createHousehold(
  name: name,
)
.address(address)
.execute();
```

#### Return Type
`execute()` returns a `OperationResult<CreateHouseholdData, CreateHouseholdVariables>`
```dart
/// Result of an Operation Request (query/mutation).
class OperationResult<Data, Variables> {
  OperationResult(this.dataConnect, this.data, this.ref);
  Data data;
  OperationRef<Data, Variables> ref;
  FirebaseDataConnect dataConnect;
}

final result = await SahakaraConnector.instance.createHousehold(
  name: name,
);
CreateHouseholdData data = result.data;
final ref = result.ref;
```

#### Getting the Ref
Each builder returns an `execute` function, which is a helper function that creates a `Ref` object, and executes the underlying operation.
An example of how to use the `Ref` object is shown below:
```dart
String name = ...;

final ref = SahakaraConnector.instance.createHousehold(
  name: name,
).ref();
ref.execute();
```


### AddHouseholdMember
#### Required Arguments
```dart
String householdId = ...;
String userId = ...;
MemberRole role = ...;
PayType payType = ...;
double rate = ...;
SahakaraConnector.instance.addHouseholdMember(
  householdId: householdId,
  userId: userId,
  role: role,
  payType: payType,
  rate: rate,
).execute();
```

#### Optional Arguments
We return a builder for each query. For AddHouseholdMember, we created `AddHouseholdMemberBuilder`. For queries and mutations with optional parameters, we return a builder class.
The builder pattern allows Data Connect to distinguish between fields that haven't been set and fields that have been set to null. A field can be set by calling its respective setter method like below:
```dart
class AddHouseholdMemberVariablesBuilder {
  ...
   AddHouseholdMemberVariablesBuilder allowance(double? t) {
   _allowance.value = t;
   return this;
  }
  AddHouseholdMemberVariablesBuilder durationMonths(int? t) {
   _durationMonths.value = t;
   return this;
  }
  AddHouseholdMemberVariablesBuilder durationDays(int? t) {
   _durationDays.value = t;
   return this;
  }
  AddHouseholdMemberVariablesBuilder offDays(String? t) {
   _offDays.value = t;
   return this;
  }
  AddHouseholdMemberVariablesBuilder workingHours(String? t) {
   _workingHours.value = t;
   return this;
  }

  ...
}
SahakaraConnector.instance.addHouseholdMember(
  householdId: householdId,
  userId: userId,
  role: role,
  payType: payType,
  rate: rate,
)
.allowance(allowance)
.durationMonths(durationMonths)
.durationDays(durationDays)
.offDays(offDays)
.workingHours(workingHours)
.execute();
```

#### Return Type
`execute()` returns a `OperationResult<AddHouseholdMemberData, AddHouseholdMemberVariables>`
```dart
/// Result of an Operation Request (query/mutation).
class OperationResult<Data, Variables> {
  OperationResult(this.dataConnect, this.data, this.ref);
  Data data;
  OperationRef<Data, Variables> ref;
  FirebaseDataConnect dataConnect;
}

final result = await SahakaraConnector.instance.addHouseholdMember(
  householdId: householdId,
  userId: userId,
  role: role,
  payType: payType,
  rate: rate,
);
AddHouseholdMemberData data = result.data;
final ref = result.ref;
```

#### Getting the Ref
Each builder returns an `execute` function, which is a helper function that creates a `Ref` object, and executes the underlying operation.
An example of how to use the `Ref` object is shown below:
```dart
String householdId = ...;
String userId = ...;
MemberRole role = ...;
PayType payType = ...;
double rate = ...;

final ref = SahakaraConnector.instance.addHouseholdMember(
  householdId: householdId,
  userId: userId,
  role: role,
  payType: payType,
  rate: rate,
).ref();
ref.execute();
```


### InviteHouseholdMember
#### Required Arguments
```dart
String householdId = ...;
String email = ...;
MemberRole role = ...;
PayType payType = ...;
double rate = ...;
SahakaraConnector.instance.inviteHouseholdMember(
  householdId: householdId,
  email: email,
  role: role,
  payType: payType,
  rate: rate,
).execute();
```

#### Optional Arguments
We return a builder for each query. For InviteHouseholdMember, we created `InviteHouseholdMemberBuilder`. For queries and mutations with optional parameters, we return a builder class.
The builder pattern allows Data Connect to distinguish between fields that haven't been set and fields that have been set to null. A field can be set by calling its respective setter method like below:
```dart
class InviteHouseholdMemberVariablesBuilder {
  ...
   InviteHouseholdMemberVariablesBuilder allowance(double? t) {
   _allowance.value = t;
   return this;
  }
  InviteHouseholdMemberVariablesBuilder durationMonths(int? t) {
   _durationMonths.value = t;
   return this;
  }
  InviteHouseholdMemberVariablesBuilder durationDays(int? t) {
   _durationDays.value = t;
   return this;
  }
  InviteHouseholdMemberVariablesBuilder offDays(String? t) {
   _offDays.value = t;
   return this;
  }
  InviteHouseholdMemberVariablesBuilder workingHours(String? t) {
   _workingHours.value = t;
   return this;
  }

  ...
}
SahakaraConnector.instance.inviteHouseholdMember(
  householdId: householdId,
  email: email,
  role: role,
  payType: payType,
  rate: rate,
)
.allowance(allowance)
.durationMonths(durationMonths)
.durationDays(durationDays)
.offDays(offDays)
.workingHours(workingHours)
.execute();
```

#### Return Type
`execute()` returns a `OperationResult<InviteHouseholdMemberData, InviteHouseholdMemberVariables>`
```dart
/// Result of an Operation Request (query/mutation).
class OperationResult<Data, Variables> {
  OperationResult(this.dataConnect, this.data, this.ref);
  Data data;
  OperationRef<Data, Variables> ref;
  FirebaseDataConnect dataConnect;
}

final result = await SahakaraConnector.instance.inviteHouseholdMember(
  householdId: householdId,
  email: email,
  role: role,
  payType: payType,
  rate: rate,
);
InviteHouseholdMemberData data = result.data;
final ref = result.ref;
```

#### Getting the Ref
Each builder returns an `execute` function, which is a helper function that creates a `Ref` object, and executes the underlying operation.
An example of how to use the `Ref` object is shown below:
```dart
String householdId = ...;
String email = ...;
MemberRole role = ...;
PayType payType = ...;
double rate = ...;

final ref = SahakaraConnector.instance.inviteHouseholdMember(
  householdId: householdId,
  email: email,
  role: role,
  payType: payType,
  rate: rate,
).ref();
ref.execute();
```


### ReinviteHouseholdMember
#### Required Arguments
```dart
String householdId = ...;
String userId = ...;
MemberRole role = ...;
PayType payType = ...;
double rate = ...;
SahakaraConnector.instance.reinviteHouseholdMember(
  householdId: householdId,
  userId: userId,
  role: role,
  payType: payType,
  rate: rate,
).execute();
```

#### Optional Arguments
We return a builder for each query. For ReinviteHouseholdMember, we created `ReinviteHouseholdMemberBuilder`. For queries and mutations with optional parameters, we return a builder class.
The builder pattern allows Data Connect to distinguish between fields that haven't been set and fields that have been set to null. A field can be set by calling its respective setter method like below:
```dart
class ReinviteHouseholdMemberVariablesBuilder {
  ...
   ReinviteHouseholdMemberVariablesBuilder allowance(double? t) {
   _allowance.value = t;
   return this;
  }
  ReinviteHouseholdMemberVariablesBuilder durationMonths(int? t) {
   _durationMonths.value = t;
   return this;
  }
  ReinviteHouseholdMemberVariablesBuilder durationDays(int? t) {
   _durationDays.value = t;
   return this;
  }
  ReinviteHouseholdMemberVariablesBuilder offDays(String? t) {
   _offDays.value = t;
   return this;
  }
  ReinviteHouseholdMemberVariablesBuilder workingHours(String? t) {
   _workingHours.value = t;
   return this;
  }

  ...
}
SahakaraConnector.instance.reinviteHouseholdMember(
  householdId: householdId,
  userId: userId,
  role: role,
  payType: payType,
  rate: rate,
)
.allowance(allowance)
.durationMonths(durationMonths)
.durationDays(durationDays)
.offDays(offDays)
.workingHours(workingHours)
.execute();
```

#### Return Type
`execute()` returns a `OperationResult<ReinviteHouseholdMemberData, ReinviteHouseholdMemberVariables>`
```dart
/// Result of an Operation Request (query/mutation).
class OperationResult<Data, Variables> {
  OperationResult(this.dataConnect, this.data, this.ref);
  Data data;
  OperationRef<Data, Variables> ref;
  FirebaseDataConnect dataConnect;
}

final result = await SahakaraConnector.instance.reinviteHouseholdMember(
  householdId: householdId,
  userId: userId,
  role: role,
  payType: payType,
  rate: rate,
);
ReinviteHouseholdMemberData data = result.data;
final ref = result.ref;
```

#### Getting the Ref
Each builder returns an `execute` function, which is a helper function that creates a `Ref` object, and executes the underlying operation.
An example of how to use the `Ref` object is shown below:
```dart
String householdId = ...;
String userId = ...;
MemberRole role = ...;
PayType payType = ...;
double rate = ...;

final ref = SahakaraConnector.instance.reinviteHouseholdMember(
  householdId: householdId,
  userId: userId,
  role: role,
  payType: payType,
  rate: rate,
).ref();
ref.execute();
```


### AcceptHouseholdInvite
#### Required Arguments
```dart
String id = ...;
SahakaraConnector.instance.acceptHouseholdInvite(
  id: id,
).execute();
```



#### Return Type
`execute()` returns a `OperationResult<AcceptHouseholdInviteData, AcceptHouseholdInviteVariables>`
```dart
/// Result of an Operation Request (query/mutation).
class OperationResult<Data, Variables> {
  OperationResult(this.dataConnect, this.data, this.ref);
  Data data;
  OperationRef<Data, Variables> ref;
  FirebaseDataConnect dataConnect;
}

final result = await SahakaraConnector.instance.acceptHouseholdInvite(
  id: id,
);
AcceptHouseholdInviteData data = result.data;
final ref = result.ref;
```

#### Getting the Ref
Each builder returns an `execute` function, which is a helper function that creates a `Ref` object, and executes the underlying operation.
An example of how to use the `Ref` object is shown below:
```dart
String id = ...;

final ref = SahakaraConnector.instance.acceptHouseholdInvite(
  id: id,
).ref();
ref.execute();
```


### DeclineHouseholdInvite
#### Required Arguments
```dart
String id = ...;
SahakaraConnector.instance.declineHouseholdInvite(
  id: id,
).execute();
```



#### Return Type
`execute()` returns a `OperationResult<DeclineHouseholdInviteData, DeclineHouseholdInviteVariables>`
```dart
/// Result of an Operation Request (query/mutation).
class OperationResult<Data, Variables> {
  OperationResult(this.dataConnect, this.data, this.ref);
  Data data;
  OperationRef<Data, Variables> ref;
  FirebaseDataConnect dataConnect;
}

final result = await SahakaraConnector.instance.declineHouseholdInvite(
  id: id,
);
DeclineHouseholdInviteData data = result.data;
final ref = result.ref;
```

#### Getting the Ref
Each builder returns an `execute` function, which is a helper function that creates a `Ref` object, and executes the underlying operation.
An example of how to use the `Ref` object is shown below:
```dart
String id = ...;

final ref = SahakaraConnector.instance.declineHouseholdInvite(
  id: id,
).ref();
ref.execute();
```


### CancelHouseholdInvite
#### Required Arguments
```dart
String id = ...;
SahakaraConnector.instance.cancelHouseholdInvite(
  id: id,
).execute();
```



#### Return Type
`execute()` returns a `OperationResult<CancelHouseholdInviteData, CancelHouseholdInviteVariables>`
```dart
/// Result of an Operation Request (query/mutation).
class OperationResult<Data, Variables> {
  OperationResult(this.dataConnect, this.data, this.ref);
  Data data;
  OperationRef<Data, Variables> ref;
  FirebaseDataConnect dataConnect;
}

final result = await SahakaraConnector.instance.cancelHouseholdInvite(
  id: id,
);
CancelHouseholdInviteData data = result.data;
final ref = result.ref;
```

#### Getting the Ref
Each builder returns an `execute` function, which is a helper function that creates a `Ref` object, and executes the underlying operation.
An example of how to use the `Ref` object is shown below:
```dart
String id = ...;

final ref = SahakaraConnector.instance.cancelHouseholdInvite(
  id: id,
).ref();
ref.execute();
```


### RemoveHouseholdMember
#### Required Arguments
```dart
String id = ...;
SahakaraConnector.instance.removeHouseholdMember(
  id: id,
).execute();
```



#### Return Type
`execute()` returns a `OperationResult<RemoveHouseholdMemberData, RemoveHouseholdMemberVariables>`
```dart
/// Result of an Operation Request (query/mutation).
class OperationResult<Data, Variables> {
  OperationResult(this.dataConnect, this.data, this.ref);
  Data data;
  OperationRef<Data, Variables> ref;
  FirebaseDataConnect dataConnect;
}

final result = await SahakaraConnector.instance.removeHouseholdMember(
  id: id,
);
RemoveHouseholdMemberData data = result.data;
final ref = result.ref;
```

#### Getting the Ref
Each builder returns an `execute` function, which is a helper function that creates a `Ref` object, and executes the underlying operation.
An example of how to use the `Ref` object is shown below:
```dart
String id = ...;

final ref = SahakaraConnector.instance.removeHouseholdMember(
  id: id,
).ref();
ref.execute();
```


### SaveContract
#### Required Arguments
```dart
String memberId = ...;
PayType payType = ...;
double rate = ...;
SahakaraConnector.instance.saveContract(
  memberId: memberId,
  payType: payType,
  rate: rate,
).execute();
```

#### Optional Arguments
We return a builder for each query. For SaveContract, we created `SaveContractBuilder`. For queries and mutations with optional parameters, we return a builder class.
The builder pattern allows Data Connect to distinguish between fields that haven't been set and fields that have been set to null. A field can be set by calling its respective setter method like below:
```dart
class SaveContractVariablesBuilder {
  ...
   SaveContractVariablesBuilder allowance(double? t) {
   _allowance.value = t;
   return this;
  }
  SaveContractVariablesBuilder durationMonths(int? t) {
   _durationMonths.value = t;
   return this;
  }
  SaveContractVariablesBuilder durationDays(int? t) {
   _durationDays.value = t;
   return this;
  }
  SaveContractVariablesBuilder offDays(String? t) {
   _offDays.value = t;
   return this;
  }
  SaveContractVariablesBuilder workingHours(String? t) {
   _workingHours.value = t;
   return this;
  }

  ...
}
SahakaraConnector.instance.saveContract(
  memberId: memberId,
  payType: payType,
  rate: rate,
)
.allowance(allowance)
.durationMonths(durationMonths)
.durationDays(durationDays)
.offDays(offDays)
.workingHours(workingHours)
.execute();
```

#### Return Type
`execute()` returns a `OperationResult<SaveContractData, SaveContractVariables>`
```dart
/// Result of an Operation Request (query/mutation).
class OperationResult<Data, Variables> {
  OperationResult(this.dataConnect, this.data, this.ref);
  Data data;
  OperationRef<Data, Variables> ref;
  FirebaseDataConnect dataConnect;
}

final result = await SahakaraConnector.instance.saveContract(
  memberId: memberId,
  payType: payType,
  rate: rate,
);
SaveContractData data = result.data;
final ref = result.ref;
```

#### Getting the Ref
Each builder returns an `execute` function, which is a helper function that creates a `Ref` object, and executes the underlying operation.
An example of how to use the `Ref` object is shown below:
```dart
String memberId = ...;
PayType payType = ...;
double rate = ...;

final ref = SahakaraConnector.instance.saveContract(
  memberId: memberId,
  payType: payType,
  rate: rate,
).ref();
ref.execute();
```


### AddDailyTask
#### Required Arguments
```dart
String householdId = ...;
DateTime dueDate = ...;
TaskPriority priority = ...;
SahakaraConnector.instance.addDailyTask(
  householdId: householdId,
  dueDate: dueDate,
  priority: priority,
).execute();
```

#### Optional Arguments
We return a builder for each query. For AddDailyTask, we created `AddDailyTaskBuilder`. For queries and mutations with optional parameters, we return a builder class.
The builder pattern allows Data Connect to distinguish between fields that haven't been set and fields that have been set to null. A field can be set by calling its respective setter method like below:
```dart
class AddDailyTaskVariablesBuilder {
  ...
   AddDailyTaskVariablesBuilder assignedToId(String? t) {
   _assignedToId.value = t;
   return this;
  }
  AddDailyTaskVariablesBuilder libraryId(String? t) {
   _libraryId.value = t;
   return this;
  }
  AddDailyTaskVariablesBuilder customTitle(String? t) {
   _customTitle.value = t;
   return this;
  }
  AddDailyTaskVariablesBuilder customTitleSi(String? t) {
   _customTitleSi.value = t;
   return this;
  }
  AddDailyTaskVariablesBuilder customTitleTa(String? t) {
   _customTitleTa.value = t;
   return this;
  }
  AddDailyTaskVariablesBuilder estMinutes(int? t) {
   _estMinutes.value = t;
   return this;
  }
  AddDailyTaskVariablesBuilder photoUrl(String? t) {
   _photoUrl.value = t;
   return this;
  }
  AddDailyTaskVariablesBuilder recurrence(RecurrenceType? t) {
   _recurrence.value = t;
   return this;
  }

  ...
}
SahakaraConnector.instance.addDailyTask(
  householdId: householdId,
  dueDate: dueDate,
  priority: priority,
)
.assignedToId(assignedToId)
.libraryId(libraryId)
.customTitle(customTitle)
.customTitleSi(customTitleSi)
.customTitleTa(customTitleTa)
.estMinutes(estMinutes)
.photoUrl(photoUrl)
.recurrence(recurrence)
.execute();
```

#### Return Type
`execute()` returns a `OperationResult<AddDailyTaskData, AddDailyTaskVariables>`
```dart
/// Result of an Operation Request (query/mutation).
class OperationResult<Data, Variables> {
  OperationResult(this.dataConnect, this.data, this.ref);
  Data data;
  OperationRef<Data, Variables> ref;
  FirebaseDataConnect dataConnect;
}

final result = await SahakaraConnector.instance.addDailyTask(
  householdId: householdId,
  dueDate: dueDate,
  priority: priority,
);
AddDailyTaskData data = result.data;
final ref = result.ref;
```

#### Getting the Ref
Each builder returns an `execute` function, which is a helper function that creates a `Ref` object, and executes the underlying operation.
An example of how to use the `Ref` object is shown below:
```dart
String householdId = ...;
DateTime dueDate = ...;
TaskPriority priority = ...;

final ref = SahakaraConnector.instance.addDailyTask(
  householdId: householdId,
  dueDate: dueDate,
  priority: priority,
).ref();
ref.execute();
```


### AssignDailyTask
#### Required Arguments
```dart
String id = ...;
String assignedToId = ...;
SahakaraConnector.instance.assignDailyTask(
  id: id,
  assignedToId: assignedToId,
).execute();
```



#### Return Type
`execute()` returns a `OperationResult<AssignDailyTaskData, AssignDailyTaskVariables>`
```dart
/// Result of an Operation Request (query/mutation).
class OperationResult<Data, Variables> {
  OperationResult(this.dataConnect, this.data, this.ref);
  Data data;
  OperationRef<Data, Variables> ref;
  FirebaseDataConnect dataConnect;
}

final result = await SahakaraConnector.instance.assignDailyTask(
  id: id,
  assignedToId: assignedToId,
);
AssignDailyTaskData data = result.data;
final ref = result.ref;
```

#### Getting the Ref
Each builder returns an `execute` function, which is a helper function that creates a `Ref` object, and executes the underlying operation.
An example of how to use the `Ref` object is shown below:
```dart
String id = ...;
String assignedToId = ...;

final ref = SahakaraConnector.instance.assignDailyTask(
  id: id,
  assignedToId: assignedToId,
).ref();
ref.execute();
```


### DeleteDailyTask
#### Required Arguments
```dart
String id = ...;
SahakaraConnector.instance.deleteDailyTask(
  id: id,
).execute();
```



#### Return Type
`execute()` returns a `OperationResult<DeleteDailyTaskData, DeleteDailyTaskVariables>`
```dart
/// Result of an Operation Request (query/mutation).
class OperationResult<Data, Variables> {
  OperationResult(this.dataConnect, this.data, this.ref);
  Data data;
  OperationRef<Data, Variables> ref;
  FirebaseDataConnect dataConnect;
}

final result = await SahakaraConnector.instance.deleteDailyTask(
  id: id,
);
DeleteDailyTaskData data = result.data;
final ref = result.ref;
```

#### Getting the Ref
Each builder returns an `execute` function, which is a helper function that creates a `Ref` object, and executes the underlying operation.
An example of how to use the `Ref` object is shown below:
```dart
String id = ...;

final ref = SahakaraConnector.instance.deleteDailyTask(
  id: id,
).ref();
ref.execute();
```


### UpdateMyTaskStatus
#### Required Arguments
```dart
String id = ...;
TaskStatus status = ...;
TaskLogAction action = ...;
SahakaraConnector.instance.updateMyTaskStatus(
  id: id,
  status: status,
  action: action,
).execute();
```

#### Optional Arguments
We return a builder for each query. For UpdateMyTaskStatus, we created `UpdateMyTaskStatusBuilder`. For queries and mutations with optional parameters, we return a builder class.
The builder pattern allows Data Connect to distinguish between fields that haven't been set and fields that have been set to null. A field can be set by calling its respective setter method like below:
```dart
class UpdateMyTaskStatusVariablesBuilder {
  ...
   UpdateMyTaskStatusVariablesBuilder cantDoReason(CantDoReason? t) {
   _cantDoReason.value = t;
   return this;
  }
  UpdateMyTaskStatusVariablesBuilder note(String? t) {
   _note.value = t;
   return this;
  }
  UpdateMyTaskStatusVariablesBuilder noteEn(String? t) {
   _noteEn.value = t;
   return this;
  }
  UpdateMyTaskStatusVariablesBuilder noteSi(String? t) {
   _noteSi.value = t;
   return this;
  }
  UpdateMyTaskStatusVariablesBuilder noteTa(String? t) {
   _noteTa.value = t;
   return this;
  }
  UpdateMyTaskStatusVariablesBuilder photoUrl(String? t) {
   _photoUrl.value = t;
   return this;
  }

  ...
}
SahakaraConnector.instance.updateMyTaskStatus(
  id: id,
  status: status,
  action: action,
)
.cantDoReason(cantDoReason)
.note(note)
.noteEn(noteEn)
.noteSi(noteSi)
.noteTa(noteTa)
.photoUrl(photoUrl)
.execute();
```

#### Return Type
`execute()` returns a `OperationResult<UpdateMyTaskStatusData, UpdateMyTaskStatusVariables>`
```dart
/// Result of an Operation Request (query/mutation).
class OperationResult<Data, Variables> {
  OperationResult(this.dataConnect, this.data, this.ref);
  Data data;
  OperationRef<Data, Variables> ref;
  FirebaseDataConnect dataConnect;
}

final result = await SahakaraConnector.instance.updateMyTaskStatus(
  id: id,
  status: status,
  action: action,
);
UpdateMyTaskStatusData data = result.data;
final ref = result.ref;
```

#### Getting the Ref
Each builder returns an `execute` function, which is a helper function that creates a `Ref` object, and executes the underlying operation.
An example of how to use the `Ref` object is shown below:
```dart
String id = ...;
TaskStatus status = ...;
TaskLogAction action = ...;

final ref = SahakaraConnector.instance.updateMyTaskStatus(
  id: id,
  status: status,
  action: action,
).ref();
ref.execute();
```


### AddLibraryTask
#### Required Arguments
```dart
TaskCategory category = ...;
String nameEn = ...;
SahakaraConnector.instance.addLibraryTask(
  category: category,
  nameEn: nameEn,
).execute();
```

#### Optional Arguments
We return a builder for each query. For AddLibraryTask, we created `AddLibraryTaskBuilder`. For queries and mutations with optional parameters, we return a builder class.
The builder pattern allows Data Connect to distinguish between fields that haven't been set and fields that have been set to null. A field can be set by calling its respective setter method like below:
```dart
class AddLibraryTaskVariablesBuilder {
  ...
   AddLibraryTaskVariablesBuilder nameSi(String? t) {
   _nameSi.value = t;
   return this;
  }
  AddLibraryTaskVariablesBuilder nameTa(String? t) {
   _nameTa.value = t;
   return this;
  }

  ...
}
SahakaraConnector.instance.addLibraryTask(
  category: category,
  nameEn: nameEn,
)
.nameSi(nameSi)
.nameTa(nameTa)
.execute();
```

#### Return Type
`execute()` returns a `OperationResult<AddLibraryTaskData, AddLibraryTaskVariables>`
```dart
/// Result of an Operation Request (query/mutation).
class OperationResult<Data, Variables> {
  OperationResult(this.dataConnect, this.data, this.ref);
  Data data;
  OperationRef<Data, Variables> ref;
  FirebaseDataConnect dataConnect;
}

final result = await SahakaraConnector.instance.addLibraryTask(
  category: category,
  nameEn: nameEn,
);
AddLibraryTaskData data = result.data;
final ref = result.ref;
```

#### Getting the Ref
Each builder returns an `execute` function, which is a helper function that creates a `Ref` object, and executes the underlying operation.
An example of how to use the `Ref` object is shown below:
```dart
TaskCategory category = ...;
String nameEn = ...;

final ref = SahakaraConnector.instance.addLibraryTask(
  category: category,
  nameEn: nameEn,
).ref();
ref.execute();
```


### DeleteLibraryTask
#### Required Arguments
```dart
String id = ...;
SahakaraConnector.instance.deleteLibraryTask(
  id: id,
).execute();
```



#### Return Type
`execute()` returns a `OperationResult<DeleteLibraryTaskData, DeleteLibraryTaskVariables>`
```dart
/// Result of an Operation Request (query/mutation).
class OperationResult<Data, Variables> {
  OperationResult(this.dataConnect, this.data, this.ref);
  Data data;
  OperationRef<Data, Variables> ref;
  FirebaseDataConnect dataConnect;
}

final result = await SahakaraConnector.instance.deleteLibraryTask(
  id: id,
);
DeleteLibraryTaskData data = result.data;
final ref = result.ref;
```

#### Getting the Ref
Each builder returns an `execute` function, which is a helper function that creates a `Ref` object, and executes the underlying operation.
An example of how to use the `Ref` object is shown below:
```dart
String id = ...;

final ref = SahakaraConnector.instance.deleteLibraryTask(
  id: id,
).ref();
ref.execute();
```


### AddHoliday
#### Required Arguments
```dart
DateTime date = ...;
HolidayType type = ...;
String nameEn = ...;
SahakaraConnector.instance.addHoliday(
  date: date,
  type: type,
  nameEn: nameEn,
).execute();
```

#### Optional Arguments
We return a builder for each query. For AddHoliday, we created `AddHolidayBuilder`. For queries and mutations with optional parameters, we return a builder class.
The builder pattern allows Data Connect to distinguish between fields that haven't been set and fields that have been set to null. A field can be set by calling its respective setter method like below:
```dart
class AddHolidayVariablesBuilder {
  ...
   AddHolidayVariablesBuilder nameSi(String? t) {
   _nameSi.value = t;
   return this;
  }
  AddHolidayVariablesBuilder nameTa(String? t) {
   _nameTa.value = t;
   return this;
  }

  ...
}
SahakaraConnector.instance.addHoliday(
  date: date,
  type: type,
  nameEn: nameEn,
)
.nameSi(nameSi)
.nameTa(nameTa)
.execute();
```

#### Return Type
`execute()` returns a `OperationResult<AddHolidayData, AddHolidayVariables>`
```dart
/// Result of an Operation Request (query/mutation).
class OperationResult<Data, Variables> {
  OperationResult(this.dataConnect, this.data, this.ref);
  Data data;
  OperationRef<Data, Variables> ref;
  FirebaseDataConnect dataConnect;
}

final result = await SahakaraConnector.instance.addHoliday(
  date: date,
  type: type,
  nameEn: nameEn,
);
AddHolidayData data = result.data;
final ref = result.ref;
```

#### Getting the Ref
Each builder returns an `execute` function, which is a helper function that creates a `Ref` object, and executes the underlying operation.
An example of how to use the `Ref` object is shown below:
```dart
DateTime date = ...;
HolidayType type = ...;
String nameEn = ...;

final ref = SahakaraConnector.instance.addHoliday(
  date: date,
  type: type,
  nameEn: nameEn,
).ref();
ref.execute();
```


### DeleteHoliday
#### Required Arguments
```dart
String id = ...;
SahakaraConnector.instance.deleteHoliday(
  id: id,
).execute();
```



#### Return Type
`execute()` returns a `OperationResult<DeleteHolidayData, DeleteHolidayVariables>`
```dart
/// Result of an Operation Request (query/mutation).
class OperationResult<Data, Variables> {
  OperationResult(this.dataConnect, this.data, this.ref);
  Data data;
  OperationRef<Data, Variables> ref;
  FirebaseDataConnect dataConnect;
}

final result = await SahakaraConnector.instance.deleteHoliday(
  id: id,
);
DeleteHolidayData data = result.data;
final ref = result.ref;
```

#### Getting the Ref
Each builder returns an `execute` function, which is a helper function that creates a `Ref` object, and executes the underlying operation.
An example of how to use the `Ref` object is shown below:
```dart
String id = ...;

final ref = SahakaraConnector.instance.deleteHoliday(
  id: id,
).ref();
ref.execute();
```


### AddPaymentPlan
#### Required Arguments
```dart
String name = ...;
double price = ...;
BillingPeriod billingPeriod = ...;
SahakaraConnector.instance.addPaymentPlan(
  name: name,
  price: price,
  billingPeriod: billingPeriod,
).execute();
```

#### Optional Arguments
We return a builder for each query. For AddPaymentPlan, we created `AddPaymentPlanBuilder`. For queries and mutations with optional parameters, we return a builder class.
The builder pattern allows Data Connect to distinguish between fields that haven't been set and fields that have been set to null. A field can be set by calling its respective setter method like below:
```dart
class AddPaymentPlanVariablesBuilder {
  ...
   AddPaymentPlanVariablesBuilder description(String? t) {
   _description.value = t;
   return this;
  }

  ...
}
SahakaraConnector.instance.addPaymentPlan(
  name: name,
  price: price,
  billingPeriod: billingPeriod,
)
.description(description)
.execute();
```

#### Return Type
`execute()` returns a `OperationResult<AddPaymentPlanData, AddPaymentPlanVariables>`
```dart
/// Result of an Operation Request (query/mutation).
class OperationResult<Data, Variables> {
  OperationResult(this.dataConnect, this.data, this.ref);
  Data data;
  OperationRef<Data, Variables> ref;
  FirebaseDataConnect dataConnect;
}

final result = await SahakaraConnector.instance.addPaymentPlan(
  name: name,
  price: price,
  billingPeriod: billingPeriod,
);
AddPaymentPlanData data = result.data;
final ref = result.ref;
```

#### Getting the Ref
Each builder returns an `execute` function, which is a helper function that creates a `Ref` object, and executes the underlying operation.
An example of how to use the `Ref` object is shown below:
```dart
String name = ...;
double price = ...;
BillingPeriod billingPeriod = ...;

final ref = SahakaraConnector.instance.addPaymentPlan(
  name: name,
  price: price,
  billingPeriod: billingPeriod,
).ref();
ref.execute();
```


### DeletePaymentPlan
#### Required Arguments
```dart
String id = ...;
SahakaraConnector.instance.deletePaymentPlan(
  id: id,
).execute();
```



#### Return Type
`execute()` returns a `OperationResult<DeletePaymentPlanData, DeletePaymentPlanVariables>`
```dart
/// Result of an Operation Request (query/mutation).
class OperationResult<Data, Variables> {
  OperationResult(this.dataConnect, this.data, this.ref);
  Data data;
  OperationRef<Data, Variables> ref;
  FirebaseDataConnect dataConnect;
}

final result = await SahakaraConnector.instance.deletePaymentPlan(
  id: id,
);
DeletePaymentPlanData data = result.data;
final ref = result.ref;
```

#### Getting the Ref
Each builder returns an `execute` function, which is a helper function that creates a `Ref` object, and executes the underlying operation.
An example of how to use the `Ref` object is shown below:
```dart
String id = ...;

final ref = SahakaraConnector.instance.deletePaymentPlan(
  id: id,
).ref();
ref.execute();
```


### SetHouseholdPlan
#### Required Arguments
```dart
String householdId = ...;
String planId = ...;
double price = ...;
SahakaraConnector.instance.setHouseholdPlan(
  householdId: householdId,
  planId: planId,
  price: price,
).execute();
```



#### Return Type
`execute()` returns a `OperationResult<SetHouseholdPlanData, SetHouseholdPlanVariables>`
```dart
/// Result of an Operation Request (query/mutation).
class OperationResult<Data, Variables> {
  OperationResult(this.dataConnect, this.data, this.ref);
  Data data;
  OperationRef<Data, Variables> ref;
  FirebaseDataConnect dataConnect;
}

final result = await SahakaraConnector.instance.setHouseholdPlan(
  householdId: householdId,
  planId: planId,
  price: price,
);
SetHouseholdPlanData data = result.data;
final ref = result.ref;
```

#### Getting the Ref
Each builder returns an `execute` function, which is a helper function that creates a `Ref` object, and executes the underlying operation.
An example of how to use the `Ref` object is shown below:
```dart
String householdId = ...;
String planId = ...;
double price = ...;

final ref = SahakaraConnector.instance.setHouseholdPlan(
  householdId: householdId,
  planId: planId,
  price: price,
).ref();
ref.execute();
```


### CheckIn
#### Required Arguments
```dart
String memberId = ...;
DateTime day = ...;
AttendanceDayType dayType = ...;
SahakaraConnector.instance.checkIn(
  memberId: memberId,
  day: day,
  dayType: dayType,
).execute();
```



#### Return Type
`execute()` returns a `OperationResult<CheckInData, CheckInVariables>`
```dart
/// Result of an Operation Request (query/mutation).
class OperationResult<Data, Variables> {
  OperationResult(this.dataConnect, this.data, this.ref);
  Data data;
  OperationRef<Data, Variables> ref;
  FirebaseDataConnect dataConnect;
}

final result = await SahakaraConnector.instance.checkIn(
  memberId: memberId,
  day: day,
  dayType: dayType,
);
CheckInData data = result.data;
final ref = result.ref;
```

#### Getting the Ref
Each builder returns an `execute` function, which is a helper function that creates a `Ref` object, and executes the underlying operation.
An example of how to use the `Ref` object is shown below:
```dart
String memberId = ...;
DateTime day = ...;
AttendanceDayType dayType = ...;

final ref = SahakaraConnector.instance.checkIn(
  memberId: memberId,
  day: day,
  dayType: dayType,
).ref();
ref.execute();
```


### CheckOut
#### Required Arguments
```dart
String memberId = ...;
DateTime day = ...;
double overtimeHours = ...;
SahakaraConnector.instance.checkOut(
  memberId: memberId,
  day: day,
  overtimeHours: overtimeHours,
).execute();
```



#### Return Type
`execute()` returns a `OperationResult<CheckOutData, CheckOutVariables>`
```dart
/// Result of an Operation Request (query/mutation).
class OperationResult<Data, Variables> {
  OperationResult(this.dataConnect, this.data, this.ref);
  Data data;
  OperationRef<Data, Variables> ref;
  FirebaseDataConnect dataConnect;
}

final result = await SahakaraConnector.instance.checkOut(
  memberId: memberId,
  day: day,
  overtimeHours: overtimeHours,
);
CheckOutData data = result.data;
final ref = result.ref;
```

#### Getting the Ref
Each builder returns an `execute` function, which is a helper function that creates a `Ref` object, and executes the underlying operation.
An example of how to use the `Ref` object is shown below:
```dart
String memberId = ...;
DateTime day = ...;
double overtimeHours = ...;

final ref = SahakaraConnector.instance.checkOut(
  memberId: memberId,
  day: day,
  overtimeHours: overtimeHours,
).ref();
ref.execute();
```


### AddAttendanceRecord
#### Required Arguments
```dart
String memberId = ...;
DateTime day = ...;
Timestamp checkIn = ...;
AttendanceDayType dayType = ...;
double overtimeHours = ...;
SahakaraConnector.instance.addAttendanceRecord(
  memberId: memberId,
  day: day,
  checkIn: checkIn,
  dayType: dayType,
  overtimeHours: overtimeHours,
).execute();
```

#### Optional Arguments
We return a builder for each query. For AddAttendanceRecord, we created `AddAttendanceRecordBuilder`. For queries and mutations with optional parameters, we return a builder class.
The builder pattern allows Data Connect to distinguish between fields that haven't been set and fields that have been set to null. A field can be set by calling its respective setter method like below:
```dart
class AddAttendanceRecordVariablesBuilder {
  ...
   AddAttendanceRecordVariablesBuilder checkOut(Timestamp? t) {
   _checkOut.value = t;
   return this;
  }
  AddAttendanceRecordVariablesBuilder note(String? t) {
   _note.value = t;
   return this;
  }

  ...
}
SahakaraConnector.instance.addAttendanceRecord(
  memberId: memberId,
  day: day,
  checkIn: checkIn,
  dayType: dayType,
  overtimeHours: overtimeHours,
)
.checkOut(checkOut)
.note(note)
.execute();
```

#### Return Type
`execute()` returns a `OperationResult<AddAttendanceRecordData, AddAttendanceRecordVariables>`
```dart
/// Result of an Operation Request (query/mutation).
class OperationResult<Data, Variables> {
  OperationResult(this.dataConnect, this.data, this.ref);
  Data data;
  OperationRef<Data, Variables> ref;
  FirebaseDataConnect dataConnect;
}

final result = await SahakaraConnector.instance.addAttendanceRecord(
  memberId: memberId,
  day: day,
  checkIn: checkIn,
  dayType: dayType,
  overtimeHours: overtimeHours,
);
AddAttendanceRecordData data = result.data;
final ref = result.ref;
```

#### Getting the Ref
Each builder returns an `execute` function, which is a helper function that creates a `Ref` object, and executes the underlying operation.
An example of how to use the `Ref` object is shown below:
```dart
String memberId = ...;
DateTime day = ...;
Timestamp checkIn = ...;
AttendanceDayType dayType = ...;
double overtimeHours = ...;

final ref = SahakaraConnector.instance.addAttendanceRecord(
  memberId: memberId,
  day: day,
  checkIn: checkIn,
  dayType: dayType,
  overtimeHours: overtimeHours,
).ref();
ref.execute();
```


### UpdateAttendanceRecord
#### Required Arguments
```dart
String id = ...;
Timestamp checkIn = ...;
AttendanceDayType dayType = ...;
double overtimeHours = ...;
SahakaraConnector.instance.updateAttendanceRecord(
  id: id,
  checkIn: checkIn,
  dayType: dayType,
  overtimeHours: overtimeHours,
).execute();
```

#### Optional Arguments
We return a builder for each query. For UpdateAttendanceRecord, we created `UpdateAttendanceRecordBuilder`. For queries and mutations with optional parameters, we return a builder class.
The builder pattern allows Data Connect to distinguish between fields that haven't been set and fields that have been set to null. A field can be set by calling its respective setter method like below:
```dart
class UpdateAttendanceRecordVariablesBuilder {
  ...
   UpdateAttendanceRecordVariablesBuilder checkOut(Timestamp? t) {
   _checkOut.value = t;
   return this;
  }
  UpdateAttendanceRecordVariablesBuilder note(String? t) {
   _note.value = t;
   return this;
  }

  ...
}
SahakaraConnector.instance.updateAttendanceRecord(
  id: id,
  checkIn: checkIn,
  dayType: dayType,
  overtimeHours: overtimeHours,
)
.checkOut(checkOut)
.note(note)
.execute();
```

#### Return Type
`execute()` returns a `OperationResult<UpdateAttendanceRecordData, UpdateAttendanceRecordVariables>`
```dart
/// Result of an Operation Request (query/mutation).
class OperationResult<Data, Variables> {
  OperationResult(this.dataConnect, this.data, this.ref);
  Data data;
  OperationRef<Data, Variables> ref;
  FirebaseDataConnect dataConnect;
}

final result = await SahakaraConnector.instance.updateAttendanceRecord(
  id: id,
  checkIn: checkIn,
  dayType: dayType,
  overtimeHours: overtimeHours,
);
UpdateAttendanceRecordData data = result.data;
final ref = result.ref;
```

#### Getting the Ref
Each builder returns an `execute` function, which is a helper function that creates a `Ref` object, and executes the underlying operation.
An example of how to use the `Ref` object is shown below:
```dart
String id = ...;
Timestamp checkIn = ...;
AttendanceDayType dayType = ...;
double overtimeHours = ...;

final ref = SahakaraConnector.instance.updateAttendanceRecord(
  id: id,
  checkIn: checkIn,
  dayType: dayType,
  overtimeHours: overtimeHours,
).ref();
ref.execute();
```


### DeleteAttendanceRecord
#### Required Arguments
```dart
String id = ...;
SahakaraConnector.instance.deleteAttendanceRecord(
  id: id,
).execute();
```



#### Return Type
`execute()` returns a `OperationResult<DeleteAttendanceRecordData, DeleteAttendanceRecordVariables>`
```dart
/// Result of an Operation Request (query/mutation).
class OperationResult<Data, Variables> {
  OperationResult(this.dataConnect, this.data, this.ref);
  Data data;
  OperationRef<Data, Variables> ref;
  FirebaseDataConnect dataConnect;
}

final result = await SahakaraConnector.instance.deleteAttendanceRecord(
  id: id,
);
DeleteAttendanceRecordData data = result.data;
final ref = result.ref;
```

#### Getting the Ref
Each builder returns an `execute` function, which is a helper function that creates a `Ref` object, and executes the underlying operation.
An example of how to use the `Ref` object is shown below:
```dart
String id = ...;

final ref = SahakaraConnector.instance.deleteAttendanceRecord(
  id: id,
).ref();
ref.execute();
```


### SubmitLeaveRequest
#### Required Arguments
```dart
String memberId = ...;
DateTime fromDate = ...;
DateTime toDate = ...;
LeaveType leaveType = ...;
bool isHalfDay = ...;
SahakaraConnector.instance.submitLeaveRequest(
  memberId: memberId,
  fromDate: fromDate,
  toDate: toDate,
  leaveType: leaveType,
  isHalfDay: isHalfDay,
).execute();
```

#### Optional Arguments
We return a builder for each query. For SubmitLeaveRequest, we created `SubmitLeaveRequestBuilder`. For queries and mutations with optional parameters, we return a builder class.
The builder pattern allows Data Connect to distinguish between fields that haven't been set and fields that have been set to null. A field can be set by calling its respective setter method like below:
```dart
class SubmitLeaveRequestVariablesBuilder {
  ...
   SubmitLeaveRequestVariablesBuilder reason(String? t) {
   _reason.value = t;
   return this;
  }

  ...
}
SahakaraConnector.instance.submitLeaveRequest(
  memberId: memberId,
  fromDate: fromDate,
  toDate: toDate,
  leaveType: leaveType,
  isHalfDay: isHalfDay,
)
.reason(reason)
.execute();
```

#### Return Type
`execute()` returns a `OperationResult<SubmitLeaveRequestData, SubmitLeaveRequestVariables>`
```dart
/// Result of an Operation Request (query/mutation).
class OperationResult<Data, Variables> {
  OperationResult(this.dataConnect, this.data, this.ref);
  Data data;
  OperationRef<Data, Variables> ref;
  FirebaseDataConnect dataConnect;
}

final result = await SahakaraConnector.instance.submitLeaveRequest(
  memberId: memberId,
  fromDate: fromDate,
  toDate: toDate,
  leaveType: leaveType,
  isHalfDay: isHalfDay,
);
SubmitLeaveRequestData data = result.data;
final ref = result.ref;
```

#### Getting the Ref
Each builder returns an `execute` function, which is a helper function that creates a `Ref` object, and executes the underlying operation.
An example of how to use the `Ref` object is shown below:
```dart
String memberId = ...;
DateTime fromDate = ...;
DateTime toDate = ...;
LeaveType leaveType = ...;
bool isHalfDay = ...;

final ref = SahakaraConnector.instance.submitLeaveRequest(
  memberId: memberId,
  fromDate: fromDate,
  toDate: toDate,
  leaveType: leaveType,
  isHalfDay: isHalfDay,
).ref();
ref.execute();
```


### ScheduleSalaryPayment
#### Required Arguments
```dart
String memberId = ...;
double amount = ...;
DateTime paymentDate = ...;
SahakaraConnector.instance.scheduleSalaryPayment(
  memberId: memberId,
  amount: amount,
  paymentDate: paymentDate,
).execute();
```

#### Optional Arguments
We return a builder for each query. For ScheduleSalaryPayment, we created `ScheduleSalaryPaymentBuilder`. For queries and mutations with optional parameters, we return a builder class.
The builder pattern allows Data Connect to distinguish between fields that haven't been set and fields that have been set to null. A field can be set by calling its respective setter method like below:
```dart
class ScheduleSalaryPaymentVariablesBuilder {
  ...
   ScheduleSalaryPaymentVariablesBuilder note(String? t) {
   _note.value = t;
   return this;
  }

  ...
}
SahakaraConnector.instance.scheduleSalaryPayment(
  memberId: memberId,
  amount: amount,
  paymentDate: paymentDate,
)
.note(note)
.execute();
```

#### Return Type
`execute()` returns a `OperationResult<ScheduleSalaryPaymentData, ScheduleSalaryPaymentVariables>`
```dart
/// Result of an Operation Request (query/mutation).
class OperationResult<Data, Variables> {
  OperationResult(this.dataConnect, this.data, this.ref);
  Data data;
  OperationRef<Data, Variables> ref;
  FirebaseDataConnect dataConnect;
}

final result = await SahakaraConnector.instance.scheduleSalaryPayment(
  memberId: memberId,
  amount: amount,
  paymentDate: paymentDate,
);
ScheduleSalaryPaymentData data = result.data;
final ref = result.ref;
```

#### Getting the Ref
Each builder returns an `execute` function, which is a helper function that creates a `Ref` object, and executes the underlying operation.
An example of how to use the `Ref` object is shown below:
```dart
String memberId = ...;
double amount = ...;
DateTime paymentDate = ...;

final ref = SahakaraConnector.instance.scheduleSalaryPayment(
  memberId: memberId,
  amount: amount,
  paymentDate: paymentDate,
).ref();
ref.execute();
```


### MarkSalaryPaymentPaid
#### Required Arguments
```dart
String id = ...;
String month = ...;
PaymentMethod method = ...;
SahakaraConnector.instance.markSalaryPaymentPaid(
  id: id,
  month: month,
  method: method,
).execute();
```



#### Return Type
`execute()` returns a `OperationResult<MarkSalaryPaymentPaidData, MarkSalaryPaymentPaidVariables>`
```dart
/// Result of an Operation Request (query/mutation).
class OperationResult<Data, Variables> {
  OperationResult(this.dataConnect, this.data, this.ref);
  Data data;
  OperationRef<Data, Variables> ref;
  FirebaseDataConnect dataConnect;
}

final result = await SahakaraConnector.instance.markSalaryPaymentPaid(
  id: id,
  month: month,
  method: method,
);
MarkSalaryPaymentPaidData data = result.data;
final ref = result.ref;
```

#### Getting the Ref
Each builder returns an `execute` function, which is a helper function that creates a `Ref` object, and executes the underlying operation.
An example of how to use the `Ref` object is shown below:
```dart
String id = ...;
String month = ...;
PaymentMethod method = ...;

final ref = SahakaraConnector.instance.markSalaryPaymentPaid(
  id: id,
  month: month,
  method: method,
).ref();
ref.execute();
```


### RequestAdvance
#### Required Arguments
```dart
String memberId = ...;
double amount = ...;
SahakaraConnector.instance.requestAdvance(
  memberId: memberId,
  amount: amount,
).execute();
```

#### Optional Arguments
We return a builder for each query. For RequestAdvance, we created `RequestAdvanceBuilder`. For queries and mutations with optional parameters, we return a builder class.
The builder pattern allows Data Connect to distinguish between fields that haven't been set and fields that have been set to null. A field can be set by calling its respective setter method like below:
```dart
class RequestAdvanceVariablesBuilder {
  ...
   RequestAdvanceVariablesBuilder reason(String? t) {
   _reason.value = t;
   return this;
  }

  ...
}
SahakaraConnector.instance.requestAdvance(
  memberId: memberId,
  amount: amount,
)
.reason(reason)
.execute();
```

#### Return Type
`execute()` returns a `OperationResult<RequestAdvanceData, RequestAdvanceVariables>`
```dart
/// Result of an Operation Request (query/mutation).
class OperationResult<Data, Variables> {
  OperationResult(this.dataConnect, this.data, this.ref);
  Data data;
  OperationRef<Data, Variables> ref;
  FirebaseDataConnect dataConnect;
}

final result = await SahakaraConnector.instance.requestAdvance(
  memberId: memberId,
  amount: amount,
);
RequestAdvanceData data = result.data;
final ref = result.ref;
```

#### Getting the Ref
Each builder returns an `execute` function, which is a helper function that creates a `Ref` object, and executes the underlying operation.
An example of how to use the `Ref` object is shown below:
```dart
String memberId = ...;
double amount = ...;

final ref = SahakaraConnector.instance.requestAdvance(
  memberId: memberId,
  amount: amount,
).ref();
ref.execute();
```


### ApproveAdvanceRequest
#### Required Arguments
```dart
String id = ...;
String month = ...;
SahakaraConnector.instance.approveAdvanceRequest(
  id: id,
  month: month,
).execute();
```



#### Return Type
`execute()` returns a `OperationResult<ApproveAdvanceRequestData, ApproveAdvanceRequestVariables>`
```dart
/// Result of an Operation Request (query/mutation).
class OperationResult<Data, Variables> {
  OperationResult(this.dataConnect, this.data, this.ref);
  Data data;
  OperationRef<Data, Variables> ref;
  FirebaseDataConnect dataConnect;
}

final result = await SahakaraConnector.instance.approveAdvanceRequest(
  id: id,
  month: month,
);
ApproveAdvanceRequestData data = result.data;
final ref = result.ref;
```

#### Getting the Ref
Each builder returns an `execute` function, which is a helper function that creates a `Ref` object, and executes the underlying operation.
An example of how to use the `Ref` object is shown below:
```dart
String id = ...;
String month = ...;

final ref = SahakaraConnector.instance.approveAdvanceRequest(
  id: id,
  month: month,
).ref();
ref.execute();
```


### RejectAdvanceRequest
#### Required Arguments
```dart
String id = ...;
SahakaraConnector.instance.rejectAdvanceRequest(
  id: id,
).execute();
```



#### Return Type
`execute()` returns a `OperationResult<RejectAdvanceRequestData, RejectAdvanceRequestVariables>`
```dart
/// Result of an Operation Request (query/mutation).
class OperationResult<Data, Variables> {
  OperationResult(this.dataConnect, this.data, this.ref);
  Data data;
  OperationRef<Data, Variables> ref;
  FirebaseDataConnect dataConnect;
}

final result = await SahakaraConnector.instance.rejectAdvanceRequest(
  id: id,
);
RejectAdvanceRequestData data = result.data;
final ref = result.ref;
```

#### Getting the Ref
Each builder returns an `execute` function, which is a helper function that creates a `Ref` object, and executes the underlying operation.
An example of how to use the `Ref` object is shown below:
```dart
String id = ...;

final ref = SahakaraConnector.instance.rejectAdvanceRequest(
  id: id,
).ref();
ref.execute();
```


### ReviewLeaveRequest
#### Required Arguments
```dart
String id = ...;
LeaveStatus status = ...;
SahakaraConnector.instance.reviewLeaveRequest(
  id: id,
  status: status,
).execute();
```



#### Return Type
`execute()` returns a `OperationResult<ReviewLeaveRequestData, ReviewLeaveRequestVariables>`
```dart
/// Result of an Operation Request (query/mutation).
class OperationResult<Data, Variables> {
  OperationResult(this.dataConnect, this.data, this.ref);
  Data data;
  OperationRef<Data, Variables> ref;
  FirebaseDataConnect dataConnect;
}

final result = await SahakaraConnector.instance.reviewLeaveRequest(
  id: id,
  status: status,
);
ReviewLeaveRequestData data = result.data;
final ref = result.ref;
```

#### Getting the Ref
Each builder returns an `execute` function, which is a helper function that creates a `Ref` object, and executes the underlying operation.
An example of how to use the `Ref` object is shown below:
```dart
String id = ...;
LeaveStatus status = ...;

final ref = SahakaraConnector.instance.reviewLeaveRequest(
  id: id,
  status: status,
).ref();
ref.execute();
```


### DeleteLeaveRequest
#### Required Arguments
```dart
String id = ...;
SahakaraConnector.instance.deleteLeaveRequest(
  id: id,
).execute();
```



#### Return Type
`execute()` returns a `OperationResult<DeleteLeaveRequestData, DeleteLeaveRequestVariables>`
```dart
/// Result of an Operation Request (query/mutation).
class OperationResult<Data, Variables> {
  OperationResult(this.dataConnect, this.data, this.ref);
  Data data;
  OperationRef<Data, Variables> ref;
  FirebaseDataConnect dataConnect;
}

final result = await SahakaraConnector.instance.deleteLeaveRequest(
  id: id,
);
DeleteLeaveRequestData data = result.data;
final ref = result.ref;
```

#### Getting the Ref
Each builder returns an `execute` function, which is a helper function that creates a `Ref` object, and executes the underlying operation.
An example of how to use the `Ref` object is shown below:
```dart
String id = ...;

final ref = SahakaraConnector.instance.deleteLeaveRequest(
  id: id,
).ref();
ref.execute();
```


### AddGroceryItem
#### Required Arguments
```dart
String householdId = ...;
String nameEn = ...;
SahakaraConnector.instance.addGroceryItem(
  householdId: householdId,
  nameEn: nameEn,
).execute();
```

#### Optional Arguments
We return a builder for each query. For AddGroceryItem, we created `AddGroceryItemBuilder`. For queries and mutations with optional parameters, we return a builder class.
The builder pattern allows Data Connect to distinguish between fields that haven't been set and fields that have been set to null. A field can be set by calling its respective setter method like below:
```dart
class AddGroceryItemVariablesBuilder {
  ...
   AddGroceryItemVariablesBuilder nameSi(String? t) {
   _nameSi.value = t;
   return this;
  }
  AddGroceryItemVariablesBuilder nameTa(String? t) {
   _nameTa.value = t;
   return this;
  }

  ...
}
SahakaraConnector.instance.addGroceryItem(
  householdId: householdId,
  nameEn: nameEn,
)
.nameSi(nameSi)
.nameTa(nameTa)
.execute();
```

#### Return Type
`execute()` returns a `OperationResult<AddGroceryItemData, AddGroceryItemVariables>`
```dart
/// Result of an Operation Request (query/mutation).
class OperationResult<Data, Variables> {
  OperationResult(this.dataConnect, this.data, this.ref);
  Data data;
  OperationRef<Data, Variables> ref;
  FirebaseDataConnect dataConnect;
}

final result = await SahakaraConnector.instance.addGroceryItem(
  householdId: householdId,
  nameEn: nameEn,
);
AddGroceryItemData data = result.data;
final ref = result.ref;
```

#### Getting the Ref
Each builder returns an `execute` function, which is a helper function that creates a `Ref` object, and executes the underlying operation.
An example of how to use the `Ref` object is shown below:
```dart
String householdId = ...;
String nameEn = ...;

final ref = SahakaraConnector.instance.addGroceryItem(
  householdId: householdId,
  nameEn: nameEn,
).ref();
ref.execute();
```


### UpdateGroceryItemStatus
#### Required Arguments
```dart
String id = ...;
String householdId = ...;
bool isBought = ...;
SahakaraConnector.instance.updateGroceryItemStatus(
  id: id,
  householdId: householdId,
  isBought: isBought,
).execute();
```



#### Return Type
`execute()` returns a `OperationResult<UpdateGroceryItemStatusData, UpdateGroceryItemStatusVariables>`
```dart
/// Result of an Operation Request (query/mutation).
class OperationResult<Data, Variables> {
  OperationResult(this.dataConnect, this.data, this.ref);
  Data data;
  OperationRef<Data, Variables> ref;
  FirebaseDataConnect dataConnect;
}

final result = await SahakaraConnector.instance.updateGroceryItemStatus(
  id: id,
  householdId: householdId,
  isBought: isBought,
);
UpdateGroceryItemStatusData data = result.data;
final ref = result.ref;
```

#### Getting the Ref
Each builder returns an `execute` function, which is a helper function that creates a `Ref` object, and executes the underlying operation.
An example of how to use the `Ref` object is shown below:
```dart
String id = ...;
String householdId = ...;
bool isBought = ...;

final ref = SahakaraConnector.instance.updateGroceryItemStatus(
  id: id,
  householdId: householdId,
  isBought: isBought,
).ref();
ref.execute();
```


### DeleteGroceryItem
#### Required Arguments
```dart
String id = ...;
String householdId = ...;
SahakaraConnector.instance.deleteGroceryItem(
  id: id,
  householdId: householdId,
).execute();
```



#### Return Type
`execute()` returns a `OperationResult<DeleteGroceryItemData, DeleteGroceryItemVariables>`
```dart
/// Result of an Operation Request (query/mutation).
class OperationResult<Data, Variables> {
  OperationResult(this.dataConnect, this.data, this.ref);
  Data data;
  OperationRef<Data, Variables> ref;
  FirebaseDataConnect dataConnect;
}

final result = await SahakaraConnector.instance.deleteGroceryItem(
  id: id,
  householdId: householdId,
);
DeleteGroceryItemData data = result.data;
final ref = result.ref;
```

#### Getting the Ref
Each builder returns an `execute` function, which is a helper function that creates a `Ref` object, and executes the underlying operation.
An example of how to use the `Ref` object is shown below:
```dart
String id = ...;
String householdId = ...;

final ref = SahakaraConnector.instance.deleteGroceryItem(
  id: id,
  householdId: householdId,
).ref();
ref.execute();
```


### CreateTaskFromTemplate
#### Required Arguments
```dart
String templateId = ...;
DateTime dueDate = ...;
SahakaraConnector.instance.createTaskFromTemplate(
  templateId: templateId,
  dueDate: dueDate,
).execute();
```



#### Return Type
`execute()` returns a `OperationResult<CreateTaskFromTemplateData, CreateTaskFromTemplateVariables>`
```dart
/// Result of an Operation Request (query/mutation).
class OperationResult<Data, Variables> {
  OperationResult(this.dataConnect, this.data, this.ref);
  Data data;
  OperationRef<Data, Variables> ref;
  FirebaseDataConnect dataConnect;
}

final result = await SahakaraConnector.instance.createTaskFromTemplate(
  templateId: templateId,
  dueDate: dueDate,
);
CreateTaskFromTemplateData data = result.data;
final ref = result.ref;
```

#### Getting the Ref
Each builder returns an `execute` function, which is a helper function that creates a `Ref` object, and executes the underlying operation.
An example of how to use the `Ref` object is shown below:
```dart
String templateId = ...;
DateTime dueDate = ...;

final ref = SahakaraConnector.instance.createTaskFromTemplate(
  templateId: templateId,
  dueDate: dueDate,
).ref();
ref.execute();
```

