//
//  SUInstallerLauncher.h
//  InstallerLauncher
//
//  Created by Mayur Pawashe on 4/1/16.
//  Copyright © 2016 Sparkle Project. All rights reserved.
//

#import <Foundation/Foundation.h>
#import "SUInstallerLauncherProtocol.h"

// Non-sandboxed XPC service used for launching our installer
// This is necessary for sandboxed applications
@interface SUInstallerLauncher : NSObject <SUInstallerLauncherProtocol>
@end

NS_ASSUME_NONNULL_BEGIN

// The launchd domains (kSMDomainUserLaunchd, kSMDomainSystemLaunchd) the progress tool is submitted to,
// in the order they are tried. The first domain that accepts the job is used.
NSArray<NSString *> *SPUProgressToolLaunchdDomains(BOOL rootUser);

NS_ASSUME_NONNULL_END
