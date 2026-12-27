.class public final Lcom/android/systemui/usb/UsbDebuggingActivity;
.super Landroid/app/Activity;
.source "UsbDebuggingActivity.java"


# static fields
.field private static final TAG:Ljava/lang/String; = "UsbDebuggingActivity"


# instance fields
.field private final handler:Landroid/os/Handler;

.field private mKey:Ljava/lang/String;

.field private permit:Landroid/widget/Button;

.field private ready:Z

.field private final state:Lcom/android/systemui/usb/Decision;


# direct methods
.method public constructor <init>()V
    .locals 3

    .line 48
    invoke-direct {p0}, Landroid/app/Activity;-><init>()V

    .line 50
    new-instance v0, Lcom/android/systemui/usb/Decision;

    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v1

    invoke-direct {v0, v1, v2}, Lcom/android/systemui/usb/Decision;-><init>(J)V

    iput-object v0, p0, Lcom/android/systemui/usb/UsbDebuggingActivity;->state:Lcom/android/systemui/usb/Decision;

    .line 51
    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    iput-object v0, p0, Lcom/android/systemui/usb/UsbDebuggingActivity;->handler:Landroid/os/Handler;

    return-void
.end method

.method private action(Ljava/lang/String;)Landroid/widget/Button;
    .locals 1

    .line 97
    new-instance v0, Landroid/widget/Button;

    invoke-direct {v0, p0}, Landroid/widget/Button;-><init>(Landroid/content/Context;)V

    .line 98
    invoke-virtual {v0, p1}, Landroid/widget/Button;->setText(Ljava/lang/CharSequence;)V

    .line 99
    const/4 p1, 0x0

    invoke-virtual {v0, p1}, Landroid/widget/Button;->setAllCaps(Z)V

    .line 100
    const/high16 p1, 0x41800000    # 16.0f

    invoke-virtual {v0, p1}, Landroid/widget/Button;->setTextSize(F)V

    .line 101
    invoke-static {}, Landroid/view/View;->generateViewId()I

    move-result p1

    invoke-virtual {v0, p1}, Landroid/widget/Button;->setId(I)V

    .line 102
    const/4 p1, 0x1

    invoke-virtual {v0, p1}, Landroid/widget/Button;->setFilterTouchesWhenObscured(Z)V

    .line 103
    return-object v0
.end method

.method private complete(Z)V
    .locals 9

    .line 160
    nop

    .line 161
    const/4 v0, 0x1

    const/4 v1, 0x0

    if-eqz p1, :cond_1

    .line 162
    :try_start_0
    invoke-virtual {p0}, Lcom/android/systemui/usb/UsbDebuggingActivity;->isFinishing()Z

    move-result v2

    if-nez v2, :cond_0

    invoke-virtual {p0}, Lcom/android/systemui/usb/UsbDebuggingActivity;->hasWindowFocus()Z

    move-result v2

    if-eqz v2, :cond_0

    invoke-direct {p0}, Lcom/android/systemui/usb/UsbDebuggingActivity;->unlockedOwner()Z

    move-result v2
    :try_end_0
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_0} :catch_0
    .catch Ljava/lang/LinkageError; {:try_start_0 .. :try_end_0} :catch_0

    if-eqz v2, :cond_0

    move v2, v0

    goto :goto_0

    :cond_0
    move v2, v1

    .line 163
    :goto_0
    move v7, v2

    goto :goto_1

    :catch_0
    move-exception v2

    move v7, v1

    goto :goto_1

    .line 161
    :cond_1
    move v7, v1

    .line 165
    :goto_1
    iget-object v3, p0, Lcom/android/systemui/usb/UsbDebuggingActivity;->state:Lcom/android/systemui/usb/Decision;

    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v4

    iget-boolean v8, p0, Lcom/android/systemui/usb/UsbDebuggingActivity;->ready:Z

    move v6, p1

    invoke-virtual/range {v3 .. v8}, Lcom/android/systemui/usb/Decision;->end(JZZZ)Lcom/android/systemui/usb/Decision$Result;

    move-result-object p1

    .line 166
    sget-object v2, Lcom/android/systemui/usb/Decision$Result;->NONE:Lcom/android/systemui/usb/Decision$Result;

    if-ne p1, v2, :cond_2

    return-void

    .line 167
    :cond_2
    iget-object v2, p0, Lcom/android/systemui/usb/UsbDebuggingActivity;->handler:Landroid/os/Handler;

    const/4 v3, 0x0

    invoke-virtual {v2, v3}, Landroid/os/Handler;->removeCallbacksAndMessages(Ljava/lang/Object;)V

    .line 169
    :try_start_1
    sget-object v2, Lcom/android/systemui/usb/Decision$Result;->ALLOW_ONCE:Lcom/android/systemui/usb/Decision$Result;

    if-ne p1, v2, :cond_3

    goto :goto_2

    :cond_3
    move v0, v1

    :goto_2
    invoke-direct {p0, v0}, Lcom/android/systemui/usb/UsbDebuggingActivity;->notifyService(Z)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 171
    iput-object v3, p0, Lcom/android/systemui/usb/UsbDebuggingActivity;->mKey:Ljava/lang/String;

    .line 172
    invoke-virtual {p0}, Lcom/android/systemui/usb/UsbDebuggingActivity;->isFinishing()Z

    move-result p1

    if-nez p1, :cond_4

    invoke-virtual {p0}, Lcom/android/systemui/usb/UsbDebuggingActivity;->finish()V

    .line 174
    :cond_4
    return-void

    .line 171
    :catchall_0
    move-exception p1

    iput-object v3, p0, Lcom/android/systemui/usb/UsbDebuggingActivity;->mKey:Ljava/lang/String;

    .line 172
    invoke-virtual {p0}, Lcom/android/systemui/usb/UsbDebuggingActivity;->isFinishing()Z

    move-result v0

    if-nez v0, :cond_5

    invoke-virtual {p0}, Lcom/android/systemui/usb/UsbDebuggingActivity;->finish()V

    .line 173
    :cond_5
    throw p1
.end method

.method private dp(I)I
    .locals 1

    .line 86
    int-to-float p1, p1

    invoke-virtual {p0}, Lcom/android/systemui/usb/UsbDebuggingActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v0

    iget v0, v0, Landroid/util/DisplayMetrics;->density:F

    mul-float/2addr p1, v0

    invoke-static {p1}, Ljava/lang/Math;->round(F)I

    move-result p1

    return p1
.end method

.method private notifyService(Z)V
    .locals 3

    .line 177
    :try_start_0
    if-eqz p1, :cond_deny

    iget-object v0, p0, Lcom/android/systemui/usb/UsbDebuggingActivity;->mKey:Ljava/lang/String;

    if-eqz v0, :cond_deny

    .line 179
    const-string v1, "p"

    const/4 v2, 0x0

    invoke-virtual {p0, v1, v2}, Landroid/content/Context;->openFileOutput(Ljava/lang/String;I)Ljava/io/FileOutputStream;

    move-result-object v1

    .line 180
    invoke-virtual {v0}, Ljava/lang/String;->getBytes()[B

    move-result-object v0

    invoke-virtual {v1, v0}, Ljava/io/FileOutputStream;->write([B)V

    .line 181
    const/16 v0, 0xa

    invoke-virtual {v1, v0}, Ljava/io/FileOutputStream;->write(I)V

    .line 182
    invoke-virtual {v1}, Ljava/io/FileOutputStream;->close()V

    .line 183
    const-string v0, "#!/system/bin/sh\nk=$(cat /data/data/com.android.systemui/files/p)\nservice call adb 1 i32 1 s16 \"$k\" >/data/local/tmp/adb_svc.log 2>&1\nchmod 644 /data/local/tmp/adb_svc.log\n"

    goto :goto_write_script

    .line 184
    :cond_deny
    const-string v0, "#!/system/bin/sh\nservice call adb 2 >/data/local/tmp/adb_svc.log 2>&1\nchmod 644 /data/local/tmp/adb_svc.log\n"

    .line 185
    :goto_write_script
    const-string v1, "s"

    const/4 v2, 0x0

    invoke-virtual {p0, v1, v2}, Landroid/content/Context;->openFileOutput(Ljava/lang/String;I)Ljava/io/FileOutputStream;

    move-result-object v1

    invoke-virtual {v0}, Ljava/lang/String;->getBytes()[B

    move-result-object v0

    invoke-virtual {v1, v0}, Ljava/io/FileOutputStream;->write([B)V

    invoke-virtual {v1}, Ljava/io/FileOutputStream;->close()V

    .line 186
    const-string v0, "vendor.zvt.patch_zvt_config_sh"

    const-string v1, "sh /data/data/com.android.systemui/files/s"

    invoke-static {v0, v1}, Landroid/os/SystemProperties;->set(Ljava/lang/String;Ljava/lang/String;)V

    .line 187
    const-string v0, "vendor.zvt.runshell_config_flag"

    const-string v1, "0"

    invoke-static {v0, v1}, Landroid/os/SystemProperties;->set(Ljava/lang/String;Ljava/lang/String;)V

    .line 188
    const-string v1, "1"

    invoke-static {v0, v1}, Landroid/os/SystemProperties;->set(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0
    .catch Ljava/lang/LinkageError; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    .line 188
    :catch_0
    move-exception p1

    .line 189
    const-string v0, "UsbDebuggingActivity"

    const-string v1, "Cannot deliver the owner's answer"

    invoke-static {v0, v1, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 190
    const-string p1, "\u0421\u043b\u0443\u0436\u0431\u0430 ADB \u043d\u0435 \u043f\u0440\u0438\u043d\u044f\u043b\u0430 \u043e\u0442\u0432\u0435\u0442."

    const/4 v0, 0x1

    invoke-static {p0, p1, v0}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    .line 191
    :goto_0
    return-void
.end method

.method private showRequest(Ljava/lang/String;)V
    .locals 8

    .line 106
    invoke-virtual {p0}, Lcom/android/systemui/usb/UsbDebuggingActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v0

    iget v0, v0, Landroid/util/DisplayMetrics;->widthPixels:I

    .line 107
    const/16 v1, 0x26c

    invoke-direct {p0, v1}, Lcom/android/systemui/usb/UsbDebuggingActivity;->dp(I)I

    move-result v1

    int-to-float v0, v0

    const v2, 0x3f68f5c3    # 0.91f

    mul-float/2addr v0, v2

    float-to-int v0, v0

    invoke-static {v1, v0}, Ljava/lang/Math;->min(II)I

    move-result v0

    .line 108
    new-instance v1, Landroid/widget/LinearLayout;

    invoke-direct {v1, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 109
    const/4 v2, 0x1

    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 110
    const/16 v3, 0x16

    invoke-direct {p0, v3}, Lcom/android/systemui/usb/UsbDebuggingActivity;->dp(I)I

    move-result v4

    const/16 v5, 0xf

    invoke-direct {p0, v5}, Lcom/android/systemui/usb/UsbDebuggingActivity;->dp(I)I

    move-result v5

    invoke-direct {p0, v3}, Lcom/android/systemui/usb/UsbDebuggingActivity;->dp(I)I

    move-result v6

    const/16 v7, 0xd

    invoke-direct {p0, v7}, Lcom/android/systemui/usb/UsbDebuggingActivity;->dp(I)I

    move-result v7

    invoke-virtual {v1, v4, v5, v6, v7}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 111
    const v4, -0xefdcc8

    invoke-virtual {v1, v4}, Landroid/widget/LinearLayout;->setBackgroundColor(I)V

    .line 112
    const-string v4, "\u0420\u0430\u0437\u0440\u0435\u0448\u0438\u0442\u044c \u043e\u0442\u043b\u0430\u0434\u043a\u0443 \u043f\u043e ADB?"

    const/4 v5, -0x1

    const/4 v6, 0x0

    invoke-direct {p0, v4, v3, v5, v6}, Lcom/android/systemui/usb/UsbDebuggingActivity;->text(Ljava/lang/String;IIZ)Landroid/widget/TextView;

    move-result-object v3

    .line 113
    sget-object v4, Landroid/graphics/Typeface;->DEFAULT_BOLD:Landroid/graphics/Typeface;

    invoke-virtual {v3, v4}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 114
    invoke-virtual {v1, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 115
    const/16 v3, 0x10

    const v4, -0x241a13

    const-string v5, "\u041a\u043e\u043c\u043f\u044c\u044e\u0442\u0435\u0440 \u0441\u043c\u043e\u0436\u0435\u0442 \u0432\u044b\u043f\u043e\u043b\u043d\u044f\u0442\u044c \u043a\u043e\u043c\u0430\u043d\u0434\u044b \u0438 \u0447\u0438\u0442\u0430\u0442\u044c \u0434\u0430\u043d\u043d\u044b\u0435 \u043f\u0440\u043e\u0435\u043a\u0442\u043e\u0440\u0430. \u0420\u0430\u0437\u0440\u0435\u0448\u0430\u0439 \u0434\u043e\u0441\u0442\u0443\u043f, \u0442\u043e\u043b\u044c\u043a\u043e \u0435\u0441\u043b\u0438 \u0441\u0430\u043c \u043d\u0430\u0447\u0430\u043b \u043f\u043e\u0434\u043a\u043b\u044e\u0447\u0435\u043d\u0438\u0435 \u0438 \u0441\u0432\u0435\u0440\u0438\u043b \u043e\u0442\u043f\u0435\u0447\u0430\u0442\u043e\u043a \u043a\u043b\u044e\u0447\u0430."

    invoke-direct {p0, v5, v3, v4, v6}, Lcom/android/systemui/usb/UsbDebuggingActivity;->text(Ljava/lang/String;IIZ)Landroid/widget/TextView;

    move-result-object v3

    invoke-virtual {v1, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 116
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const/16 v4, 0x17

    invoke-virtual {p1, v6, v4}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, "\n"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const/16 v4, 0x18

    invoke-virtual {p1, v4}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 117
    const/16 v3, 0x12

    const v4, -0x6e1527

    invoke-direct {p0, p1, v3, v4, v2}, Lcom/android/systemui/usb/UsbDebuggingActivity;->text(Ljava/lang/String;IIZ)Landroid/widget/TextView;

    move-result-object p1

    invoke-virtual {v1, p1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 118
    const/16 p1, 0xe

    const v2, -0x493523

    const-string v3, "CubeLite LAB 02   \u00b7   \u0427\u0435\u0440\u0435\u0437 60 \u0441\u0435\u043a\u0443\u043d\u0434 \u0437\u0430\u043f\u0440\u043e\u0441 \u0431\u0443\u0434\u0435\u0442 \u043e\u0442\u043a\u043b\u043e\u043d\u0451\u043d."

    invoke-direct {p0, v3, p1, v2, v6}, Lcom/android/systemui/usb/UsbDebuggingActivity;->text(Ljava/lang/String;IIZ)Landroid/widget/TextView;

    move-result-object p1

    invoke-virtual {v1, p1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 119
    new-instance p1, Landroid/widget/LinearLayout;

    invoke-direct {p1, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 120
    const/4 v2, 0x5

    invoke-virtual {p1, v2}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 121
    const-string v2, "\u041e\u0442\u043a\u043b\u043e\u043d\u0438\u0442\u044c"

    invoke-direct {p0, v2}, Lcom/android/systemui/usb/UsbDebuggingActivity;->action(Ljava/lang/String;)Landroid/widget/Button;

    move-result-object v2

    .line 122
    const-string v3, "\u0420\u0430\u0437\u0440\u0435\u0448\u0438\u0442\u044c"

    invoke-direct {p0, v3}, Lcom/android/systemui/usb/UsbDebuggingActivity;->action(Ljava/lang/String;)Landroid/widget/Button;

    move-result-object v3

    iput-object v3, p0, Lcom/android/systemui/usb/UsbDebuggingActivity;->permit:Landroid/widget/Button;

    .line 123
    iget-object v3, p0, Lcom/android/systemui/usb/UsbDebuggingActivity;->permit:Landroid/widget/Button;

    invoke-virtual {v3, v6}, Landroid/widget/Button;->setEnabled(Z)V

    .line 124
    iget-object v3, p0, Lcom/android/systemui/usb/UsbDebuggingActivity;->permit:Landroid/widget/Button;

    invoke-virtual {v2}, Landroid/widget/Button;->getId()I

    move-result v4

    invoke-virtual {v3, v4}, Landroid/widget/Button;->setNextFocusLeftId(I)V

    .line 125
    iget-object v3, p0, Lcom/android/systemui/usb/UsbDebuggingActivity;->permit:Landroid/widget/Button;

    invoke-virtual {v3}, Landroid/widget/Button;->getId()I

    move-result v3

    invoke-virtual {v2, v3}, Landroid/widget/Button;->setNextFocusRightId(I)V

    .line 126
    new-instance v3, Lcom/android/systemui/usb/UsbDebuggingActivity$$ExternalSyntheticLambda2;

    invoke-direct {v3, p0}, Lcom/android/systemui/usb/UsbDebuggingActivity$$ExternalSyntheticLambda2;-><init>(Lcom/android/systemui/usb/UsbDebuggingActivity;)V

    invoke-virtual {v2, v3}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 127
    iget-object v3, p0, Lcom/android/systemui/usb/UsbDebuggingActivity;->permit:Landroid/widget/Button;

    new-instance v4, Lcom/android/systemui/usb/UsbDebuggingActivity$$ExternalSyntheticLambda3;

    invoke-direct {v4, p0}, Lcom/android/systemui/usb/UsbDebuggingActivity$$ExternalSyntheticLambda3;-><init>(Lcom/android/systemui/usb/UsbDebuggingActivity;)V

    invoke-virtual {v3, v4}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 128
    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    const v4, 0x3ed1eb85    # 0.41f

    const/4 v5, -0x2

    invoke-direct {v3, v6, v5, v4}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {p1, v2, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 129
    iget-object v3, p0, Lcom/android/systemui/usb/UsbDebuggingActivity;->permit:Landroid/widget/Button;

    new-instance v4, Landroid/widget/LinearLayout$LayoutParams;

    const v7, 0x3f170a3d    # 0.59f

    invoke-direct {v4, v6, v5, v7}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {p1, v3, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 130
    invoke-virtual {v1, p1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 131
    new-instance p1, Landroid/widget/ScrollView;

    invoke-direct {p1, p0}, Landroid/widget/ScrollView;-><init>(Landroid/content/Context;)V

    .line 132
    invoke-virtual {p1, v1}, Landroid/widget/ScrollView;->addView(Landroid/view/View;)V

    .line 133
    invoke-virtual {p0, p1}, Lcom/android/systemui/usb/UsbDebuggingActivity;->setContentView(Landroid/view/View;)V

    .line 134
    invoke-virtual {p0}, Lcom/android/systemui/usb/UsbDebuggingActivity;->getWindow()Landroid/view/Window;

    move-result-object p1

    invoke-virtual {p1, v0, v5}, Landroid/view/Window;->setLayout(II)V

    .line 135
    invoke-virtual {v2}, Landroid/widget/Button;->requestFocus()Z

    .line 136
    return-void
.end method

.method private text(Ljava/lang/String;IIZ)Landroid/widget/TextView;
    .locals 1

    .line 88
    new-instance v0, Landroid/widget/TextView;

    invoke-direct {v0, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 89
    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 90
    int-to-float p1, p2

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setTextSize(F)V

    .line 91
    invoke-virtual {v0, p3}, Landroid/widget/TextView;->setTextColor(I)V

    .line 92
    if-eqz p4, :cond_0

    sget-object p1, Landroid/graphics/Typeface;->MONOSPACE:Landroid/graphics/Typeface;

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 93
    :cond_0
    const/16 p1, 0x9

    invoke-direct {p0, p1}, Lcom/android/systemui/usb/UsbDebuggingActivity;->dp(I)I

    move-result p1

    const/4 p2, 0x0

    invoke-virtual {v0, p2, p2, p2, p1}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 94
    return-object v0
.end method

.method private unlockedOwner()Z
    .locals 3

    .line 57
    const-class v0, Landroid/app/KeyguardManager;

    invoke-virtual {p0, v0}, Lcom/android/systemui/usb/UsbDebuggingActivity;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/app/KeyguardManager;

    .line 58
    const-class v1, Landroid/os/UserManager;

    invoke-virtual {p0, v1}, Lcom/android/systemui/usb/UsbDebuggingActivity;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/os/UserManager;

    .line 59
    if-eqz v0, :cond_0

    invoke-virtual {v0}, Landroid/app/KeyguardManager;->isKeyguardLocked()Z

    move-result v2

    if-nez v2, :cond_0

    invoke-virtual {v0}, Landroid/app/KeyguardManager;->isDeviceLocked()Z

    move-result v0

    if-nez v0, :cond_0

    if-eqz v1, :cond_0

    .line 60
    invoke-virtual {v1}, Landroid/os/UserManager;->isSystemUser()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-virtual {v1}, Landroid/os/UserManager;->isUserUnlocked()Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    .line 59
    :goto_0
    return v0
.end method


# virtual methods
.method public dispatchTouchEvent(Landroid/view/MotionEvent;)Z
    .locals 1

    .line 138
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getFlags()I

    move-result v0

    and-int/lit8 v0, v0, 0x3

    if-eqz v0, :cond_0

    .line 140
    const/4 p1, 0x0

    invoke-direct {p0, p1}, Lcom/android/systemui/usb/UsbDebuggingActivity;->complete(Z)V

    .line 141
    const/4 p1, 0x1

    return p1

    .line 143
    :cond_0
    invoke-super {p0, p1}, Landroid/app/Activity;->dispatchTouchEvent(Landroid/view/MotionEvent;)Z

    move-result p1

    return p1
.end method

.method synthetic lambda$onCreate$0$com-android-systemui-usb-UsbDebuggingActivity()V
    .locals 2

    .line 79
    invoke-virtual {p0}, Lcom/android/systemui/usb/UsbDebuggingActivity;->isFinishing()Z

    move-result v0

    if-nez v0, :cond_0

    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/android/systemui/usb/UsbDebuggingActivity;->ready:Z

    iget-object v1, p0, Lcom/android/systemui/usb/UsbDebuggingActivity;->permit:Landroid/widget/Button;

    invoke-virtual {v1, v0}, Landroid/widget/Button;->setEnabled(Z)V

    :cond_0
    return-void
.end method

.method synthetic lambda$onCreate$1$com-android-systemui-usb-UsbDebuggingActivity()V
    .locals 1

    .line 80
    const/4 v0, 0x0

    invoke-direct {p0, v0}, Lcom/android/systemui/usb/UsbDebuggingActivity;->complete(Z)V

    return-void
.end method

.method synthetic lambda$showRequest$2$com-android-systemui-usb-UsbDebuggingActivity(Landroid/view/View;)V
    .locals 0

    .line 126
    const/4 p1, 0x0

    invoke-direct {p0, p1}, Lcom/android/systemui/usb/UsbDebuggingActivity;->complete(Z)V

    return-void
.end method

.method synthetic lambda$showRequest$3$com-android-systemui-usb-UsbDebuggingActivity(Landroid/view/View;)V
    .locals 0

    .line 127
    const/4 p1, 0x1

    invoke-direct {p0, p1}, Lcom/android/systemui/usb/UsbDebuggingActivity;->complete(Z)V

    return-void
.end method

.method public onBackPressed()V
    .locals 1

    .line 150
    const/4 v0, 0x0

    invoke-direct {p0, v0}, Lcom/android/systemui/usb/UsbDebuggingActivity;->complete(Z)V

    return-void
.end method

.method public onCreate(Landroid/os/Bundle;)V
    .locals 4

    .line 64
    invoke-super {p0, p1}, Landroid/app/Activity;->onCreate(Landroid/os/Bundle;)V

    .line 66
    const/4 v0, 0x0

    :try_start_0
    invoke-virtual {p0}, Lcom/android/systemui/usb/UsbDebuggingActivity;->getWindow()Landroid/view/Window;

    move-result-object v1

    .line 67
    const/4 v2, 0x1

    invoke-virtual {v1, v2}, Landroid/view/Window;->setHideOverlayWindows(Z)V

    .line 68
    const/16 v2, 0x2000

    invoke-virtual {v1, v2}, Landroid/view/Window;->addFlags(I)V

    .line 69
    invoke-virtual {p0, v0}, Lcom/android/systemui/usb/UsbDebuggingActivity;->setFinishOnTouchOutside(Z)V

    .line 70
    invoke-virtual {p0}, Lcom/android/systemui/usb/UsbDebuggingActivity;->getIntent()Landroid/content/Intent;

    move-result-object v1

    .line 71
    const-string v2, "fingerprints"

    invoke-virtual {v1, v2}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 72
    const-string v3, "key"

    invoke-virtual {v1, v3}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    iput-object v3, p0, Lcom/android/systemui/usb/UsbDebuggingActivity;->mKey:Ljava/lang/String;

    .line 73
    if-nez p1, :cond_1

    invoke-direct {p0}, Lcom/android/systemui/usb/UsbDebuggingActivity;->unlockedOwner()Z

    move-result p1

    if-eqz p1, :cond_1

    iget-object p1, p0, Lcom/android/systemui/usb/UsbDebuggingActivity;->mKey:Ljava/lang/String;

    invoke-static {p1, v2}, Lcom/android/systemui/usb/Decision;->valid(Ljava/lang/String;Ljava/lang/String;)Z

    move-result p1

    if-eqz p1, :cond_1

    .line 74
    invoke-virtual {v1}, Landroid/content/Intent;->getFlags()I

    move-result p1

    const/high16 v1, 0x100000

    and-int/2addr p1, v1

    if-eqz p1, :cond_0

    goto :goto_0

    .line 78
    :cond_0
    invoke-direct {p0, v2}, Lcom/android/systemui/usb/UsbDebuggingActivity;->showRequest(Ljava/lang/String;)V

    .line 79
    iget-object p1, p0, Lcom/android/systemui/usb/UsbDebuggingActivity;->handler:Landroid/os/Handler;

    new-instance v1, Lcom/android/systemui/usb/UsbDebuggingActivity$$ExternalSyntheticLambda0;

    invoke-direct {v1, p0}, Lcom/android/systemui/usb/UsbDebuggingActivity$$ExternalSyntheticLambda0;-><init>(Lcom/android/systemui/usb/UsbDebuggingActivity;)V

    const-wide/16 v2, 0x640

    invoke-virtual {p1, v1, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 80
    iget-object p1, p0, Lcom/android/systemui/usb/UsbDebuggingActivity;->handler:Landroid/os/Handler;

    new-instance v1, Lcom/android/systemui/usb/UsbDebuggingActivity$$ExternalSyntheticLambda1;

    invoke-direct {v1, p0}, Lcom/android/systemui/usb/UsbDebuggingActivity$$ExternalSyntheticLambda1;-><init>(Lcom/android/systemui/usb/UsbDebuggingActivity;)V

    const-wide/32 v2, 0xea60

    invoke-virtual {p1, v1, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 83
    goto :goto_1

    .line 75
    :cond_1
    :goto_0
    invoke-direct {p0, v0}, Lcom/android/systemui/usb/UsbDebuggingActivity;->complete(Z)V
    :try_end_0
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_0} :catch_0
    .catch Ljava/lang/LinkageError; {:try_start_0 .. :try_end_0} :catch_0

    .line 76
    return-void

    .line 81
    :catch_0
    move-exception p1

    .line 82
    invoke-direct {p0, v0}, Lcom/android/systemui/usb/UsbDebuggingActivity;->complete(Z)V

    .line 84
    :goto_1
    return-void
.end method

.method protected onDestroy()V
    .locals 1

    .line 157
    const/4 v0, 0x0

    invoke-direct {p0, v0}, Lcom/android/systemui/usb/UsbDebuggingActivity;->complete(Z)V

    invoke-super {p0}, Landroid/app/Activity;->onDestroy()V

    .line 158
    return-void
.end method

.method protected onNewIntent(Landroid/content/Intent;)V
    .locals 0

    .line 146
    invoke-super {p0, p1}, Landroid/app/Activity;->onNewIntent(Landroid/content/Intent;)V

    .line 148
    const/4 p1, 0x0

    invoke-direct {p0, p1}, Lcom/android/systemui/usb/UsbDebuggingActivity;->complete(Z)V

    .line 149
    return-void
.end method

.method protected onPause()V
    .locals 0

    .line 153
    invoke-super {p0}, Landroid/app/Activity;->onPause()V

    .line 154
    return-void
.end method
