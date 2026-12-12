.class public final enum Lcom/mimikko/common/utils/eventbus/EventThread;
.super Ljava/lang/Enum;
.source "EventThread.java"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lcom/mimikko/common/utils/eventbus/EventThread;",
        ">;"
    }
.end annotation


# static fields
.field public static final enum COMPUTATION:Lcom/mimikko/common/utils/eventbus/EventThread;

.field public static final enum IO:Lcom/mimikko/common/utils/eventbus/EventThread;

.field public static final enum MAIN_THREAD:Lcom/mimikko/common/utils/eventbus/EventThread;

.field public static final enum NEW_THREAD:Lcom/mimikko/common/utils/eventbus/EventThread;

.field public static final enum TRAMPOLINE:Lcom/mimikko/common/utils/eventbus/EventThread;

.field private static final synthetic bMm:[Lcom/mimikko/common/utils/eventbus/EventThread;


# direct methods
.method static constructor <clinit>()V
    .locals 7

    .line 15
    new-instance v0, Lcom/mimikko/common/utils/eventbus/EventThread;

    const-string v1, "MAIN_THREAD"

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2}, Lcom/mimikko/common/utils/eventbus/EventThread;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/mimikko/common/utils/eventbus/EventThread;->MAIN_THREAD:Lcom/mimikko/common/utils/eventbus/EventThread;

    .line 19
    new-instance v0, Lcom/mimikko/common/utils/eventbus/EventThread;

    const-string v1, "NEW_THREAD"

    const/4 v3, 0x1

    invoke-direct {v0, v1, v3}, Lcom/mimikko/common/utils/eventbus/EventThread;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/mimikko/common/utils/eventbus/EventThread;->NEW_THREAD:Lcom/mimikko/common/utils/eventbus/EventThread;

    .line 23
    new-instance v0, Lcom/mimikko/common/utils/eventbus/EventThread;

    const-string v1, "IO"

    const/4 v4, 0x2

    invoke-direct {v0, v1, v4}, Lcom/mimikko/common/utils/eventbus/EventThread;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/mimikko/common/utils/eventbus/EventThread;->IO:Lcom/mimikko/common/utils/eventbus/EventThread;

    .line 27
    new-instance v0, Lcom/mimikko/common/utils/eventbus/EventThread;

    const-string v1, "COMPUTATION"

    const/4 v5, 0x3

    invoke-direct {v0, v1, v5}, Lcom/mimikko/common/utils/eventbus/EventThread;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/mimikko/common/utils/eventbus/EventThread;->COMPUTATION:Lcom/mimikko/common/utils/eventbus/EventThread;

    .line 31
    new-instance v0, Lcom/mimikko/common/utils/eventbus/EventThread;

    const-string v1, "TRAMPOLINE"

    const/4 v6, 0x4

    invoke-direct {v0, v1, v6}, Lcom/mimikko/common/utils/eventbus/EventThread;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/mimikko/common/utils/eventbus/EventThread;->TRAMPOLINE:Lcom/mimikko/common/utils/eventbus/EventThread;

    const/4 v0, 0x5

    .line 11
    new-array v0, v0, [Lcom/mimikko/common/utils/eventbus/EventThread;

    sget-object v1, Lcom/mimikko/common/utils/eventbus/EventThread;->MAIN_THREAD:Lcom/mimikko/common/utils/eventbus/EventThread;

    aput-object v1, v0, v2

    sget-object v1, Lcom/mimikko/common/utils/eventbus/EventThread;->NEW_THREAD:Lcom/mimikko/common/utils/eventbus/EventThread;

    aput-object v1, v0, v3

    sget-object v1, Lcom/mimikko/common/utils/eventbus/EventThread;->IO:Lcom/mimikko/common/utils/eventbus/EventThread;

    aput-object v1, v0, v4

    sget-object v1, Lcom/mimikko/common/utils/eventbus/EventThread;->COMPUTATION:Lcom/mimikko/common/utils/eventbus/EventThread;

    aput-object v1, v0, v5

    sget-object v1, Lcom/mimikko/common/utils/eventbus/EventThread;->TRAMPOLINE:Lcom/mimikko/common/utils/eventbus/EventThread;

    aput-object v1, v0, v6

    sput-object v0, Lcom/mimikko/common/utils/eventbus/EventThread;->bMm:[Lcom/mimikko/common/utils/eventbus/EventThread;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;I)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 11
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    return-void
.end method

.method public static getScheduler(Lcom/mimikko/common/utils/eventbus/EventThread;)Lio/reactivex/Scheduler;
    .locals 1

    .line 35
    sget-object v0, Lcom/mimikko/common/utils/eventbus/EventThread$1;->bMn:[I

    invoke-virtual {p0}, Lcom/mimikko/common/utils/eventbus/EventThread;->ordinal()I

    move-result p0

    aget p0, v0, p0

    packed-switch p0, :pswitch_data_0

    .line 52
    invoke-static {}, Lio/reactivex/android/schedulers/AndroidSchedulers;->mainThread()Lio/reactivex/Scheduler;

    move-result-object p0

    goto :goto_0

    .line 49
    :pswitch_0
    invoke-static {}, Lio/reactivex/schedulers/Schedulers;->trampoline()Lio/reactivex/Scheduler;

    move-result-object p0

    goto :goto_0

    .line 46
    :pswitch_1
    invoke-static {}, Lio/reactivex/schedulers/Schedulers;->computation()Lio/reactivex/Scheduler;

    move-result-object p0

    goto :goto_0

    .line 43
    :pswitch_2
    invoke-static {}, Lio/reactivex/schedulers/Schedulers;->io()Lio/reactivex/Scheduler;

    move-result-object p0

    goto :goto_0

    .line 40
    :pswitch_3
    invoke-static {}, Lio/reactivex/schedulers/Schedulers;->newThread()Lio/reactivex/Scheduler;

    move-result-object p0

    goto :goto_0

    .line 37
    :pswitch_4
    invoke-static {}, Lio/reactivex/android/schedulers/AndroidSchedulers;->mainThread()Lio/reactivex/Scheduler;

    move-result-object p0

    :goto_0
    return-object p0

    nop

    :pswitch_data_0
    .packed-switch 0x1
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method public static valueOf(Ljava/lang/String;)Lcom/mimikko/common/utils/eventbus/EventThread;
    .locals 1

    .line 11
    const-class v0, Lcom/mimikko/common/utils/eventbus/EventThread;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lcom/mimikko/common/utils/eventbus/EventThread;

    return-object p0
.end method

.method public static values()[Lcom/mimikko/common/utils/eventbus/EventThread;
    .locals 1

    .line 11
    sget-object v0, Lcom/mimikko/common/utils/eventbus/EventThread;->bMm:[Lcom/mimikko/common/utils/eventbus/EventThread;

    invoke-virtual {v0}, [Lcom/mimikko/common/utils/eventbus/EventThread;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcom/mimikko/common/utils/eventbus/EventThread;

    return-object v0
.end method
