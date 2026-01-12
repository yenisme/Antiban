#import <UIKit/UIKit.h>

// --- PHẦN KHAI BÁO GIAO DIỆN (GIỮ NGUYÊN NHƯ CŨ) ---

static UIWindow *alertWindow = nil;
static UIView *hackerView = nil;
static UILabel *statusLabel = nil;

// Hàm hiệu ứng loading ảo
void startFakeLoadingEffect() {
    if (!statusLabel) return;
    statusLabel.text = @"[CONNECT] Server Ad: Khổng Mạnh Yên...";
    statusLabel.textColor = [UIColor greenColor];

    dispatch_after(dispatch_time(DISPATCH_TIME_NOW, (int64_t)(1.5 * NSEC_PER_SEC)), dispatch_get_main_queue(), ^{
        statusLabel.text = @"[BYPASS] Garena Security...";
        statusLabel.textColor = [UIColor yellowColor];
    });

    dispatch_after(dispatch_time(DISPATCH_TIME_NOW, (int64_t)(3.0 * NSEC_PER_SEC)), dispatch_get_main_queue(), ^{
        statusLabel.text = @"[SUCCESS] Antiban Active!";
        statusLabel.textColor = [UIColor cyanColor];
        
        UIAlertController *alert = [UIAlertController alertControllerWithTitle:@"Ad: Khổng Mạnh Yên" 
                                                                       message:@"Antiban đã bật thành công!\nAn toàn 100% (Uy Tín)" 
                                                                preferredStyle:UIAlertControllerStyleAlert];
        [alert addAction:[UIAlertAction actionWithTitle:@"Vào Game Thôi" style:UIAlertActionStyleDefault handler:^(UIAlertAction * _Nonnull action) {
            [alertWindow setHidden:YES];
            alertWindow = nil;
        }]];
        
        // Tìm rootVC để hiện thông báo
        UIViewController *rootVC = [UIApplication sharedApplication].keyWindow.rootViewController;
        if (rootVC) {
            [rootVC presentViewController:alert animated:YES completion:nil];
        }
    });
}

// Hàm vẽ giao diện
void showHackerUI() {
    alertWindow = [[UIWindow alloc] initWithFrame:[UIScreen mainScreen].bounds];
    alertWindow.windowLevel = UIWindowLevelAlert + 1;
    alertWindow.backgroundColor = [[UIColor blackColor] colorWithAlphaComponent:0.85];
    [alertWindow makeKeyAndVisible];

    hackerView = [[UIView alloc] initWithFrame:CGRectMake(0, 0, 320, 420)];
    hackerView.center = alertWindow.center;
    hackerView.backgroundColor = [UIColor blackColor];
    hackerView.layer.borderColor = [UIColor greenColor].CGColor;
    hackerView.layer.borderWidth = 2.0;
    hackerView.layer.cornerRadius = 15;
    [alertWindow addSubview:hackerView];

    // Tiêu đề
    UILabel *title = [[UILabel alloc] initWithFrame:CGRectMake(0, 15, 320, 30)];
    title.text = @"ANTIBAN TOOL VIP";
    title.textColor = [UIColor redColor];
    title.font = [UIFont boldSystemFontOfSize:22];
    title.textAlignment = NSTextAlignmentCenter;
    [hackerView addSubview:title];

    // Spam tên Khổng Mạnh Yên
    for(int i=0; i<4; i++) {
        UILabel *ad = [[UILabel alloc] initWithFrame:CGRectMake(0, 60 + (i*25), 320, 20)];
        ad.text = @"⚜️ Ad: Khổng Mạnh Yên ⚜️";
        ad.textColor = [UIColor whiteColor];
        ad.textAlignment = NSTextAlignmentCenter;
        ad.font = [UIFont systemFontOfSize:14];
        [hackerView addSubview:ad];
    }

    // Status Label
    statusLabel = [[UILabel alloc] initWithFrame:CGRectMake(10, 180, 300, 30)];
    statusLabel.text = @"Chờ kích hoạt...";
    statusLabel.textColor = [UIColor lightGrayColor];
    statusLabel.textAlignment = NSTextAlignmentCenter;
    [hackerView addSubview:statusLabel];

    // Nút Bấm
    UIButton *btn = [UIButton buttonWithType:UIButtonTypeSystem];
    btn.frame = CGRectMake(60, 250, 200, 50);
    [btn setTitle:@"BẬT ANTIBAN NGAY" forState:UIControlStateNormal];
    [btn setTitleColor:[UIColor blackColor] forState:UIControlStateNormal];
    btn.backgroundColor = [UIColor greenColor];
    btn.layer.cornerRadius = 25;
    [hackerView addSubview:btn];

    if (@available(iOS 14.0, *)) {
        [btn addAction:[UIAction actionWithHandler:^(__kindof UIAction * _Nonnull action) {
            btn.enabled = NO;
            [btn setTitle:@"ĐANG XỬ LÝ..." forState:UIControlStateNormal];
            startFakeLoadingEffect();
        }] forControlEvents:UIControlEventTouchUpInside];
    }
}

// --- PHẦN QUAN TRỌNG NHẤT: ENTRY POINT (CỔNG VÀO) ---

// Hàm này sẽ chạy khi App vừa load xong giao diện
void didFinishLaunching(NSNotification *notification) {
    // Delay 5 giây cho game load xong logo Garena rồi mới hiện UI
    dispatch_after(dispatch_time(DISPATCH_TIME_NOW, (int64_t)(5.0 * NSEC_PER_SEC)), dispatch_get_main_queue(), ^{
        showHackerUI();
    });
}

// Constructor: Chạy ngay khi file dylib được load vào bộ nhớ
static void __attribute__((constructor)) initialize(void) {
    NSLog(@"[KhongManhYen] Dylib Injected Successfully!");
    
    // Đăng ký lắng nghe sự kiện khi App khởi động xong
    [[NSNotificationCenter defaultCenter] addObserverForName:UIApplicationDidFinishLaunchingNotification 
                                                      object:nil 
                                                       queue:[NSOperationQueue mainQueue] 
                                                  usingBlock:^(NSNotification * _Nonnull note) {
        didFinishLaunching(note);
    }];
}
