// DO NOT EDIT. This file is machine-generated and constantly overwritten.
// Make changes to RPxFlightLogRecord.h instead.

@import CoreData;

extern const struct RPxFlightLogRecordAttributes {
	__unsafe_unretained NSString *duration;
	__unsafe_unretained NSString *startTime;
} RPxFlightLogRecordAttributes;

extern const struct RPxFlightLogRecordRelationships {
	__unsafe_unretained NSString *battery;
	__unsafe_unretained NSString *model;
} RPxFlightLogRecordRelationships;

@class RPxBattery;
@class RPxRCModel;

@interface RPxFlightLogRecordID : NSManagedObjectID {}
@end

@interface _RPxFlightLogRecord : NSManagedObject {}
+ (id)insertInManagedObjectContext:(NSManagedObjectContext*)moc_;
+ (NSString*)entityName;
+ (NSEntityDescription*)entityInManagedObjectContext:(NSManagedObjectContext*)moc_;
@property (nonatomic, readonly, strong) RPxFlightLogRecordID* objectID;

@property (nonatomic, strong) NSNumber* duration;

@property (atomic) double durationValue;
- (double)durationValue;
- (void)setDurationValue:(double)value_;

//- (BOOL)validateDuration:(id*)value_ error:(NSError**)error_;

@property (nonatomic, strong) NSDate* startTime;

//- (BOOL)validateStartTime:(id*)value_ error:(NSError**)error_;

@property (nonatomic, strong) RPxBattery *battery;

//- (BOOL)validateBattery:(id*)value_ error:(NSError**)error_;

@property (nonatomic, strong) RPxRCModel *model;

//- (BOOL)validateModel:(id*)value_ error:(NSError**)error_;

@end

@interface _RPxFlightLogRecord (CoreDataGeneratedPrimitiveAccessors)

- (NSNumber*)primitiveDuration;
- (void)setPrimitiveDuration:(NSNumber*)value;

- (double)primitiveDurationValue;
- (void)setPrimitiveDurationValue:(double)value_;

- (NSDate*)primitiveStartTime;
- (void)setPrimitiveStartTime:(NSDate*)value;

- (RPxBattery*)primitiveBattery;
- (void)setPrimitiveBattery:(RPxBattery*)value;

- (RPxRCModel*)primitiveModel;
- (void)setPrimitiveModel:(RPxRCModel*)value;

@end
