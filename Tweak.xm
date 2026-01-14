#import <UIKit/UIKit.h>
#import <QuartzCore/QuartzCore.h>

// --- Khai báo giao diện ---
@interface YenHackerOverlay : UIWindow
@property (nonatomic, strong) UILabel *titleLabel;
@property (nonatomic, strong) UITextView *logView;
@property (nonatomic, strong) UIButton *actionButton;
@property (nonatomic, strong) UIView *borderView;
@end

@implementation YenHackerOverlay

+ (instancetype)sharedInstance {
    static YenHackerOverlay *shared = nil;
    static dispatch_once_t onceToken;
    dispatch_once(&onceToken, ^{
        // Tạo cửa sổ nhỏ ở góc trái dưới
        // Vị trí: X=10, Y=Cao - 220 (Góc trái dưới)
        CGRect screenRect = [UIScreen mainScreen].bounds;
        shared = [[YenHackerOverlay alloc] initWithFrame:CGRectMake(10, screenRect.size.height - 220, 200, 180)];
    });
    return shared;
}

- (instancetype)initWithFrame:(CGRect)frame {
    self = [super initWithFrame:frame];
    if (self) {
        self.windowLevel = UIWindowLevelAlert + 1;
        self.backgroundColor = [UIColor colorWithRed:0.0 green:0.0 blue:0.0 alpha:0.85]; // Đen mờ
        self.layer.cornerRadius = 10;
        self.layer.masksToBounds = YES;
        
        // --- Hiệu ứng viền Neon xanh lá ---
        self.layer.borderWidth = 1.5;
        self.layer.borderColor = [UIColor greenColor].CGColor;
        
        // Hiệu ứng đổ bóng phát sáng (Glow)
        self.layer.shadowColor = [UIColor greenColor].CGColor;
        self.layer.shadowOffset = CGSizeZero;
        self.layer.shadowRadius = 10.0;
        self.layer.shadowOpacity = 0.8;

        [self setupUI];
    }
    return self;
}

- (void)setupUI {
    // 1. Tiêu đề "YÊN HACKER"
    _titleLabel = [[UILabel alloc] initWithFrame:CGRectMake(0, 5, self.bounds.size.width, 20)];
    _titleLabel.text = @"[ YÊN MOD IOS ]";
    _titleLabel.font = [UIFont fontWithName:@"Courier-Bold" size:14]; // Font kiểu máy đánh chữ
    _titleLabel.textColor = [UIColor greenColor];
    _titleLabel.textAlignment = NSTextAlignmentCenter;
    [self addSubview:_titleLabel];

    // 2. Khu vực Log (Chạy chữ kiểu Matrix)
    _logView = [[UITextView alloc] initWithFrame:CGRectMake(5, 30, self.bounds.size.width - 10, 100)];
    _logView.backgroundColor = [UIColor clearColor];
    _logView.textColor = [UIColor greenColor];
    _logView.font = [UIFont fontWithName:@"Courier" size:10];
    _logView.editable = NO;
    _logView.selectable = NO;
    _logView.text = @"System Ready...\nWaiting for user...";
    [self addSubview:_logView];

    // 3. Nút Bấm "BẬT ANTIBAN"
    _actionButton = [UIButton buttonWithType:UIButtonTypeCustom];
    _actionButton.frame = CGRectMake(10, 135, self.bounds.size.width - 20, 35);
    _actionButton.backgroundColor = [UIColor colorWithRed:0.0 green:0.5 blue:0.0 alpha:0.3];
    [_actionButton setTitle:@"[ BẬT ANTIBAN ]" forState:UIControlStateNormal];
    [_actionButton setTitleColor:[UIColor greenColor] forState:UIControlStateNormal];
    _actionButton.titleLabel.font = [UIFont fontWithName:@"Courier-Bold" size:12];
    _actionButton.layer.borderWidth = 1;
    _actionButton.layer.borderColor = [UIColor greenColor].CGColor;
    _actionButton.layer.cornerRadius = 5;
    [_actionButton addTarget:self action:@selector(startHackingEffect) forControlEvents:UIControlEventTouchUpInside];
    [self addSubview:_actionButton];
}

// --- Hiệu ứng Hacker Lỏ ---
- (void)startHackingEffect {
    // Khóa nút để không bấm liên tục
    _actionButton.enabled = NO;
    [_actionButton setTitle:@"[ PROCESSING... ]" forState:UIControlStateNormal];
    _logView.text = @""; // Xóa log cũ

    NSArray *fakeLogs = @[
        @"Connecting to Server...",
        @"Bypassing Garena Security...",
        @"Injecting Code: 0x99281...",
        @"Detecting Anticheat...",
        @"Disabling Anticheat...",
        @"Uploading Payload...",
        @"-----------------------",
        @"SUCCESS! ANTIBAN ACTIVE",
        @"Welcome YÊN MOD IOS"
    ];

    __block int index = 0;
    
    // Timer để chạy từng dòng log
    [NSTimer scheduledTimerWithTimeInterval:0.6 repeats:YES block:^(NSTimer * _Nonnull timer) {
        if (index < fakeLogs.count) {
            [self appendLog:fakeLogs[index]];
            index++;
        } else {
            [timer invalidate];
            [self->_actionButton setTitle:@"[ ACTIVE ]" forState:UIControlStateNormal];
            self->_actionButton.backgroundColor = [UIColor colorWithRed:0.0 green:1.0 blue:0.0 alpha:0.2];
        }
    }];
}

// Hàm thêm chữ kiểu máy đánh chữ (Typewriter) cho từng dòng
- (void)appendLog:(NSString *)text {
    NSMutableString *currentText = [NSMutableString stringWithString:_logView.text];
    if (currentText.length > 0) {
        [currentText appendString:@"\n> "];
    } else {
        [currentText appendString:@"> "];
    }
    
    _logView.text = currentText;
    
    // Scroll xuống dưới cùng
    [_logView scrollRangeToVisible:NSMakeRange(_logView.text.length, 0)];
    
    // Hiệu ứng gõ từng chữ của dòng hiện tại (cơ bản)
    dispatch_async(dispatch_get_global_queue(DISPATCH_QUEUE_PRIORITY_DEFAULT, 0), ^{
        for (int i = 0; i < text.length; i++) {
            [NSThread sleepForTimeInterval:0.02]; // Tốc độ gõ
            dispatch_async(dispatch_get_main_queue(), ^{
                self->_logView.text = [self->_logView.text stringByAppendingString:[text substringWithRange:NSMakeRange(i, 1)]];
            });
        }
    });
}

@end

// --- Hook vào Game ---
// Hook vào UnityAppController hoặc UIViewController chính của game để hiển thị menu
%hook UnityAppController // Class thường dùng cho game Unity như Liên Quân

- (void)applicationDidBecomeActive:(UIApplication *)application {
    %orig;
    // Hiển thị menu khi vào game
    YenHackerOverlay *overlay = [YenHackerOverlay sharedInstance];
    [overlay setHidden:NO];
    [overlay makeKeyAndVisible];
}

%end
