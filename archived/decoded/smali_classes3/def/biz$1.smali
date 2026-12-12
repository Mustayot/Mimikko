.class Ldef/biz$1;
.super Ljava/lang/Object;
.source "SkinLoadHelper.java"

# interfaces
.implements Ldef/bjh;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Ldef/biz;->a(Landroid/content/Context;IIILjava/lang/String;Ldef/bji;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic cXA:Ldef/biz;

.field final synthetic cXz:Ldef/bji;

.field final synthetic val$context:Landroid/content/Context;


# direct methods
.method constructor <init>(Ldef/biz;Landroid/content/Context;Ldef/bji;)V
    .locals 0

    .line 81
    iput-object p1, p0, Ldef/biz$1;->cXA:Ldef/biz;

    iput-object p2, p0, Ldef/biz$1;->val$context:Landroid/content/Context;

    iput-object p3, p0, Ldef/biz$1;->cXz:Ldef/bji;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public H(Landroid/graphics/Bitmap;)V
    .locals 3

    .line 85
    invoke-static {}, Ldef/biz;->auW()Ldef/bjc;

    move-result-object p1

    iget-object v0, p0, Ldef/biz$1;->val$context:Landroid/content/Context;

    invoke-virtual {p1, v0}, Ldef/bjc;->gF(Landroid/content/Context;)V

    .line 87
    iget-object p1, p0, Ldef/biz$1;->cXA:Ldef/biz;

    iget-object v0, p0, Ldef/biz$1;->val$context:Landroid/content/Context;

    const-string v1, "custom"

    iget-object v2, p0, Ldef/biz$1;->cXz:Ldef/bji;

    invoke-virtual {p1, v0, v1, v2}, Ldef/biz;->c(Landroid/content/Context;Ljava/lang/String;Ldef/bji;)V

    return-void
.end method

.method public iA(Ljava/lang/String;)V
    .locals 1

    .line 93
    iget-object p1, p0, Ldef/biz$1;->cXA:Ldef/biz;

    iget-object v0, p0, Ldef/biz$1;->val$context:Landroid/content/Context;

    invoke-virtual {p1, v0}, Ldef/biz;->gz(Landroid/content/Context;)V

    return-void
.end method
