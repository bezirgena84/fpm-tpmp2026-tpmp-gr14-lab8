//
//  Record+CoreDataProperties.m
//  example5
//
//  Created by Shvarsman on 16.05.25.
//
//

#import "Record+CoreDataProperties.h"

@implementation Record (CoreDataProperties)

+ (NSFetchRequest<Record *> *)fetchRequest {
	return [NSFetchRequest fetchRequestWithEntityName:@"Record"];
}

@dynamic aviaCompany;
@dynamic cityFrom;
@dynamic cityTo;
@dynamic price;

@end
