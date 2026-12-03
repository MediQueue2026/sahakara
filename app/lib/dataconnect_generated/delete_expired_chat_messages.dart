part of 'sahakara.dart';

class DeleteExpiredChatMessagesVariablesBuilder {
  Timestamp expiredBefore;

  final FirebaseDataConnect _dataConnect;
  DeleteExpiredChatMessagesVariablesBuilder(this._dataConnect, {required  this.expiredBefore,});
  Deserializer<DeleteExpiredChatMessagesData> dataDeserializer = (dynamic json)  => DeleteExpiredChatMessagesData.fromJson(jsonDecode(json));
  Serializer<DeleteExpiredChatMessagesVariables> varsSerializer = (DeleteExpiredChatMessagesVariables vars) => jsonEncode(vars.toJson());
  Future<OperationResult<DeleteExpiredChatMessagesData, DeleteExpiredChatMessagesVariables>> execute() {
    return ref().execute();
  }

  MutationRef<DeleteExpiredChatMessagesData, DeleteExpiredChatMessagesVariables> ref() {
    DeleteExpiredChatMessagesVariables vars= DeleteExpiredChatMessagesVariables(expiredBefore: expiredBefore,);
    return _dataConnect.mutation("DeleteExpiredChatMessages", dataDeserializer, varsSerializer, vars);
  }
}

@immutable
class DeleteExpiredChatMessagesData {
  final int chatMessage_deleteMany;
  DeleteExpiredChatMessagesData.fromJson(dynamic json):
  
  chatMessage_deleteMany = nativeFromJson<int>(json['chatMessage_deleteMany']);
  @override
  bool operator ==(Object other) {
    if(identical(this, other)) {
      return true;
    }
    if(other.runtimeType != runtimeType) {
      return false;
    }

    final DeleteExpiredChatMessagesData otherTyped = other as DeleteExpiredChatMessagesData;
    return chatMessage_deleteMany == otherTyped.chatMessage_deleteMany;
    
  }
  @override
  int get hashCode => chatMessage_deleteMany.hashCode;
  

  Map<String, dynamic> toJson() {
    Map<String, dynamic> json = {};
    json['chatMessage_deleteMany'] = nativeToJson<int>(chatMessage_deleteMany);
    return json;
  }

  DeleteExpiredChatMessagesData({
    required this.chatMessage_deleteMany,
  });
}

@immutable
class DeleteExpiredChatMessagesVariables {
  final Timestamp expiredBefore;
  @Deprecated('fromJson is deprecated for Variable classes as they are no longer required for deserialization.')
  DeleteExpiredChatMessagesVariables.fromJson(Map<String, dynamic> json):
  
  expiredBefore = Timestamp.fromJson(json['expiredBefore']);
  @override
  bool operator ==(Object other) {
    if(identical(this, other)) {
      return true;
    }
    if(other.runtimeType != runtimeType) {
      return false;
    }

    final DeleteExpiredChatMessagesVariables otherTyped = other as DeleteExpiredChatMessagesVariables;
    return expiredBefore == otherTyped.expiredBefore;
    
  }
  @override
  int get hashCode => expiredBefore.hashCode;
  

  Map<String, dynamic> toJson() {
    Map<String, dynamic> json = {};
    json['expiredBefore'] = expiredBefore.toJson();
    return json;
  }

  DeleteExpiredChatMessagesVariables({
    required this.expiredBefore,
  });
}

