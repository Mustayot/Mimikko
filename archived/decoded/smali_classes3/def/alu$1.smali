.class Ldef/alu$1;
.super Ljava/lang/Object;
.source "BaseMediaPlayer.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ldef/alu;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic bra:Ldef/alu;


# direct methods
.method constructor <init>(Ldef/alu;)V
    .locals 0

    .line 222
    iput-object p1, p0, Ldef/alu$1;->bra:Ldef/alu;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 1

    .line 225
    iget-object v0, p0, Ldef/alu$1;->bra:Ldef/alu;

    invoke-virtual {v0}, Ldef/alu;->Bj()V

    return-void
.end method
