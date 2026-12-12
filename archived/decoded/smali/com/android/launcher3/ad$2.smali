.class Lcom/android/launcher3/ad$2;
.super Lcom/android/launcher3/util/z$a;
.source "LauncherAppState.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/android/launcher3/ad;-><init>(Landroid/content/Context;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic BK:Lcom/android/launcher3/ad;


# direct methods
.method constructor <init>(Lcom/android/launcher3/ad;Landroid/content/ContentResolver;)V
    .locals 0

    .line 159
    iput-object p1, p0, Lcom/android/launcher3/ad$2;->BK:Lcom/android/launcher3/ad;

    invoke-direct {p0, p2}, Lcom/android/launcher3/util/z$a;-><init>(Landroid/content/ContentResolver;)V

    return-void
.end method


# virtual methods
.method public ah(Z)V
    .locals 2

    if-eqz p1, :cond_0

    .line 162
    sget-boolean p1, Lcom/android/launcher3/bf;->Js:Z

    if-eqz p1, :cond_0

    .line 163
    new-instance p1, Landroid/content/ComponentName;

    iget-object v0, p0, Lcom/android/launcher3/ad$2;->BK:Lcom/android/launcher3/ad;

    .line 164
    invoke-static {v0}, Lcom/android/launcher3/ad;->a(Lcom/android/launcher3/ad;)Landroid/content/Context;

    move-result-object v0

    const-class v1, Lcom/android/launcher3/notification/NotificationListener;

    invoke-direct {p1, v0, v1}, Landroid/content/ComponentName;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    .line 163
    invoke-static {p1}, Lcom/android/launcher3/notification/NotificationListener;->requestRebind(Landroid/content/ComponentName;)V

    :cond_0
    return-void
.end method
