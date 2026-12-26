//
//  WSExperimentItem.m
//  WSDynamicExecutor
//
//  Created by SmithJackyson on 2026/12/17.
//

#import "WSExperimentItem.h"

NS_ASSUME_NONNULL_BEGIN

@implementation WSExperimentItem

- (NSString *)debugDescription {
  return [NSString stringWithFormat:@"{\n  key: %@,\n  group: %@\n}", self.key, self.group];
}

- (NSString *)description {
  return [self debugDescription];
}

@end

NS_ASSUME_NONNULL_END
