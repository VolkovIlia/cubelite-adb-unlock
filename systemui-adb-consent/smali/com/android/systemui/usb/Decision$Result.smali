.class final enum Lcom/android/systemui/usb/Decision$Result;
.super Ljava/lang/Enum;
.source "Decision.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/systemui/usb/Decision;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x4018
    name = "Result"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lcom/android/systemui/usb/Decision$Result;",
        ">;"
    }
.end annotation


# static fields
.field private static final synthetic $VALUES:[Lcom/android/systemui/usb/Decision$Result;

.field public static final enum ALLOW_ONCE:Lcom/android/systemui/usb/Decision$Result;

.field public static final enum DENY:Lcom/android/systemui/usb/Decision$Result;

.field public static final enum NONE:Lcom/android/systemui/usb/Decision$Result;


# direct methods
.method private static synthetic $values()[Lcom/android/systemui/usb/Decision$Result;
    .locals 3

    .line 5
    sget-object v0, Lcom/android/systemui/usb/Decision$Result;->NONE:Lcom/android/systemui/usb/Decision$Result;

    sget-object v1, Lcom/android/systemui/usb/Decision$Result;->DENY:Lcom/android/systemui/usb/Decision$Result;

    sget-object v2, Lcom/android/systemui/usb/Decision$Result;->ALLOW_ONCE:Lcom/android/systemui/usb/Decision$Result;

    filled-new-array {v0, v1, v2}, [Lcom/android/systemui/usb/Decision$Result;

    move-result-object v0

    return-object v0
.end method

.method static constructor <clinit>()V
    .locals 3

    .line 5
    new-instance v0, Lcom/android/systemui/usb/Decision$Result;

    const-string v1, "NONE"

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2}, Lcom/android/systemui/usb/Decision$Result;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/android/systemui/usb/Decision$Result;->NONE:Lcom/android/systemui/usb/Decision$Result;

    new-instance v0, Lcom/android/systemui/usb/Decision$Result;

    const-string v1, "DENY"

    const/4 v2, 0x1

    invoke-direct {v0, v1, v2}, Lcom/android/systemui/usb/Decision$Result;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/android/systemui/usb/Decision$Result;->DENY:Lcom/android/systemui/usb/Decision$Result;

    new-instance v0, Lcom/android/systemui/usb/Decision$Result;

    const-string v1, "ALLOW_ONCE"

    const/4 v2, 0x2

    invoke-direct {v0, v1, v2}, Lcom/android/systemui/usb/Decision$Result;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/android/systemui/usb/Decision$Result;->ALLOW_ONCE:Lcom/android/systemui/usb/Decision$Result;

    invoke-static {}, Lcom/android/systemui/usb/Decision$Result;->$values()[Lcom/android/systemui/usb/Decision$Result;

    move-result-object v0

    sput-object v0, Lcom/android/systemui/usb/Decision$Result;->$VALUES:[Lcom/android/systemui/usb/Decision$Result;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;I)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 5
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lcom/android/systemui/usb/Decision$Result;
    .locals 1

    .line 5
    const-class v0, Lcom/android/systemui/usb/Decision$Result;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lcom/android/systemui/usb/Decision$Result;

    return-object p0
.end method

.method public static values()[Lcom/android/systemui/usb/Decision$Result;
    .locals 1

    .line 5
    sget-object v0, Lcom/android/systemui/usb/Decision$Result;->$VALUES:[Lcom/android/systemui/usb/Decision$Result;

    invoke-virtual {v0}, [Lcom/android/systemui/usb/Decision$Result;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcom/android/systemui/usb/Decision$Result;

    return-object v0
.end method
