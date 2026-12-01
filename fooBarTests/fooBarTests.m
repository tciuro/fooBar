//
//  fooBarTests.m
//  fooBarTests
//
//  Created by Tito Ciuro on 7/19/13.
//  Copyright (c) 2013 Tito Ciuro. All rights reserved.
//
// - Just a dummy comment to test things.
// - Adding a new comment.
// - Yet another comment.

#import <XCTest/XCTest.h>

@interface fooBarTests : XCTestCase

@end

@implementation fooBarTests

- (void)setUp
{
    [super setUp];
    // Put setup code here. This method is called before the invocation of each test method in the class.
}

- (void)tearDown
{
    // Put teardown code here. This method is called after the invocation of each test method in the class.
    [super tearDown];
}

- (void)testAppDelegateOwnsMainWindow
{
    id<NSApplicationDelegate> delegate = [NSApp delegate];
    XCTAssertNotNil(delegate, @"The app should have a delegate once launched");
    XCTAssertEqualObjects(NSStringFromClass([(NSObject *)delegate class]), @"WBAppDelegate");

    NSWindow *window = [(NSObject *)delegate valueForKey:@"window"];
    XCTAssertNotNil(window, @"MainMenu.xib should connect the delegate's window outlet");
}

@end
