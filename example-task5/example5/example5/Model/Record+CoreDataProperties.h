//
//  Record+CoreDataProperties.h
//  example5
//
//  Created by Shvarsman on 16.05.25.
//
//

#import "Record+CoreDataClass.h"


NS_ASSUME_NONNULL_BEGIN

@interface Record (CoreDataProperties)

+ (NSFetchRequest<Record *> *)fetchRequest NS_SWIFT_NAME(fetchRequest());

@property (nullable, nonatomic, copy) NSString *aviaCompany;
@property (nullable, nonatomic, copy) NSString *cityFrom;
@property (nullable, nonatomic, copy) NSString *cityTo;
@property (nonatomic) float price;

@end

NS_ASSUME_NONNULL_END
