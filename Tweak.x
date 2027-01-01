#import <UIKit/UIKit.h>
#import <objc/message.h>

// === НАСТРОЙКИ ВИЗУАЛА ===
static BOOL kHideVPNIcon = YES;
static BOOL kHideControlCenterVPN = YES;
static NSString *kCustomCarrierName = @"StudioNet"; // Любое имя сети
static NSString *kCustomRAT = @"5G UW";             // 5G / 5G UW / LTE / 4G / E
static NSInteger kCustomSignalBars = 4;             // От 0 до 4
// =========================

// 1. Визуально скрываем значок VPN в статус-баре (туннель продолжает работать)
%hook _UIStatusBarIndicatorVPNItem
- (id)viewForIdentifier:(id)arg1 {
    UIView *v = %orig;
    if (kHideVPNIcon && v) {
        v.hidden = YES;
        v.alpha = 0.0;
    }
    return v;
}
%end

// Запасной перехват по тексту для свежих сборок iOS 27
%hook _UIStatusBarStringView
- (void)setText:(NSString *)text {
    UIView *view = (UIView *)self;
    if (kHideVPNIcon && [text isEqualToString:@"VPN"]) {
        view.hidden = YES;
        view.alpha = 0.0;
        return;
    }
    if ([text containsString:@"LTE"] || [text containsString:@"5G"] || [text containsString:@"4G"] || [text containsString:@"3G"] || [text isEqualToString:@"E"]) {
        %orig(kCustomRAT);
        return;
    }
    %orig(text);
}
%end

// 2. Скрытие плашки VPN в Пункте управления (Control Center)
%hook CCUISensorActivityDataProvider
- (id)activeSensorActivityAttributions {
    if (kHideControlCenterVPN) {
        return @[];
    }
    return %orig;
}
%end

// 3. Подмена названия оператора и визуального сигнала (палочек)
%hook _UIStatusBarCellularItem
- (void)_updateSignalView:(id)view withUpdate:(id)update entry:(id)entry {
    %orig;
    if ([view respondsToSelector:@selector(setNumberOfActiveBars:)]) {
        ((void (*)(id, SEL, NSInteger))objc_msgSend)(view, @selector(setNumberOfActiveBars:), kCustomSignalBars);
    }
}
- (id)stringForNetworkType:(int)type {
    return kCustomRAT;
}
%end

%hook _UIStatusBarDataCellularEntry
- (NSString *)string {
    return kCustomCarrierName;
}
- (NSInteger)displayValue {
    return kCustomSignalBars;
}
%end
