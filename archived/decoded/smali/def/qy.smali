.class public abstract Ldef/qy;
.super Ldef/qk;
.source "ViewTarget.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Ldef/qy$a;
    }
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "<T:",
        "Landroid/view/View;",
        "Z:",
        "Ljava/lang/Object;",
        ">",
        "Ldef/qk<",
        "TZ;>;"
    }
.end annotation


# static fields
.field private static final TAG:Ljava/lang/String; = "ViewTarget"

.field private static aJa:Z

.field private static aJb:Ljava/lang/Integer;
    .annotation build Landroid/support/annotation/Nullable;
    .end annotation
.end field


# instance fields
.field private final aJc:Ldef/qy$a;

.field private aJd:Landroid/view/View$OnAttachStateChangeListener;
    .annotation build Landroid/support/annotation/Nullable;
    .end annotation
.end field

.field private aJe:Z

.field private aJf:Z

.field protected final view:Landroid/view/View;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "TT;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>(Landroid/view/View;)V
    .locals 1
    .param p1    # Landroid/view/View;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TT;)V"
        }
    .end annotation

    .line 60
    invoke-direct {p0}, Ldef/qk;-><init>()V

    .line 61
    invoke-static {p1}, Ldef/rx;->checkNotNull(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/view/View;

    iput-object v0, p0, Ldef/qy;->view:Landroid/view/View;

    .line 62
    new-instance v0, Ldef/qy$a;

    invoke-direct {v0, p1}, Ldef/qy$a;-><init>(Landroid/view/View;)V

    iput-object v0, p0, Ldef/qy;->aJc:Ldef/qy$a;

    return-void
.end method

.method public constructor <init>(Landroid/view/View;Z)V
    .locals 0
    .param p1    # Landroid/view/View;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TT;Z)V"
        }
    .end annotation

    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .line 80
    invoke-direct {p0, p1}, Ldef/qy;-><init>(Landroid/view/View;)V

    if-eqz p2, :cond_0

    .line 82
    invoke-virtual {p0}, Ldef/qy;->Bq()Ldef/qy;

    :cond_0
    return-void
.end method

.method private Br()V
    .locals 2

    .line 178
    iget-object v0, p0, Ldef/qy;->aJd:Landroid/view/View$OnAttachStateChangeListener;

    if-eqz v0, :cond_1

    iget-boolean v0, p0, Ldef/qy;->aJf:Z

    if-eqz v0, :cond_0

    goto :goto_0

    .line 182
    :cond_0
    iget-object v0, p0, Ldef/qy;->view:Landroid/view/View;

    iget-object v1, p0, Ldef/qy;->aJd:Landroid/view/View$OnAttachStateChangeListener;

    invoke-virtual {v0, v1}, Landroid/view/View;->addOnAttachStateChangeListener(Landroid/view/View$OnAttachStateChangeListener;)V

    const/4 v0, 0x1

    .line 183
    iput-boolean v0, p0, Ldef/qy;->aJf:Z

    return-void

    :cond_1
    :goto_0
    return-void
.end method

.method private Bs()V
    .locals 2

    .line 187
    iget-object v0, p0, Ldef/qy;->aJd:Landroid/view/View$OnAttachStateChangeListener;

    if-eqz v0, :cond_1

    iget-boolean v0, p0, Ldef/qy;->aJf:Z

    if-nez v0, :cond_0

    goto :goto_0

    .line 191
    :cond_0
    iget-object v0, p0, Ldef/qy;->view:Landroid/view/View;

    iget-object v1, p0, Ldef/qy;->aJd:Landroid/view/View$OnAttachStateChangeListener;

    invoke-virtual {v0, v1}, Landroid/view/View;->removeOnAttachStateChangeListener(Landroid/view/View$OnAttachStateChangeListener;)V

    const/4 v0, 0x0

    .line 192
    iput-boolean v0, p0, Ldef/qy;->aJf:Z

    return-void

    :cond_1
    :goto_0
    return-void
.end method

.method public static cZ(I)V
    .locals 1

    .line 316
    sget-object v0, Ldef/qy;->aJb:Ljava/lang/Integer;

    if-nez v0, :cond_0

    sget-boolean v0, Ldef/qy;->aJa:Z

    if-nez v0, :cond_0

    .line 320
    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    sput-object p0, Ldef/qy;->aJb:Ljava/lang/Integer;

    return-void

    .line 317
    :cond_0
    new-instance p0, Ljava/lang/IllegalArgumentException;

    const-string v0, "You cannot set the tag id more than once or change the tag id after the first request has been made"

    invoke-direct {p0, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method private getTag()Ljava/lang/Object;
    .locals 2
    .annotation build Landroid/support/annotation/Nullable;
    .end annotation

    .line 288
    sget-object v0, Ldef/qy;->aJb:Ljava/lang/Integer;

    if-nez v0, :cond_0

    .line 289
    iget-object v0, p0, Ldef/qy;->view:Landroid/view/View;

    invoke-virtual {v0}, Landroid/view/View;->getTag()Ljava/lang/Object;

    move-result-object v0

    return-object v0

    .line 291
    :cond_0
    iget-object v0, p0, Ldef/qy;->view:Landroid/view/View;

    sget-object v1, Ldef/qy;->aJb:Ljava/lang/Integer;

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/view/View;->getTag(I)Ljava/lang/Object;

    move-result-object v0

    return-object v0
.end method

.method private setTag(Ljava/lang/Object;)V
    .locals 2
    .param p1    # Ljava/lang/Object;
        .annotation build Landroid/support/annotation/Nullable;
        .end annotation
    .end param

    .line 278
    sget-object v0, Ldef/qy;->aJb:Ljava/lang/Integer;

    if-nez v0, :cond_0

    const/4 v0, 0x1

    .line 279
    sput-boolean v0, Ldef/qy;->aJa:Z

    .line 280
    iget-object v0, p0, Ldef/qy;->view:Landroid/view/View;

    invoke-virtual {v0, p1}, Landroid/view/View;->setTag(Ljava/lang/Object;)V

    goto :goto_0

    .line 282
    :cond_0
    iget-object v0, p0, Ldef/qy;->view:Landroid/view/View;

    sget-object v1, Ldef/qy;->aJb:Ljava/lang/Integer;

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v1

    invoke-virtual {v0, v1, p1}, Landroid/view/View;->setTag(ILjava/lang/Object;)V

    :goto_0
    return-void
.end method


# virtual methods
.method public Ai()Lcom/bumptech/glide/request/c;
    .locals 2
    .annotation build Landroid/support/annotation/Nullable;
    .end annotation

    .line 259
    invoke-direct {p0}, Ldef/qy;->getTag()Ljava/lang/Object;

    move-result-object v0

    if-eqz v0, :cond_1

    .line 262
    instance-of v1, v0, Lcom/bumptech/glide/request/c;

    if-eqz v1, :cond_0

    .line 263
    check-cast v0, Lcom/bumptech/glide/request/c;

    goto :goto_0

    .line 265
    :cond_0
    new-instance v0, Ljava/lang/IllegalArgumentException;

    const-string v1, "You must not call setTag() on a view Glide is targeting"

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_1
    const/4 v0, 0x0

    :goto_0
    return-object v0
.end method

.method public final Bn()Ldef/qy;
    .locals 1
    .annotation build Landroid/support/annotation/NonNull;
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ldef/qy<",
            "TT;TZ;>;"
        }
    .end annotation

    .line 108
    iget-object v0, p0, Ldef/qy;->aJd:Landroid/view/View$OnAttachStateChangeListener;

    if-eqz v0, :cond_0

    return-object p0

    .line 111
    :cond_0
    new-instance v0, Ldef/qy$1;

    invoke-direct {v0, p0}, Ldef/qy$1;-><init>(Ldef/qy;)V

    iput-object v0, p0, Ldef/qy;->aJd:Landroid/view/View$OnAttachStateChangeListener;

    .line 122
    invoke-direct {p0}, Ldef/qy;->Br()V

    return-object p0
.end method

.method Bo()V
    .locals 2

    .line 128
    invoke-virtual {p0}, Ldef/qy;->Ai()Lcom/bumptech/glide/request/c;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 129
    invoke-interface {v0}, Lcom/bumptech/glide/request/c;->isPaused()Z

    move-result v1

    if-eqz v1, :cond_0

    .line 130
    invoke-interface {v0}, Lcom/bumptech/glide/request/c;->begin()V

    :cond_0
    return-void
.end method

.method Bp()V
    .locals 2

    .line 136
    invoke-virtual {p0}, Ldef/qy;->Ai()Lcom/bumptech/glide/request/c;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 137
    invoke-interface {v0}, Lcom/bumptech/glide/request/c;->isCancelled()Z

    move-result v1

    if-nez v1, :cond_0

    invoke-interface {v0}, Lcom/bumptech/glide/request/c;->isPaused()Z

    move-result v1

    if-nez v1, :cond_0

    const/4 v1, 0x1

    .line 138
    iput-boolean v1, p0, Ldef/qy;->aJe:Z

    .line 139
    invoke-interface {v0}, Lcom/bumptech/glide/request/c;->pause()V

    const/4 v0, 0x0

    .line 140
    iput-boolean v0, p0, Ldef/qy;->aJe:Z

    :cond_0
    return-void
.end method

.method public final Bq()Ldef/qy;
    .locals 2
    .annotation build Landroid/support/annotation/NonNull;
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ldef/qy<",
            "TT;TZ;>;"
        }
    .end annotation

    .line 166
    iget-object v0, p0, Ldef/qy;->aJc:Ldef/qy$a;

    const/4 v1, 0x1

    iput-boolean v1, v0, Ldef/qy$a;->aJj:Z

    return-object p0
.end method

.method public a(Ldef/qv;)V
    .locals 1
    .param p1    # Ldef/qv;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param
    .annotation build Landroid/support/annotation/CallSuper;
    .end annotation

    .line 215
    iget-object v0, p0, Ldef/qy;->aJc:Ldef/qy$a;

    invoke-virtual {v0, p1}, Ldef/qy$a;->a(Ldef/qv;)V

    return-void
.end method

.method public b(Ldef/qv;)V
    .locals 1
    .param p1    # Ldef/qv;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param
    .annotation build Landroid/support/annotation/CallSuper;
    .end annotation

    .line 221
    iget-object v0, p0, Ldef/qy;->aJc:Ldef/qy$a;

    invoke-virtual {v0, p1}, Ldef/qy$a;->b(Ldef/qv;)V

    return-void
.end method

.method public getView()Landroid/view/View;
    .locals 1
    .annotation build Landroid/support/annotation/NonNull;
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()TT;"
        }
    .end annotation

    .line 200
    iget-object v0, p0, Ldef/qy;->view:Landroid/view/View;

    return-object v0
.end method

.method public i(Landroid/graphics/drawable/Drawable;)V
    .locals 0
    .param p1    # Landroid/graphics/drawable/Drawable;
        .annotation build Landroid/support/annotation/Nullable;
        .end annotation
    .end param
    .annotation build Landroid/support/annotation/CallSuper;
    .end annotation

    .line 227
    invoke-super {p0, p1}, Ldef/qk;->i(Landroid/graphics/drawable/Drawable;)V

    .line 228
    iget-object p1, p0, Ldef/qy;->aJc:Ldef/qy$a;

    invoke-virtual {p1}, Ldef/qy$a;->Bu()V

    .line 230
    iget-boolean p1, p0, Ldef/qy;->aJe:Z

    if-nez p1, :cond_0

    .line 231
    invoke-direct {p0}, Ldef/qy;->Bs()V

    :cond_0
    return-void
.end method

.method public j(Landroid/graphics/drawable/Drawable;)V
    .locals 0
    .param p1    # Landroid/graphics/drawable/Drawable;
        .annotation build Landroid/support/annotation/Nullable;
        .end annotation
    .end param
    .annotation build Landroid/support/annotation/CallSuper;
    .end annotation

    .line 173
    invoke-super {p0, p1}, Ldef/qk;->j(Landroid/graphics/drawable/Drawable;)V

    .line 174
    invoke-direct {p0}, Ldef/qy;->Br()V

    return-void
.end method

.method public k(Lcom/bumptech/glide/request/c;)V
    .locals 0
    .param p1    # Lcom/bumptech/glide/request/c;
        .annotation build Landroid/support/annotation/Nullable;
        .end annotation
    .end param

    .line 242
    invoke-direct {p0, p1}, Ldef/qy;->setTag(Ljava/lang/Object;)V

    return-void
.end method

.method public toString()Ljava/lang/String;
    .locals 2

    .line 274
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "Target for: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Ldef/qy;->view:Landroid/view/View;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
