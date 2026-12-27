.class final Lcom/android/systemui/usb/Decision;
.super Ljava/lang/Object;
.source "Decision.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/android/systemui/usb/Decision$Result;
    }
.end annotation


# static fields
.field private static final MIN_REVIEW_MS:J = 0x5dcL

.field static final TIMEOUT_MS:J = 0xea60L


# instance fields
.field private closed:Z

.field private final created:J


# direct methods
.method constructor <init>(J)V
    .locals 0

    .line 11
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-wide p1, p0, Lcom/android/systemui/usb/Decision;->created:J

    return-void
.end method

.method static valid(Ljava/lang/String;Ljava/lang/String;)Z
    .locals 1

    .line 14
    if-eqz p0, :cond_0

    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_0

    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result p0

    const/16 v0, 0x2000

    if-gt p0, v0, :cond_0

    if-eqz p1, :cond_0

    .line 15
    const-string p0, "[A-Fa-f0-9]{2}(:[A-Fa-f0-9]{2}){15}"

    invoke-virtual {p1, p0}, Ljava/lang/String;->matches(Ljava/lang/String;)Z

    move-result p0

    if-eqz p0, :cond_0

    const/4 p0, 0x1

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    .line 14
    :goto_0
    return p0
.end method


# virtual methods
.method end(JZZZ)Lcom/android/systemui/usb/Decision$Result;
    .locals 2

    .line 19
    iget-boolean v0, p0, Lcom/android/systemui/usb/Decision;->closed:Z

    if-eqz v0, :cond_0

    sget-object p1, Lcom/android/systemui/usb/Decision$Result;->NONE:Lcom/android/systemui/usb/Decision$Result;

    return-object p1

    .line 20
    :cond_0
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/android/systemui/usb/Decision;->closed:Z

    .line 21
    iget-wide v0, p0, Lcom/android/systemui/usb/Decision;->created:J

    sub-long/2addr p1, v0

    .line 22
    if-eqz p3, :cond_1

    if-eqz p4, :cond_1

    if-eqz p5, :cond_1

    const-wide/16 p3, 0x5dc

    cmp-long p3, p1, p3

    if-ltz p3, :cond_1

    const-wide/32 p3, 0xea60

    cmp-long p1, p1, p3

    if-gez p1, :cond_1

    .line 23
    sget-object p1, Lcom/android/systemui/usb/Decision$Result;->ALLOW_ONCE:Lcom/android/systemui/usb/Decision$Result;

    return-object p1

    .line 24
    :cond_1
    sget-object p1, Lcom/android/systemui/usb/Decision$Result;->DENY:Lcom/android/systemui/usb/Decision$Result;

    return-object p1
.end method
