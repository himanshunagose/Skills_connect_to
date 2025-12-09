// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'user_model.dart';

// **************************************************************************
// TypeAdapterGenerator
// **************************************************************************

class UserModelAdapter extends TypeAdapter<UserModel> {
  @override
  final int typeId = 0;

  @override
  UserModel read(BinaryReader reader) {
    final numOfFields = reader.readByte();
    final fields = <int, dynamic>{
      for (int i = 0; i < numOfFields; i++) reader.readByte(): reader.read(),
    };
    return UserModel(
      id: fields[0] as String,
      name: fields[1] as String,
      email: fields[2] as String,
      phoneNumber: fields[3] as String,
      profileImage: fields[4] as String,
      role: fields[5] as String,
      workerProfile: fields[6] as WorkerProfileModel?,
    );
  }

  @override
  void write(BinaryWriter writer, UserModel obj) {
    writer
      ..writeByte(7)
      ..writeByte(0)
      ..write(obj.id)
      ..writeByte(1)
      ..write(obj.name)
      ..writeByte(2)
      ..write(obj.email)
      ..writeByte(3)
      ..write(obj.phoneNumber)
      ..writeByte(4)
      ..write(obj.profileImage)
      ..writeByte(5)
      ..write(obj.role)
      ..writeByte(6)
      ..write(obj.workerProfile);
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is UserModelAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}

class WorkerProfileModelAdapter extends TypeAdapter<WorkerProfileModel> {
  @override
  final int typeId = 1;

  @override
  WorkerProfileModel read(BinaryReader reader) {
    final numOfFields = reader.readByte();
    final fields = <int, dynamic>{
      for (int i = 0; i < numOfFields; i++) reader.readByte(): reader.read(),
    };
    return WorkerProfileModel(
      category: fields[0] as String,
      skills: (fields[1] as List).cast<String>(),
      rating: fields[2] as double,
      reviewCount: fields[3] as int,
      hourlyRate: fields[4] as double,
      about: fields[5] as String,
      portfolioImages: (fields[6] as List).cast<String>(),
      completedJobs: fields[7] as int,
    );
  }

  @override
  void write(BinaryWriter writer, WorkerProfileModel obj) {
    writer
      ..writeByte(8)
      ..writeByte(0)
      ..write(obj.category)
      ..writeByte(1)
      ..write(obj.skills)
      ..writeByte(2)
      ..write(obj.rating)
      ..writeByte(3)
      ..write(obj.reviewCount)
      ..writeByte(4)
      ..write(obj.hourlyRate)
      ..writeByte(5)
      ..write(obj.about)
      ..writeByte(6)
      ..write(obj.portfolioImages)
      ..writeByte(7)
      ..write(obj.completedJobs);
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is WorkerProfileModelAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}
