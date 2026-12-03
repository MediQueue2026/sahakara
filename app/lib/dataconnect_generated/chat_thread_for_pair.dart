part of 'sahakara.dart';

class ChatThreadForPairVariablesBuilder {
  String ownerId;
  String maidId;

  final FirebaseDataConnect _dataConnect;
  ChatThreadForPairVariablesBuilder(this._dataConnect, {required  this.ownerId,required  this.maidId,});
  Deserializer<ChatThreadForPairData> dataDeserializer = (dynamic json)  => ChatThreadForPairData.fromJson(jsonDecode(json));
  Serializer<ChatThreadForPairVariables> varsSerializer = (ChatThreadForPairVariables vars) => jsonEncode(vars.toJson());
  Future<QueryResult<ChatThreadForPairData, ChatThreadForPairVariables>> execute() {
    return ref().execute();
  }

  QueryRef<ChatThreadForPairData, ChatThreadForPairVariables> ref() {
    ChatThreadForPairVariables vars= ChatThreadForPairVariables(ownerId: ownerId,maidId: maidId,);
    return _dataConnect.query("ChatThreadForPair", dataDeserializer, varsSerializer, vars);
  }
}

@immutable
class ChatThreadForPairChatThreads {
  final String id;
  ChatThreadForPairChatThreads.fromJson(dynamic json):
  
  id = nativeFromJson<String>(json['id']);
  @override
  bool operator ==(Object other) {
    if(identical(this, other)) {
      return true;
    }
    if(other.runtimeType != runtimeType) {
      return false;
    }

    final ChatThreadForPairChatThreads otherTyped = other as ChatThreadForPairChatThreads;
    return id == otherTyped.id;
    
  }
  @override
  int get hashCode => id.hashCode;
  

  Map<String, dynamic> toJson() {
    Map<String, dynamic> json = {};
    json['id'] = nativeToJson<String>(id);
    return json;
  }

  ChatThreadForPairChatThreads({
    required this.id,
  });
}

@immutable
class ChatThreadForPairData {
  final List<ChatThreadForPairChatThreads> chatThreads;
  ChatThreadForPairData.fromJson(dynamic json):
  
  chatThreads = (json['chatThreads'] as List<dynamic>)
        .map((e) => ChatThreadForPairChatThreads.fromJson(e))
        .toList();
  @override
  bool operator ==(Object other) {
    if(identical(this, other)) {
      return true;
    }
    if(other.runtimeType != runtimeType) {
      return false;
    }

    final ChatThreadForPairData otherTyped = other as ChatThreadForPairData;
    return chatThreads == otherTyped.chatThreads;
    
  }
  @override
  int get hashCode => chatThreads.hashCode;
  

  Map<String, dynamic> toJson() {
    Map<String, dynamic> json = {};
    json['chatThreads'] = chatThreads.map((e) => e.toJson()).toList();
    return json;
  }

  ChatThreadForPairData({
    required this.chatThreads,
  });
}

@immutable
class ChatThreadForPairVariables {
  final String ownerId;
  final String maidId;
  @Deprecated('fromJson is deprecated for Variable classes as they are no longer required for deserialization.')
  ChatThreadForPairVariables.fromJson(Map<String, dynamic> json):
  
  ownerId = nativeFromJson<String>(json['ownerId']),
  maidId = nativeFromJson<String>(json['maidId']);
  @override
  bool operator ==(Object other) {
    if(identical(this, other)) {
      return true;
    }
    if(other.runtimeType != runtimeType) {
      return false;
    }

    final ChatThreadForPairVariables otherTyped = other as ChatThreadForPairVariables;
    return ownerId == otherTyped.ownerId && 
    maidId == otherTyped.maidId;
    
  }
  @override
  int get hashCode => Object.hashAll([ownerId.hashCode, maidId.hashCode]);
  

  Map<String, dynamic> toJson() {
    Map<String, dynamic> json = {};
    json['ownerId'] = nativeToJson<String>(ownerId);
    json['maidId'] = nativeToJson<String>(maidId);
    return json;
  }

  ChatThreadForPairVariables({
    required this.ownerId,
    required this.maidId,
  });
}

