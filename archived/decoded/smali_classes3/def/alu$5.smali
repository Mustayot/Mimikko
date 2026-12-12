.class Ldef/alu$5;
.super Ljava/lang/Object;
.source "BaseMediaPlayer.java"

# interfaces
.implements Ldef/alu$a;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Ldef/alu;->PZ()V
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

    .line 238
    iput-object p1, p0, Ldef/alu$5;->bra:Ldef/alu;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public c(Lcom/jungle/mediaplayer/base/c;)V
    .locals 0

    .line 241
    invoke-interface {p1}, Lcom/jungle/mediaplayer/base/c;->onLoading()V

    return-void
.end method
