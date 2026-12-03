part of 'sahakara.dart';

class CreateChatThreadVariablesBuilder {
  String ownerId;
  String maidId;

  final FirebaseDataConnect _dataConnect;
  CreateChatThreadVariablesBuilder(this._dataConnect, {required  this.ownerId,required  this.maidId,});
  Deserializer<CreateChatThreadData> dataDeserializer = (dynamic json)  => CreateChatThreadData.fromJson(jsonDecode(json));
  Serializer<CreateChatThreadVariables> varsSerializer = (CreateChatThreadVariables vars) => jsonEncode(vars.toJson());
  Future<OperationResult<CreateChatThreadData, CreateChatThreadVariables>> execute() {
    return ref().execute();
  }

  MutationRef<CreateChatThreadData, CreateChatThreadVariables> ref() {
    CreateChatThreadVariables vars= CreateChatThreadVariables(ownerId: ownerId,maidId: maidId,);
    return _dataConnect.mutation("CreateChatThread", dataDeserializer, varsSerializer, vars);
  }
}

@immutable
class CreateChatThreadChatThreadInsert {
  final String id;
  CreateChatThreadChatThreadInsert.fromJson(dynamic json):
  
  id = nativeFromJson<String>(json['id']);
  @override
  bool operator ==(Object other) {
    if(identical(this, other)) {
      return true;
    }
    if(other.runtimeType != runtimeType) {
      return false;
    }

    final CreateChatThreadChatThreadInsert otherTyped = other as CreateChatThreadChatThreadInsert;
    return id == otherTyped.id;
    
  }
  @override
  int get hashCode => id.hashCode;
  

  Map<String, dynamic> toJson() {
    Map<String, dynamic> json = {};
    json['id'] = nativeToJson<String>(id);
    return json;
  }

  CreateChatThreadChatThreadInsert({
    required this.id,
  });
}

@immutable
class CreateChatThreadData {
  final CreateChatThreadChatThreadInsert chatThread_insert;
  CreateChatThreadData.fromJson(dynamic json):
  
  chatThread_insert = CreateChatThreadChatThreadInsert.fromJson(json['chatThread_insert']);
  @override
  bool operator ==(Object other) {
    if(identical(this, other)) {
      return true;
    }
    if(other.runtimeType != runtimeType) {
      return false;
    }

    final CreateChatThreadData otherTyped = other as CreateChatThreadData;
    return chatThread_insert == otherTyped.chatThread_insert;
    
  }
  @override
  int get hashCode => chatThread_insert.hashCode;
  

  Map<String, dynamic> toJson() {
    Map<String, dynamic> json = {};
    json['chatThread_insert'] = chatThread_insert.toJson();
    return json;
  }

  CreateChatThreadData({
    required this.chatThread_insert,
  });
}

@immutable
class CreateChatThreadVariables {
  final String ownerId;
  final String maidId;
  @Deprecated('fromJson is deprecated for Variable classes as they are no longer required for deserialization.')
  CreateChatThreadVariables.fromJson(Map<String, dynamic> json):
  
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

    final CreateChatThreadVariables otherTyped = other as CreateChatThreadVariables;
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

  CreateChatThreadVariables({
    required this.ownerId,
    required this.maidId,
  });
}

