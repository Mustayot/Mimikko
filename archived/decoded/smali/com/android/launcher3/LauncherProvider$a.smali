.class Lcom/android/launcher3/LauncherProvider$a;
.super Ljava/lang/Object;
.source "LauncherProvider.java"

# interfaces
.implements Landroid/os/Handler$Callback;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/launcher3/LauncherProvider;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "a"
.end annotation


# static fields
.field private static final Dn:I = 0x1

.field private static final Do:I = 0x2

.field private static final Dp:I = 0x3

.field private static final Dq:I = 0x4

.field private static final Dr:I = 0x5

.field private static final Ds:I = 0x6


# instance fields
.field private Dt:Lcom/android/launcher3/aj;


# direct methods
.method private constructor <init>()V
    .locals 0

    .line 1244
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lcom/android/launcher3/LauncherProvider$1;)V
    .locals 0

    .line 1244
    invoke-direct {p0}, Lcom/android/launcher3/LauncherProvider$a;-><init>()V

    return-void
.end method

.method static synthetic a(Lcom/android/launcher3/LauncherProvider$a;Lcom/android/launcher3/aj;)Lcom/android/launcher3/aj;
    .locals 0

    .line 1244
    iput-object p1, p0, Lcom/android/launcher3/LauncherProvider$a;->Dt:Lcom/android/launcher3/aj;

    return-object p1
.end method


# virtual methods
.method public handleMessage(Landroid/os/Message;)Z
    .locals 1

    .line 1256
    iget-object v0, p0, Lcom/android/launcher3/LauncherProvider$a;->Dt:Lcom/android/launcher3/aj;

    if-eqz v0, :cond_0

    .line 1257
    iget p1, p1, Landroid/os/Message;->what:I

    packed-switch p1, :pswitch_data_0

    goto :goto_0

    .line 1276
    :pswitch_0
    iget-object p1, p0, Lcom/android/launcher3/LauncherProvider$a;->Dt:Lcom/android/launcher3/aj;

    invoke-interface {p1}, Lcom/android/launcher3/aj;->iY()V

    goto :goto_0

    .line 1273
    :pswitch_1
    iget-object p1, p0, Lcom/android/launcher3/LauncherProvider$a;->Dt:Lcom/android/launcher3/aj;

    invoke-interface {p1}, Lcom/android/launcher3/aj;->iX()V

    goto :goto_0

    .line 1269
    :pswitch_2
    iget-object p1, p0, Lcom/android/launcher3/LauncherProvider$a;->Dt:Lcom/android/launcher3/aj;

    invoke-interface {p1}, Lcom/android/launcher3/aj;->iW()V

    goto :goto_0

    .line 1265
    :pswitch_3
    iget-object p1, p0, Lcom/android/launcher3/LauncherProvider$a;->Dt:Lcom/android/launcher3/aj;

    invoke-interface {p1}, Lcom/android/launcher3/aj;->iV()V

    goto :goto_0

    .line 1262
    :pswitch_4
    iget-object p1, p0, Lcom/android/launcher3/LauncherProvider$a;->Dt:Lcom/android/launcher3/aj;

    invoke-interface {p1}, Lcom/android/launcher3/aj;->iT()V

    goto :goto_0

    .line 1259
    :pswitch_5
    iget-object p1, p0, Lcom/android/launcher3/LauncherProvider$a;->Dt:Lcom/android/launcher3/aj;

    invoke-interface {p1}, Lcom/android/launcher3/aj;->ja()V

    :cond_0
    :goto_0
    const/4 p1, 0x1

    return p1

    nop

    :pswitch_data_0
    .packed-switch 0x1
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method
