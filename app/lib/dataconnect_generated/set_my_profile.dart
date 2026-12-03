part of 'sahakara.dart';

class SetMyProfileVariablesBuilder {
  String name;
  List<String> preferredAreas;
  List<AppLanguage> spokenLanguages;
  Optional<List<TaskCategory>> _workCategories = Optional.optional(listDeserializer((data) => TaskCategory.values.byName(data)), listSerializer(enumSerializer));
  Optional<List<MaidWorkArrangement>> _workArrangements = Optional.optional(listDeserializer((data) => MaidWorkArrangement.values.byName(data)), listSerializer(enumSerializer));

  final FirebaseDataConnect _dataConnect;  SetMyProfileVariablesBuilder workCategories(List<TaskCategory>? t) {
   _workCategories.value = t;
   return this;
  }
  SetMyProfileVariablesBuilder workArrangements(List<MaidWorkArrangement>? t) {
   _workArrangements.value = t;
   return this;
  }

  SetMyProfileVariablesBuilder(this._dataConnect, {required  this.name,required  this.preferredAreas,required  this.spokenLanguages,});
  Deserializer<SetMyProfileData> dataDeserializer = (dynamic json)  => SetMyProfileData.fromJson(jsonDecode(json));
  Serializer<SetMyProfileVariables> varsSerializer = (SetMyProfileVariables vars) => jsonEncode(vars.toJson());
  Future<OperationResult<SetMyProfileData, SetMyProfileVariables>> execute() {
    return ref().execute();
  }

  MutationRef<SetMyProfileData, SetMyProfileVariables> ref() {
    SetMyProfileVariables vars= SetMyProfileVariables(name: name,preferredAreas: preferredAreas,spokenLanguages: spokenLanguages,workCategories: _workCategories,workArrangements: _workArrangements,);
    return _dataConnect.mutation("SetMyProfile", dataDeserializer, varsSerializer, vars);
  }
}

@immutable
class SetMyProfileData {
  final int user_updateMany;
  SetMyProfileData.fromJson(dynamic json):
  
  user_updateMany = nativeFromJson<int>(json['user_updateMany']);
  @override
  bool operator ==(Object other) {
    if(identical(this, other)) {
      return true;
    }
    if(other.runtimeType != runtimeType) {
      return false;
    }

    final SetMyProfileData otherTyped = other as SetMyProfileData;
    return user_updateMany == otherTyped.user_updateMany;
    
  }
  @override
  int get hashCode => user_updateMany.hashCode;
  

  Map<String, dynamic> toJson() {
    Map<String, dynamic> json = {};
    json['user_updateMany'] = nativeToJson<int>(user_updateMany);
    return json;
  }

  SetMyProfileData({
    required this.user_updateMany,
  });
}

@immutable
class SetMyProfileVariables {
  final String name;
  final List<String> preferredAreas;
  final List<AppLanguage> spokenLanguages;
  late final Optional<List<TaskCategory>>workCategories;
  late final Optional<List<MaidWorkArrangement>>workArrangements;
  @Deprecated('fromJson is deprecated for Variable classes as they are no longer required for deserialization.')
  SetMyProfileVariables.fromJson(Map<String, dynamic> json):
  
  name = nativeFromJson<String>(json['name']),
  preferredAreas = (json['preferredAreas'] as List<dynamic>)
        .map((e) => nativeFromJson<String>(e))
        .toList(),
  spokenLanguages = (json['spokenLanguages'] as List<dynamic>)
        .map((e) => AppLanguage.values.byName(e))
        .toList() {
  
  
  
  
  
    workCategories = Optional.optional(listDeserializer((data) => TaskCategory.values.byName(data)), listSerializer(enumSerializer));
    workCategories.value = json['workCategories'] == null ? null : (json['workCategories'] as List<dynamic>)
        .map((e) => TaskCategory.values.byName(e))
        .toList();
  
  
    workArrangements = Optional.optional(listDeserializer((data) => MaidWorkArrangement.values.byName(data)), listSerializer(enumSerializer));
    workArrangements.value = json['workArrangements'] == null ? null : (json['workArrangements'] as List<dynamic>)
        .map((e) => MaidWorkArrangement.values.byName(e))
        .toList();
  
  }
  @override
  bool operator ==(Object other) {
    if(identical(this, other)) {
      return true;
    }
    if(other.runtimeType != runtimeType) {
      return false;
    }

    final SetMyProfileVariables otherTyped = other as SetMyProfileVariables;
    return name == otherTyped.name && 
    preferredAreas == otherTyped.preferredAreas && 
    spokenLanguages == otherTyped.spokenLanguages && 
    workCategories == otherTyped.workCategories && 
    workArrangements == otherTyped.workArrangements;
    
  }
  @override
  int get hashCode => Object.hashAll([name.hashCode, preferredAreas.hashCode, spokenLanguages.hashCode, workCategories.hashCode, workArrangements.hashCode]);
  

  Map<String, dynamic> toJson() {
    Map<String, dynamic> json = {};
    json['name'] = nativeToJson<String>(name);
    json['preferredAreas'] = preferredAreas.map((e) => nativeToJson<String>(e)).toList();
    json['spokenLanguages'] = spokenLanguages.map((e) => e.name).toList();
    if(workCategories.state == OptionalState.set) {
      json['workCategories'] = workCategories.toJson();
    }
    if(workArrangements.state == OptionalState.set) {
      json['workArrangements'] = workArrangements.toJson();
    }
    return json;
  }

  SetMyProfileVariables({
    required this.name,
    required this.preferredAreas,
    required this.spokenLanguages,
    required this.workCategories,
    required this.workArrangements,
  });
}

