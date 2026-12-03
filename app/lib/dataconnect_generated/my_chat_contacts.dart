part of 'sahakara.dart';

class MyChatContactsVariablesBuilder {
  
  final FirebaseDataConnect _dataConnect;
  MyChatContactsVariablesBuilder(this._dataConnect, );
  Deserializer<MyChatContactsData> dataDeserializer = (dynamic json)  => MyChatContactsData.fromJson(jsonDecode(json));
  
  Future<QueryResult<MyChatContactsData, void>> execute() {
    return ref().execute();
  }

  QueryRef<MyChatContactsData, void> ref() {
    
    return _dataConnect.query("MyChatContacts", dataDeserializer, emptySerializer, null);
  }
}

@immutable
class MyChatContactsUsers {
  final String id;
  final String name;
  MyChatContactsUsers.fromJson(dynamic json):
  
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

    final MyChatContactsUsers otherTyped = other as MyChatContactsUsers;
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

  MyChatContactsUsers({
    required this.id,
    required this.name,
  });
}

@immutable
class MyChatContactsData {
  final List<MyChatContactsUsers> users;
  MyChatContactsData.fromJson(dynamic json):
  
  users = (json['users'] as List<dynamic>)
        .map((e) => MyChatContactsUsers.fromJson(e))
        .toList();
  @override
  bool operator ==(Object other) {
    if(identical(this, other)) {
      return true;
    }
    if(other.runtimeType != runtimeType) {
      return false;
    }

    final MyChatContactsData otherTyped = other as MyChatContactsData;
    return users == otherTyped.users;
    
  }
  @override
  int get hashCode => users.hashCode;
  

  Map<String, dynamic> toJson() {
    Map<String, dynamic> json = {};
    json['users'] = users.map((e) => e.toJson()).toList();
    return json;
  }

  MyChatContactsData({
    required this.users,
  });
}

