// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'setting_item.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

SettingItemModel _$SettingItemModelFromJson(Map<String, dynamic> json) =>
    SettingItemModel(
      image: json['image'] as String,
      title: json['title'] as String,
      color: const ColorConverter().fromJson(json['color'] as String),
    );

Map<String, dynamic> _$SettingItemModelToJson(SettingItemModel instance) =>
    <String, dynamic>{
      'image': instance.image,
      'title': instance.title,
      'color': const ColorConverter().toJson(instance.color),
    };
