part of 'sahakara.dart';

class MyChatThreadsVariablesBuilder {
  
  final FirebaseDataConnect _dataConnect;
  MyChatThreadsVariablesBuilder(this._dataConnect, );
  Deserializer<MyChatThreadsData> dataDeserializer = (dynamic json)  => MyChatThreadsData.fromJson(jsonDecode(json));
  
  Future<QueryResult<MyChatThreadsData, void>> execute() {
    return ref().execute();
  }

  QueryRef<MyChatThreadsData, void> ref() {
    
    return _dataConnect.query("MyChatThreads", dataDeserializer, emptySerializer, null);
  }
}

@immutable
class MyChatThreadsChatThreads {
  final String id;
  final Timestamp updatedAt;
  final MyChatThreadsChatThreadsOwner owner;
  final MyChatThreadsChatThreadsMaid maid;
  final List<MyChatThreadsChatThreadsChatMessagesOnThread> chatMessages_on_thread;
  MyChatThreadsChatThreads.fromJson(dynamic json):
  
  id = nativeFromJson<String>(json['id']),
  updatedAt = Timestamp.fromJson(json['updatedAt']),
  owner = MyChatThreadsChatThreadsOwner.fromJson(json['owner']),
  maid = MyChatThreadsChatThreadsMaid.fromJson(json['maid']),
  chatMessages_on_thread = (json['chatMessages_on_thread'] as List<dynamic>)
        .map((e) => MyChatThreadsChatThreadsChatMessagesOnThread.fromJson(e))
        .toList();
  @override
  bool operator ==(Object other) {
    if(identical(this, other)) {
      return true;
    }
    if(other.runtimeType != runtimeType) {
      return false;
    }

    final MyChatThreadsChatThreads otherTyped = other as MyChatThreadsChatThreads;
    return id == otherTyped.id && 
    updatedAt == otherTyped.updatedAt && 
    owner == otherTyped.owner && 
    maid == otherTyped.maid && 
    chatMessages_on_thread == otherTyped.chatMessages_on_thread;
    
  }
  @override
  int get hashCode => Object.hashAll([id.hashCode, updatedAt.hashCode, owner.hashCode, maid.hashCode, chatMessages_on_thread.hashCode]);
  

  Map<String, dynamic> toJson() {
    Map<String, dynamic> json = {};
    json['id'] = nativeToJson<String>(id);
    json['updatedAt'] = updatedAt.toJson();
    json['owner'] = owner.toJson();
    json['maid'] = maid.toJson();
    json['chatMessages_on_thread'] = chatMessages_on_thread.map((e) => e.toJson()).toList();
    return json;
  }

  MyChatThreadsChatThreads({
    required this.id,
    required this.updatedAt,
    required this.owner,
    required this.maid,
    required this.chatMessages_on_thread,
  });
}

@immutable
class MyChatThreadsChatThreadsOwner {
  final String id;
  final String name;
  MyChatThreadsChatThreadsOwner.fromJson(dynamic json):
  
  id = nativeFromJson<String>(json['id']),
  name = nativeFromJson<String>(json['name']);
  @override
  bool operator ==(Object other) {
    if(identical(this, other)) {
      return true;
    }
    if(other.runtimeType != runtimeType) {
      return false;
    }

    final MyChatThreadsChatThreadsOwner otherTyped = other as MyChatThreadsChatThreadsOwner;
    return id == otherTyped.id && 
    name == otherTyped.name;
    
  }
  @override
  int get hashCode => Object.hashAll([id.hashCode, name.hashCode]);
  

  Map<String, dynamic> toJson() {
    Map<String, dynamic> json = {};
    json['id'] = nativeToJson<String>(id);
    json['name'] = nativeToJson<String>(name);
    return json;
  }

  MyChatThreadsChatThreadsOwner({
    required this.id,
    required this.name,
  });
}

@immutable
class MyChatThreadsChatThreadsMaid {
  final String id;
  final String name;
  MyChatThreadsChatThreadsMaid.fromJson(dynamic json):
  
  id = nativeFromJson<String>(json['id']),
  name = nativeFromJson<String>(json['name']);
  @override
  bool operator ==(Object other) {
    if(identical(this, other)) {
      return true;
    }
    if(other.runtimeType != runtimeType) {
      return false;
    }

    final MyChatThreadsChatThreadsMaid otherTyped = other as MyChatThreadsChatThreadsMaid;
    return id == otherTyped.id && 
    name == otherTyped.name;
    
  }
  @override
  int get hashCode => Object.hashAll([id.hashCode, name.hashCode]);
  

  Map<String, dynamic> toJson() {
    Map<String, dynamic> json = {};
    json['id'] = nativeToJson<String>(id);
    json['name'] = nativeToJson<String>(name);
    return json;
  }

  MyChatThreadsChatThreadsMaid({
    required this.id,
    required this.name,
  });
}

@immutable
class MyChatThreadsChatThreadsChatMessagesOnThread {
  final String id;
  final String body;
  final Timestamp createdAt;
  final MyChatThreadsChatThreadsChatMessagesOnThreadSender sender;
  MyChatThreadsChatThreadsChatMessagesOnThread.fromJson(dynamic json):
  
  id = nativeFromJson<String>(json['id']),
  body = nativeFromJson<String>(json['body']),
  createdAt = Timestamp.fromJson(json['createdAt']),
  sender = MyChatThreadsChatThreadsChatMessagesOnThreadSender.fromJson(json['sender']);
  @override
  bool operator ==(Object other) {
    if(identical(this, other)) {
      return true;
    }
    if(other.runtimeType != runtimeType) {
      return false;
    }

    final MyChatThreadsChatThreadsChatMessagesOnThread otherTyped = other as MyChatThreadsChatThreadsChatMessagesOnThread;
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

  MyChatThreadsChatThreadsChatMessagesOnThread({
    required this.id,
    required this.body,
    required this.createdAt,
    required this.sender,
  });
}

@immutable
class MyChatThreadsChatThreadsChatMessagesOnThreadSender {
  final String id;
  MyChatThreadsChatThreadsChatMessagesOnThreadSender.fromJson(dynamic json):
  
  id = nativeFromJson<String>(json['id']);
  @override
  bool operator ==(Object other) {
    if(identical(this, other)) {
      return true;
    }
    if(other.runtimeType != runtimeType) {
      return false;
    }

    final MyChatThreadsChatThreadsChatMessagesOnThreadSender otherTyped = other as MyChatThreadsChatThreadsChatMessagesOnThreadSender;
    return id == otherTyped.id;
    
  }
  @override
  int get hashCode => id.hashCode;
  

  Map<String, dynamic> toJson() {
    Map<String, dynamic> json = {};
    json['id'] = nativeToJson<String>(id);
    return json;
  }

  MyChatThreadsChatThreadsChatMessagesOnThreadSender({
    required this.id,
  });
}

@immutable
class MyChatThreadsData {
  final List<MyChatThreadsChatThreads> chatThreads;
  MyChatThreadsData.fromJson(dynamic json):
  
  chatThreads = (json['chatThreads'] as List<dynamic>)
        .map((e) => MyChatThreadsChatThreads.fromJson(e))
        .toList();
  @override
  bool operator ==(Object other) {
    if(identical(this, other)) {
      return true;
    }
    if(other.runtimeType != runtimeType) {
      return false;
    }

    final MyChatThreadsData otherTyped = other as MyChatThreadsData;
    return chatThreads == otherTyped.chatThreads;
    
  }
  @override
  int get hashCode => chatThreads.hashCode;
  

  Map<String, dynamic> toJson() {
    Map<String, dynamic> json = {};
    json['chatThreads'] = chatThreads.map((e) => e.toJson()).toList();
    return json;
  }

  MyChatThreadsData({
    required this.chatThreads,
  });
}

