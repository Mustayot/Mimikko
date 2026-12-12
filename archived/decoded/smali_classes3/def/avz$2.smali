.class Ldef/avz$2;
.super Ljava/lang/Object;
.source "WindowManagerUtil.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ldef/avz;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic bVe:Ldef/avz;


# direct methods
.method constructor <init>(Ldef/avz;)V
    .locals 0

    .line 261
    iput-object p1, p0, Ldef/avz$2;->bVe:Ldef/avz;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    const-string v0, "HongLi"

    const-string v1, "run"

    .line 264
    invoke-static {v0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method
