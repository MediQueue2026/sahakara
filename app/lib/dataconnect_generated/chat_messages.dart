part of 'sahakara.dart';

class ChatMessagesVariablesBuilder {
  String threadId;
  Timestamp since;

  final FirebaseDataConnect _dataConnect;
  ChatMessagesVariablesBuilder(this._dataConnect, {required  this.threadId,required  this.since,});
  Deserializer<ChatMessagesData> dataDeserializer = (dynamic json)  => ChatMessagesData.fromJson(jsonDecode(json));
  Serializer<ChatMessagesVariables> varsSerializer = (ChatMessagesVariables vars) => jsonEncode(vars.toJson());
  Future<QueryResult<ChatMessagesData, ChatMessagesVariables>> execute() {
    return ref().execute();
  }

  QueryRef<ChatMessagesData, ChatMessagesVariables> ref() {
    ChatMessagesVariables vars= ChatMessagesVariables(threadId: threadId,since: since,);
    return _dataConnect.query("ChatMessages", dataDeserializer, varsSerializer, vars);
  }
}

@immutable
class ChatMessagesChatMessages {
  final String id;
  final String body;
  final Timestamp createdAt;
  final ChatMessagesChatMessagesSender sender;
  ChatMessagesChatMessages.fromJson(dynamic json):
  
  id = nativeFromJson<String>(json['id']),
  body = nativeFromJson<String>(json['body']),
  createdAt = Timestamp.fromJson(json['createdAt']),
  sender = ChatMessagesChatMessagesSender.fromJson(json['sender']);
  @override
  bool operator ==(Object other) {
    if(identical(this, other)) {
      return true;
    }
    if(other.runtimeType != runtimeType) {
      return false;
    }

    final ChatMessagesChatMessages otherTyped = other as ChatMessagesChatMessages;
    return id == otherTyped.id && 
    body == otherTyped.body && 
    createdAt == otherTyped.createdAt && 
    sender == otherTyped.sender;
    
  }
  @override
  int get hashCode => Object.hashAll([id.hashCode, body.hashCode, createdAt.hashCode, sender.hashCode]);
  

  Map<String, dynamic> toJson() {
    Map<String, dynamic> json = {};
    json['id'] = nativeToJson<String>(id);
    json['body'] = nativeToJson<String>(body);
    json['createdAt'] = createdAt.toJson();
    json['sender'] = sender.toJson();
    return json;
  }

  ChatMessagesChatMessages({
    required this.id,
    required this.body,
    required this.createdAt,
    required this.sender,
  });
}

@immutable
class ChatMessagesChatMessagesSender {
  final String id;
  ChatMessagesChatMessagesSender.fromJson(dynamic json):
  
  id = nativeFromJson<String>(json['id']);
  @override
  bool operator ==(Object other) {
    if(identical(this, other)) {
      return true;
    }
    if(other.runtimeType != runtimeType) {
      return false;
    }

    final ChatMessagesChatMessagesSender otherTyped = other as ChatMessagesChatMessagesSender;
    return id == otherTyped.id;
    
  }
  @override
  int get hashCode => id.hashCode;
  

  Map<String, dynamic> toJson() {
    Map<String, dynamic> json = {};
    json['id'] = nativeToJson<String>(id);
    return json;
  }

  ChatMessagesChatMessagesSender({
    required this.id,
  });
}

@immutable
class ChatMessagesData {
  final List<ChatMessagesChatMessages> chatMessages;
  ChatMessagesData.fromJson(dynamic json):
  
  chatMessages = (json['chatMessages'] as List<dynamic>)
        .map((e) => ChatMessagesChatMessages.fromJson(e))
        .toList();
  @override
  bool operator ==(Object other) {
    if(identical(this, other)) {
      return true;
    }
    if(other.runtimeType != runtimeType) {
      return false;
    }

    final ChatMessagesData otherTyped = other as ChatMessagesData;
    return chatMessages == otherTyped.chatMessages;
    
  }
  @override
  int get hashCode => chatMessages.hashCode;
  

  Map<String, dynamic> toJson() {
    Map<String, dynamic> json = {};
    json['chatMessages'] = chatMessages.map((e) => e.toJson()).toList();
    return json;
  }

  ChatMessagesData({
    required this.chatMessages,
  });
}

@immutable
class ChatMessagesVariables {
  final String threadId;
  final Timestamp since;
  @Deprecated('fromJson is deprecated for Variable classes as they are no longer required for deserialization.')
  ChatMessagesVariables.fromJson(Map<String, dynamic> json):
  
  threadId = nativeFromJson<String>(json['threadId']),
  since = Timestamp.fromJson(json['since']);
  @override
  bool operator ==(Object other) {
    if(identical(this, other)) {
      return true;
    }
    if(other.runtimeType != runtimeType) {
      return false;
    }

    final ChatMessagesVariables otherTyped = other as ChatMessagesVariables;
    return threadId == otherTyped.threadId && 
    since == otherTyped.since;
    
  }
  @override
  int get hashCode => Object.hashAll([threadId.hashCode, since.hashCode]);
  

  Map<String, dynamic> toJson() {
    Map<String, dynamic> json = {};
    json['threadId'] = nativeToJson<String>(threadId);
    json['since'] = since.toJson();
    return json;
  }

  ChatMessagesVariables({
    required this.threadId,
    required this.since,
  });
}

