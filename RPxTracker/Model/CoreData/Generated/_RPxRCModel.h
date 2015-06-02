// DO NOT EDIT. This file is machine-generated and constantly overwritten.
// Make changes to RPxRCModel.h instead.

@import CoreData;

extern const struct RPxRCModelAttributes {
	__unsafe_unretained NSString *imageData;
	__unsafe_unretained NSString *name;
	__unsafe_unretained NSString *purchaseDate;
} RPxRCModelAttributes;

extern const struct RPxRCModelRelationships {
	__unsafe_unretained NSString *batteries;
	__unsafe_unretained NSString *logRecords;
} RPxRCModelRelationships;

@class RPxBattery;
@class RPxFlightLogRecord;

@interface RPxRCModelID : NSManagedObjectID {}
@end

@interface _RPxRCModel : NSManagedObject {}
+ (id)insertInManagedObjectContext:(NSManagedObjectContext*)moc_;
+ (NSString*)entityName;
+ (NSEntityDescription*)entityInManagedObjectContext:(NSManagedObjectContext*)moc_;
@property (nonatomic, readonly, strong) RPxRCModelID* objectID;

@property (nonatomic, strong) NSData* imageData;

//- (BOOL)validateImageData:(id*)value_ error:(NSError**)error_;

@property (nonatomic, strong) NSString* name;

//- (BOOL)validateName:(id*)value_ error:(NSError**)error_;

@property (nonatomic, strong) NSDate* purchaseDate;

//- (BOOL)validatePurchaseDate:(id*)value_ error:(NSError**)error_;

@property (nonatomic, strong) NSSet *batteries;

- (NSMutableSet*)batteriesSet;

@property (nonatomic, strong) NSSet *logRecords;

- (NSMutableSet*)logRecordsSet;

@end

@interface _RPxRCModel (BatteriesCoreDataGeneratedAccessors)
- (void)addBatteries:(NSSet*)value_;
- (void)removeBatteries:(NSSet*)value_;
- (void)addBatteriesObject:(RPxBattery*)value_;
- (void)removeBatteriesObject:(RPxBattery*)value_;

@end

@interface _RPxRCModel (LogRecordsCoreDataGeneratedAccessors)
- (void)addLogRecords:(NSSet*)value_;
- (void)removeLogRecords:(NSSet*)value_;
- (void)addLogRecordsObject:(RPxFlightLogRecord*)value_;
- (void)removeLogRecordsObject:(RPxFlightLogRecord*)value_;

@end

@interface _RPxRCModel (CoreDataGeneratedPrimitiveAccessors)

- (NSData*)primitiveImageData;
- (void)setPrimitiveImageData:(NSData*)value;

- (NSString*)primitiveName;
- (void)setPrimitiveName:(NSString*)value;

- (NSDate*)primitivePurchaseDate;
- (void)setPrimitivePurchaseDate:(NSDate*)value;

- (NSMutableSet*)primitiveBatteries;
- (void)setPrimitiveBatteries:(NSMutableSet*)value;

- (NSMutableSet*)primitiveLogRecords;
- (void)setPrimitiveLogRecords:(NSMutableSet*)value;

@end
