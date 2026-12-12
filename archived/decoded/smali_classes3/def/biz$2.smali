.class Ldef/biz$2;
.super Ljava/lang/Object;
.source "SkinLoadHelper.java"

# interfaces
.implements Ldef/clo$b;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Ldef/biz;->a(Landroid/content/Context;Ljava/lang/String;ILdef/bji;)V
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
.method constructor <init>(Ldef/biz;Ldef/bji;Landroid/content/Context;)V
    .locals 0

    .line 116
    iput-object p1, p0, Ldef/biz$2;->cXA:Ldef/biz;

    iput-object p2, p0, Ldef/biz$2;->cXz:Ldef/bji;

    iput-object p3, p0, Ldef/biz$2;->val$context:Landroid/content/Context;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onFailed(Ljava/lang/String;)V
    .locals 3

    const-string v0, "SkinLoadHelper"

    .line 141
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, " on skin failed "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Ldef/bjm;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 142
    iget-object v0, p0, Ldef/biz$2;->cXA:Ldef/biz;

    iget-object v1, p0, Ldef/biz$2;->val$context:Landroid/content/Context;

    invoke-virtual {v0, v1}, Ldef/biz;->gz(Landroid/content/Context;)V

    .line 143
    iget-object v0, p0, Ldef/biz$2;->cXz:Ldef/bji;

    if-eqz v0, :cond_0

    .line 144
    iget-object v0, p0, Ldef/biz$2;->cXz:Ldef/bji;

    invoke-interface {v0, p1}, Ldef/bji;->onFailed(Ljava/lang/String;)V

    :cond_0
    return-void
.end method

.method public onStart()V
    .locals 1

    .line 120
    iget-object v0, p0, Ldef/biz$2;->cXz:Ldef/bji;

    if-eqz v0, :cond_0

    .line 121
    iget-object v0, p0, Ldef/biz$2;->cXz:Ldef/bji;

    invoke-interface {v0}, Ldef/bji;->onStart()V

    :cond_0
    return-void
.end method

.method public onSuccess()V
    .locals 4

    .line 127
    invoke-static {}, Ldef/biz;->auX()Ldef/bjb;

    move-result-object v0

    iget-object v1, p0, Ldef/biz$2;->val$context:Landroid/content/Context;

    invoke-virtual {v0, v1}, Ldef/bjb;->gC(Landroid/content/Context;)Z

    move-result v0

    const-string v1, "SkinLoadHelper"

    .line 128
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, " it is success "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Ldef/bjm;->d(Ljava/lang/String;Ljava/lang/String;)V

    if-nez v0, :cond_0

    const-string v0, "\u672a\u627e\u5230\u672c\u5730\u6570\u636e"

    .line 130
    invoke-virtual {p0, v0}, Ldef/biz$2;->onFailed(Ljava/lang/String;)V

    return-void

    .line 133
    :cond_0
    iget-object v0, p0, Ldef/biz$2;->cXz:Ldef/bji;

    if-eqz v0, :cond_1

    .line 134
    iget-object v0, p0, Ldef/biz$2;->cXz:Ldef/bji;

    invoke-interface {v0}, Ldef/bji;->onSuccess()V

    :cond_1
    return-void
.end method
