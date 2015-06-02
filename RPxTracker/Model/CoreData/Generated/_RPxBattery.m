// DO NOT EDIT. This file is machine-generated and constantly overwritten.
// Make changes to RPxBattery.m instead.

#import "_RPxBattery.h"

const struct RPxBatteryAttributes RPxBatteryAttributes = {
	.capacity = @"capacity",
	.imageData = @"imageData",
	.name = @"name",
	.purchaseDate = @"purchaseDate",
};

const struct RPxBatteryRelationships RPxBatteryRelationships = {
	.logRecords = @"logRecords",
	.models = @"models",
};

@implementation RPxBatteryID
@end

@implementation _RPxBattery

+ (id)insertInManagedObjectContext:(NSManagedObjectContext*)moc_ {
	NSParameterAssert(moc_);
	return [NSEntityDescription insertNewObjectForEntityForName:@"Battery" inManagedObjectContext:moc_];
}

+ (NSString*)entityName {
	return @"Battery";
}

+ (NSEntityDescription*)entityInManagedObjectContext:(NSManagedObjectContext*)moc_ {
	NSParameterAssert(moc_);
	return [NSEntityDescription entityForName:@"Battery" inManagedObjectContext:moc_];
}

- (RPxBatteryID*)objectID {
	return (RPxBatteryID*)[super objectID];
}

+ (NSSet*)keyPathsForValuesAffectingValueForKey:(NSString*)key {
	NSSet *keyPaths = [super keyPathsForValuesAffectingValueForKey:key];

	if ([key isEqualToString:@"capacityValue"]) {
		NSSet *affectingKey = [NSSet setWithObject:@"capacity"];
		keyPaths = [keyPaths setByAddingObjectsFromSet:affectingKey];
		return keyPaths;
	}

	return keyPaths;
}

@dynamic capacity;

- (int16_t)capacityValue {
	NSNumber *result = [self capacity];
	return [result shortValue];
}

- (void)setCapacityValue:(int16_t)value_ {
	[self setCapacity:@(value_)];
}

- (int16_t)primitiveCapacityValue {
	NSNumber *result = [self primitiveCapacity];
	return [result shortValue];
}

- (void)setPrimitiveCapacityValue:(int16_t)value_ {
	[self setPrimitiveCapacity:@(value_)];
}

@dynamic imageData;

@dynamic name;

@dynamic purchaseDate;

@dynamic logRecords;

- (NSMutableSet*)logRecordsSet {
	[self willAccessValueForKey:@"logRecords"];

	NSMutableSet *result = (NSMutableSet*)[self mutableSetValueForKey:@"logRecords"];

	[self didAccessValueForKey:@"logRecords"];
	return result;
}

@dynamic models;

- (NSMutableSet*)modelsSet {
	[self willAccessValueForKey:@"models"];

	NSMutableSet *result = (NSMutableSet*)[self mutableSetValueForKey:@"models"];

	[self didAccessValueForKey:@"models"];
	return result;
}

@end

