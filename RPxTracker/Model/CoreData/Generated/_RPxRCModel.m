// DO NOT EDIT. This file is machine-generated and constantly overwritten.
// Make changes to RPxRCModel.m instead.

#import "_RPxRCModel.h"

const struct RPxRCModelAttributes RPxRCModelAttributes = {
	.imageData = @"imageData",
	.name = @"name",
	.purchaseDate = @"purchaseDate",
};

const struct RPxRCModelRelationships RPxRCModelRelationships = {
	.batteries = @"batteries",
	.logRecords = @"logRecords",
};

@implementation RPxRCModelID
@end

@implementation _RPxRCModel

+ (id)insertInManagedObjectContext:(NSManagedObjectContext*)moc_ {
	NSParameterAssert(moc_);
	return [NSEntityDescription insertNewObjectForEntityForName:@"RCModel" inManagedObjectContext:moc_];
}

+ (NSString*)entityName {
	return @"RCModel";
}

+ (NSEntityDescription*)entityInManagedObjectContext:(NSManagedObjectContext*)moc_ {
	NSParameterAssert(moc_);
	return [NSEntityDescription entityForName:@"RCModel" inManagedObjectContext:moc_];
}

- (RPxRCModelID*)objectID {
	return (RPxRCModelID*)[super objectID];
}

+ (NSSet*)keyPathsForValuesAffectingValueForKey:(NSString*)key {
	NSSet *keyPaths = [super keyPathsForValuesAffectingValueForKey:key];

	return keyPaths;
}

@dynamic imageData;

@dynamic name;

@dynamic purchaseDate;

@dynamic batteries;

- (NSMutableSet*)batteriesSet {
	[self willAccessValueForKey:@"batteries"];

	NSMutableSet *result = (NSMutableSet*)[self mutableSetValueForKey:@"batteries"];

	[self didAccessValueForKey:@"batteries"];
	return result;
}

@dynamic logRecords;

- (NSMutableSet*)logRecordsSet {
	[self willAccessValueForKey:@"logRecords"];

	NSMutableSet *result = (NSMutableSet*)[self mutableSetValueForKey:@"logRecords"];

	[self didAccessValueForKey:@"logRecords"];
	return result;
}

@end

