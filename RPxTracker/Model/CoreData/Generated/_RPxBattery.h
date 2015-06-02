// DO NOT EDIT. This file is machine-generated and constantly overwritten.
// Make changes to RPxBattery.h instead.

@import CoreData;

extern const struct RPxBatteryAttributes {
	__unsafe_unretained NSString *capacity;
	__unsafe_unretained NSString *imageData;
	__unsafe_unretained NSString *name;
	__unsafe_unretained NSString *purchaseDate;
} RPxBatteryAttributes;

extern const struct RPxBatteryRelationships {
	__unsafe_unretained NSString *logRecords;
	__unsafe_unretained NSString *models;
} RPxBatteryRelationships;

@class RPxFlightLogRecord;
@class RPxRCModel;

@interface RPxBatteryID : NSManagedObjectID {}
@end

@interface _RPxBattery : NSManagedObject {}
+ (id)insertInManagedObjectContext:(NSManagedObjectContext*)moc_;
+ (NSString*)entityName;
+ (NSEntityDescription*)entityInManagedObjectContext:(NSManagedObjectContext*)moc_;
@property (nonatomic, readonly, strong) RPxBatteryID* objectID;

@property (nonatomic, strong) NSNumber* capacity;

@property (atomic) int16_t capacityValue;
- (int16_t)capacityValue;
- (void)setCapacityValue:(int16_t)value_;

//- (BOOL)validateCapacity:(id*)value_ error:(NSError**)error_;

@property (nonatomic, strong) NSData* imageData;

//- (BOOL)validateImageData:(id*)value_ error:(NSError**)error_;

@property (nonatomic, strong) NSString* name;

//- (BOOL)validateName:(id*)value_ error:(NSError**)error_;

@property (nonatomic, strong) NSDate* purchaseDate;

//- (BOOL)validatePurchaseDate:(id*)value_ error:(NSError**)error_;

@property (nonatomic, strong) NSSet *logRecords;

- (NSMutableSet*)logRecordsSet;

@property (nonatomic, strong) NSSet *models;

- (NSMutableSet*)modelsSet;

@end

@interface _RPxBattery (LogRecordsCoreDataGeneratedAccessors)
- (void)addLogRecords:(NSSet*)value_;
- (void)removeLogRecords:(NSSet*)value_;
- (void)addLogRecordsObject:(RPxFlightLogRecord*)value_;
- (void)removeLogRecordsObject:(RPxFlightLogRecord*)value_;

@end

@interface _RPxBattery (ModelsCoreDataGeneratedAccessors)
- (void)addModels:(NSSet*)value_;
- (void)removeModels:(NSSet*)value_;
- (void)addModelsObject:(RPxRCModel*)value_;
- (void)removeModelsObject:(RPxRCModel*)value_;

@end

@interface _RPxBattery (CoreDataGeneratedPrimitiveAccessors)

- (NSNumber*)primitiveCapacity;
- (void)setPrimitiveCapacity:(NSNumber*)value;

- (int16_t)primitiveCapacityValue;
- (void)setPrimitiveCapacityValue:(int16_t)value_;

- (NSData*)primitiveImageData;
- (void)setPrimitiveImageData:(NSData*)value;

- (NSString*)primitiveName;
- (void)setPrimitiveName:(NSString*)value;

- (NSDate*)primitivePurchaseDate;
- (void)setPrimitivePurchaseDate:(NSDate*)value;

- (NSMutableSet*)primitiveLogRecords;
- (void)setPrimitiveLogRecords:(NSMutableSet*)value;

- (NSMutableSet*)primitiveModels;
- (void)setPrimitiveModels:(NSMutableSet*)value;

@end
