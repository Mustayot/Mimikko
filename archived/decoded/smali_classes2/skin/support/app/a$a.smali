.class Lskin/support/app/a$a;
.super Ljava/lang/Object;
.source "SkinActivityLifecycle.java"

# interfaces
.implements Ldef/cmk;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lskin/support/app/a;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "a"
.end annotation


# instance fields
.field private egy:Z

.field final synthetic egz:Lskin/support/app/a;

.field private final mContext:Landroid/content/Context;


# direct methods
.method constructor <init>(Lskin/support/app/a;Landroid/content/Context;)V
    .locals 0

    .line 181
    iput-object p1, p0, Lskin/support/app/a$a;->egz:Lskin/support/app/a;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 p1, 0x0

    .line 179
    iput-boolean p1, p0, Lskin/support/app/a$a;->egy:Z

    .line 182
    iput-object p2, p0, Lskin/support/app/a$a;->mContext:Landroid/content/Context;

    return-void
.end method


# virtual methods
.method public a(Ldef/cmj;Ljava/lang/Object;)V
    .locals 0

    .line 188
    iget-object p1, p0, Lskin/support/app/a$a;->egz:Lskin/support/app/a;

    invoke-static {p1}, Lskin/support/app/a;->a(Lskin/support/app/a;)Ljava/lang/ref/WeakReference;

    move-result-object p1

    if-eqz p1, :cond_1

    iget-object p1, p0, Lskin/support/app/a$a;->mContext:Landroid/content/Context;

    iget-object p2, p0, Lskin/support/app/a$a;->egz:Lskin/support/app/a;

    .line 189
    invoke-static {p2}, Lskin/support/app/a;->a(Lskin/support/app/a;)Ljava/lang/ref/WeakReference;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object p2

    if-eq p1, p2, :cond_1

    iget-object p1, p0, Lskin/support/app/a$a;->mContext:Landroid/content/Context;

    instance-of p1, p1, Landroid/app/Activity;

    if-nez p1, :cond_0

    goto :goto_0

    :cond_0
    const/4 p1, 0x1

    .line 193
    iput-boolean p1, p0, Lskin/support/app/a$a;->egy:Z

    goto :goto_1

    .line 191
    :cond_1
    :goto_0
    invoke-virtual {p0}, Lskin/support/app/a$a;->bbm()V

    :goto_1
    return-void
.end method

.method bbl()V
    .locals 1

    .line 198
    iget-boolean v0, p0, Lskin/support/app/a$a;->egy:Z

    if-eqz v0, :cond_0

    .line 199
    invoke-virtual {p0}, Lskin/support/app/a$a;->bbm()V

    :cond_0
    return-void
.end method

.method bbm()V
    .locals 3

    .line 204
    sget-boolean v0, Ldef/cmq;->DEBUG:Z

    if-eqz v0, :cond_0

    const-string v0, "SkinActivityLifecycle"

    .line 205
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Context: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lskin/support/app/a$a;->mContext:Landroid/content/Context;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v2, " updateSkinForce"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Ldef/cmq;->i(Ljava/lang/String;Ljava/lang/String;)V

    .line 207
    :cond_0
    iget-object v0, p0, Lskin/support/app/a$a;->mContext:Landroid/content/Context;

    if-nez v0, :cond_1

    return-void

    .line 210
    :cond_1
    iget-object v0, p0, Lskin/support/app/a$a;->mContext:Landroid/content/Context;

    instance-of v0, v0, Landroid/app/Activity;

    if-eqz v0, :cond_2

    iget-object v0, p0, Lskin/support/app/a$a;->egz:Lskin/support/app/a;

    iget-object v1, p0, Lskin/support/app/a$a;->mContext:Landroid/content/Context;

    invoke-static {v0, v1}, Lskin/support/app/a;->a(Lskin/support/app/a;Landroid/content/Context;)Z

    move-result v0

    if-eqz v0, :cond_2

    .line 211
    iget-object v0, p0, Lskin/support/app/a$a;->egz:Lskin/support/app/a;

    iget-object v1, p0, Lskin/support/app/a$a;->mContext:Landroid/content/Context;

    check-cast v1, Landroid/app/Activity;

    invoke-static {v0, v1}, Lskin/support/app/a;->a(Lskin/support/app/a;Landroid/app/Activity;)V

    .line 212
    iget-object v0, p0, Lskin/support/app/a$a;->egz:Lskin/support/app/a;

    iget-object v1, p0, Lskin/support/app/a$a;->mContext:Landroid/content/Context;

    check-cast v1, Landroid/app/Activity;

    invoke-static {v0, v1}, Lskin/support/app/a;->b(Lskin/support/app/a;Landroid/app/Activity;)V

    .line 214
    :cond_2
    iget-object v0, p0, Lskin/support/app/a$a;->egz:Lskin/support/app/a;

    iget-object v1, p0, Lskin/support/app/a$a;->mContext:Landroid/content/Context;

    invoke-static {v0, v1}, Lskin/support/app/a;->b(Lskin/support/app/a;Landroid/content/Context;)Lskin/support/app/c;

    move-result-object v0

    invoke-virtual {v0}, Lskin/support/app/c;->aeq()V

    .line 215
    iget-object v0, p0, Lskin/support/app/a$a;->mContext:Landroid/content/Context;

    instance-of v0, v0, Lskin/support/widget/g;

    if-eqz v0, :cond_3

    .line 216
    iget-object v0, p0, Lskin/support/app/a$a;->mContext:Landroid/content/Context;

    check-cast v0, Lskin/support/widget/g;

    invoke-interface {v0}, Lskin/support/widget/g;->aeq()V

    :cond_3
    const/4 v0, 0x0

    .line 218
    iput-boolean v0, p0, Lskin/support/app/a$a;->egy:Z

    return-void
.end method
