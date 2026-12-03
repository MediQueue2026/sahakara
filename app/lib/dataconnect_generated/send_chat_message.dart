part of 'sahakara.dart';

class SendChatMessageVariablesBuilder {
  String threadId;
  String body;

  final FirebaseDataConnect _dataConnect;
  SendChatMessageVariablesBuilder(this._dataConnect, {required  this.threadId,required  this.body,});
  Deserializer<SendChatMessageData> dataDeserializer = (dynamic json)  => SendChatMessageData.fromJson(jsonDecode(json));
  Serializer<SendChatMessageVariables> varsSerializer = (SendChatMessageVariables vars) => jsonEncode(vars.toJson());
  Future<OperationResult<SendChatMessageData, SendChatMessageVariables>> execute() {
    return ref().execute();
  }

  MutationRef<SendChatMessageData, SendChatMessageVariables> ref() {
    SendChatMessageVariables vars= SendChatMessageVariables(threadId: threadId,body: body,);
    return _dataConnect.mutation("SendChatMessage", dataDeserializer, varsSerializer, vars);
  }
}

@immutable
class SendChatMessageChatMessageInsert {
  final String id;
  SendChatMessageChatMessageInsert.fromJson(dynamic json):
  
  id = nativeFromJson<String>(json['id']);
  @override
  bool operator ==(Object other) {
    if(identical(this, other)) {
      return true;
    }
    if(other.runtimeType != runtimeType) {
      return false;
    }

    final SendChatMessageChatMessageInsert otherTyped = other as SendChatMessageChatMessageInsert;
    return id == otherTyped.id;
    
  }
  @override
  int get hashCode => id.hashCode;
  

  Map<String, dynamic> toJson() {
    Map<String, dynamic> json = {};
    json['id'] = nativeToJson<String>(id);
    return json;
  }

  SendChatMessageChatMessageInsert({
    required this.id,
  });
}

@immutable
class SendChatMessageChatThreadUpdate {
  final String id;
  SendChatMessageChatThreadUpdate.fromJson(dynamic json):
  
  id = nativeFromJson<String>(json['id']);
  @override
  bool operator ==(Object other) {
    if(identical(this, other)) {
      return true;
    }
    if(other.runtimeType != runtimeType) {
      return false;
    }

    final SendChatMessageChatThreadUpdate otherTyped = other as SendChatMessageChatThreadUpdate;
    return id == otherTyped.id;
    
  }
  @override
  int get hashCode => id.hashCode;
  

  Map<String, dynamic> toJson() {
    Map<String, dynamic> json = {};
    json['id'] = nativeToJson<String>(id);
    return json;
  }

  SendChatMessageChatThreadUpdate({
    required this.id,
  });
}

@immutable
class SendChatMessageData {
  final SendChatMessageChatMessageInsert chatMessage_insert;
  final SendChatMessageChatThreadUpdate? chatThread_update;
  SendChatMessageData.fromJson(dynamic json):
  
  chatMessage_insert = SendChatMessageChatMessageInsert.fromJson(json['chatMessage_insert']),
  chatThread_update = json['chatThread_update'] == null ? null : SendChatMessageChatThreadUpdate.fromJson(json['chatThread_update']);
  @override
  bool operator ==(Object other) {
    if(identical(this, other)) {
      return true;
    }
    if(other.runtimeType != runtimeType) {
      return false;
    }

    final SendChatMessageData otherTyped = other as SendChatMessageData;
    return chatMessage_insert == otherTyped.chatMessage_insert && 
    chatThread_update == otherTyped.chatThread_update;
    
  }
  @override
  int get hashCode => Object.hashAll([chatMessage_insert.hashCode, chatThread_update.hashCode]);
  

  Map<String, dynamic> toJson() {
    Map<String, dynamic> json = {};
    json['chatMessage_insert'] = chatMessage_insert.toJson();
    if (chatThread_update != null) {
      json['chatThread_update'] = chatThread_update!.toJson();
    }
    return json;
  }

  SendChatMessageData({
    required this.chatMessage_insert,
    this.chatThread_update,
  });
}

@immutable
class SendChatMessageVariables {
  final String threadId;
  final String body;
  @Deprecated('fromJson is deprecated for Variable classes as they are no longer required for deserialization.')
  SendChatMessageVariables.fromJson(Map<String, dynamic> json):
  
  threadId = nativeFromJson<String>(json['threadId']),
  body = nativeFromJson<String>(json['body']);
  @override
  bool operator ==(Object other) {
    if(identical(this, other)) {
      return true;
    }
    if(other.runtimeType != runtimeType) {
      return false;
    }

    final SendChatMessageVariables otherTyped = other as SendChatMessageVariables;
    return threadId == otherTyped.threadId && 
    body == otherTyped.body;
    
  }
  @override
  int get hashCode => Object.hashAll([threadId.hashCode, body.hashCode]);
  

  Map<String, dynamic> toJson() {
    Map<String, dynamic> json = {};
    json['threadId'] = nativeToJson<String>(threadId);
    json['body'] = nativeToJson<String>(body);
    return json;
  }

  SendChatMessageVariables({
    required this.threadId,
    required this.body,
  });
}

