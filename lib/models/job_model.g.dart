// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'job_model.dart';

// **************************************************************************
// TypeAdapterGenerator
// **************************************************************************

class JobPostModelAdapter extends TypeAdapter<JobPostModel> {
  @override
  final int typeId = 2;

  @override
  JobPostModel read(BinaryReader reader) {
    final numOfFields = reader.readByte();
    final fields = <int, dynamic>{
      for (int i = 0; i < numOfFields; i++) reader.readByte(): reader.read(),
    };
    return JobPostModel(
      id: fields[0] as String,
      title: fields[1] as String,
      description: fields[2] as String,
      budget: fields[3] as double,
      category: fields[4] as String,
      location: fields[5] as String,
      userId: fields[6] as String,
      postedAt: fields[7] as DateTime,
      status: fields[8] as String,
      images: (fields[9] as List).cast<String>(),
      bids: (fields[10] as List).cast<BidModel>(),
      comments: (fields[11] as List).cast<CommentModel>(),
      isUrgent: fields[12] as bool,
    );
  }

  @override
  void write(BinaryWriter writer, JobPostModel obj) {
    writer
      ..writeByte(13)
      ..writeByte(0)
      ..write(obj.id)
      ..writeByte(1)
      ..write(obj.title)
      ..writeByte(2)
      ..write(obj.description)
      ..writeByte(3)
      ..write(obj.budget)
      ..writeByte(4)
      ..write(obj.category)
      ..writeByte(5)
      ..write(obj.location)
      ..writeByte(6)
      ..write(obj.userId)
      ..writeByte(7)
      ..write(obj.postedAt)
      ..writeByte(8)
      ..write(obj.status)
      ..writeByte(9)
      ..write(obj.images)
      ..writeByte(10)
      ..write(obj.bids)
      ..writeByte(11)
      ..write(obj.comments)
      ..writeByte(12)
      ..write(obj.isUrgent);
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is JobPostModelAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}

class BidModelAdapter extends TypeAdapter<BidModel> {
  @override
  final int typeId = 3;

  @override
  BidModel read(BinaryReader reader) {
    final numOfFields = reader.readByte();
    final fields = <int, dynamic>{
      for (int i = 0; i < numOfFields; i++) reader.readByte(): reader.read(),
    };
    return BidModel(
      id: fields[0] as String,
      workerId: fields[1] as String,
      workerName: fields[2] as String,
      workerImage: fields[3] as String,
      amount: fields[4] as double,
      proposal: fields[5] as String,
      timestamp: fields[6] as DateTime,
      status: fields[7] as String,
    );
  }

  @override
  void write(BinaryWriter writer, BidModel obj) {
    writer
      ..writeByte(8)
      ..writeByte(0)
      ..write(obj.id)
      ..writeByte(1)
      ..write(obj.workerId)
      ..writeByte(2)
      ..write(obj.workerName)
      ..writeByte(3)
      ..write(obj.workerImage)
      ..writeByte(4)
      ..write(obj.amount)
      ..writeByte(5)
      ..write(obj.proposal)
      ..writeByte(6)
      ..write(obj.timestamp)
      ..writeByte(7)
      ..write(obj.status);
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is BidModelAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}

class CommentModelAdapter extends TypeAdapter<CommentModel> {
  @override
  final int typeId = 4;

  @override
  CommentModel read(BinaryReader reader) {
    final numOfFields = reader.readByte();
    final fields = <int, dynamic>{
      for (int i = 0; i < numOfFields; i++) reader.readByte(): reader.read(),
    };
    return CommentModel(
      id: fields[0] as String,
      userId: fields[1] as String,
      userName: fields[2] as String,
      userImage: fields[3] as String,
      text: fields[4] as String,
      timestamp: fields[5] as DateTime,
      replies: (fields[6] as List).cast<CommentModel>(),
    );
  }

  @override
  void write(BinaryWriter writer, CommentModel obj) {
    writer
      ..writeByte(7)
      ..writeByte(0)
      ..write(obj.id)
      ..writeByte(1)
      ..write(obj.userId)
      ..writeByte(2)
      ..write(obj.userName)
      ..writeByte(3)
      ..write(obj.userImage)
      ..writeByte(4)
      ..write(obj.text)
      ..writeByte(5)
      ..write(obj.timestamp)
      ..writeByte(6)
      ..write(obj.replies);
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is CommentModelAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}
