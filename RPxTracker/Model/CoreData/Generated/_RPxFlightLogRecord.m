// DO NOT EDIT. This file is machine-generated and constantly overwritten.
// Make changes to RPxFlightLogRecord.m instead.

#import "_RPxFlightLogRecord.h"

const struct RPxFlightLogRecordAttributes RPxFlightLogRecordAttributes = {
	.duration = @"duration",
	.startTime = @"startTime",
};

const struct RPxFlightLogRecordRelationships RPxFlightLogRecordRelationships = {
	.battery = @"battery",
	.model = @"model",
};

@implementation RPxFlightLogRecordID
@end

@implementation _RPxFlightLogRecord

+ (id)insertInManagedObjectContext:(NSManagedObjectContext*)moc_ {
	NSParameterAssert(moc_);
	return [NSEntityDescription insertNewObjectForEntityForName:@"FlightLogRecord" inManagedObjectContext:moc_];
}

+ (NSString*)entityName {
	return @"FlightLogRecord";
}

+ (NSEntityDescription*)entityInManagedObjectContext:(NSManagedObjectContext*)moc_ {
	NSParameterAssert(moc_);
	return [NSEntityDescription entityForName:@"FlightLogRecord" inManagedObjectContext:moc_];
}

- (RPxFlightLogRecordID*)objectID {
	return (RPxFlightLogRecordID*)[super objectID];
}

+ (NSSet*)keyPathsForValuesAffectingValueForKey:(NSString*)key {
	NSSet *keyPaths = [super keyPathsForValuesAffectingValueForKey:key];

	if ([key isEqualToString:@"durationValue"]) {
		NSSet *affectingKey = [NSSet setWithObject:@"duration"];
		keyPaths = [keyPaths setByAddingObjectsFromSet:affectingKey];
		return keyPaths;
	}

	return keyPaths;
}

@dynamic duration;

- (double)durationValue {
	NSNumber *result = [self duration];
	return [result doubleValue];
}

- (void)setDurationValue:(double)value_ {
	[self setDuration:@(value_)];
}

- (double)primitiveDurationValue {
	NSNumber *result = [self primitiveDuration];
	return [result doubleValue];
}

- (void)setPrimitiveDurationValue:(double)value_ {
	[self setPrimitiveDuration:@(value_)];
}

@dynamic startTime;

@dynamic battery;

@dynamic model;

@end

