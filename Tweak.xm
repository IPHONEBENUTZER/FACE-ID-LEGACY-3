#import <UIKit/UIKit.h>

// Starter: schreibt beim Laden des Tweaks eine Meldung ins Systemprotokoll.
// Die iOS-Entsperrung wird nicht verändert.
%ctor {
    NSLog(@"[FaceIDLegacy] Loaded. Lock-screen demo only.");
}
