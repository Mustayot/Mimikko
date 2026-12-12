.class Ldef/alv$1;
.super Ljava/lang/Object;
.source "SystemImplMediaPlayer.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ldef/alv;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic brl:Ldef/alv;


# direct methods
.method constructor <init>(Ldef/alv;)V
    .locals 0

    .line 243
    iput-object p1, p0, Ldef/alv$1;->brl:Ldef/alv;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    .line 246
    iget-object v0, p0, Ldef/alv$1;->brl:Ldef/alv;

    const/4 v1, 0x1

    iput-boolean v1, v0, Ldef/alv;->bqP:Z

    .line 247
    iget-object v0, p0, Ldef/alv$1;->brl:Ldef/alv;

    invoke-virtual {v0}, Ldef/alv;->Qd()V

    return-void
.end method
