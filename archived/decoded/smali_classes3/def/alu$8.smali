.class Ldef/alu$8;
.super Ljava/lang/Object;
.source "BaseMediaPlayer.java"

# interfaces
.implements Ldef/alu$a;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Ldef/alu;->b(IZLjava/lang/String;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic bra:Ldef/alu;

.field final synthetic brb:I

.field final synthetic brc:Z

.field final synthetic val$message:Ljava/lang/String;


# direct methods
.method constructor <init>(Ldef/alu;IZLjava/lang/String;)V
    .locals 0

    .line 279
    iput-object p1, p0, Ldef/alu$8;->bra:Ldef/alu;

    iput p2, p0, Ldef/alu$8;->brb:I

    iput-boolean p3, p0, Ldef/alu$8;->brc:Z

    iput-object p4, p0, Ldef/alu$8;->val$message:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public c(Lcom/jungle/mediaplayer/base/c;)V
    .locals 3

    .line 282
    iget v0, p0, Ldef/alu$8;->brb:I

    iget-boolean v1, p0, Ldef/alu$8;->brc:Z

    iget-object v2, p0, Ldef/alu$8;->val$message:Ljava/lang/String;

    invoke-interface {p1, v0, v1, v2}, Lcom/jungle/mediaplayer/base/c;->a(IZLjava/lang/String;)V

    return-void
.end method
