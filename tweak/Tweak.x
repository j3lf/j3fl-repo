#import <UIKit/UIKit.h>

// Returns the local replacement for a Facebook URL, or the URL unchanged.
static NSURL *ParkURL(NSURL *url) {
    NSString *host = url.host.lowercaseString;
    if (!host || !([host isEqualToString:@"facebook.com"] || [host hasSuffix:@".facebook.com"])) return url;
    NSURLComponents *c = [NSURLComponents componentsWithURL:url resolvingAgainstBaseURL:YES];
    if ([c.path containsString:@"dialog/oauth"]) {
        c.path = @"/social/login";
    } else if ([host hasPrefix:@"graph."]) {
        c.path = [@"/social/graph" stringByAppendingString:c.path ?: @""];
    } else {
        return url;
    }
    c.scheme = @"http";
    c.host = @"127.0.0.1";
    c.port = nil;
    NSLog(@"[ParkLogin] %@ -> %@", url.path, c.path);
    return c.URL;
}

%hook NSURLRequest
- (instancetype)initWithURL:(NSURL *)url cachePolicy:(NSURLRequestCachePolicy)policy timeoutInterval:(NSTimeInterval)timeout {
    return %orig(ParkURL(url), policy, timeout);
}
%end

%hook NSMutableURLRequest
- (void)setURL:(NSURL *)url {
    %orig(ParkURL(url));
}
%end

%hook UIApplication
// Stop the SDK switching to the Facebook app, so it falls back to the browser.
- (BOOL)canOpenURL:(NSURL *)url {
    if ([url.scheme hasPrefix:@"fbauth"] || [url.scheme isEqualToString:@"fbapi"]) return NO;
    return %orig;
}
- (BOOL)openURL:(NSURL *)url {
    return %orig(ParkURL(url));
}
- (void)openURL:(NSURL *)url options:(NSDictionary *)options completionHandler:(void (^)(BOOL))handler {
    %orig(ParkURL(url), options, handler);
}
%end
