.class public Ldef/att;
.super Ljava/lang/Object;
.source "PostIntent.java"


# static fields
.field public static final bKq:I = -0x1


# instance fields
.field bKr:Ldef/ats;

.field bKs:Landroid/support/v4/app/ActivityOptionsCompat;

.field bKt:I

.field mBundle:Landroid/os/Bundle;

.field mContext:Landroid/content/Context;

.field mEnterAnim:I

.field mFlags:I

.field mPath:Ljava/lang/String;

.field mRequestCode:I

.field mTag:Ljava/lang/Object;

.field mUri:Landroid/net/Uri;


# direct methods
.method public constructor <init>(Ljava/lang/String;)V
    .locals 1
    .param p1    # Ljava/lang/String;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param

    .line 37
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 26
    new-instance v0, Landroid/os/Bundle;

    invoke-direct {v0}, Landroid/os/Bundle;-><init>()V

    iput-object v0, p0, Ldef/att;->mBundle:Landroid/os/Bundle;

    const/4 v0, -0x1

    .line 27
    iput v0, p0, Ldef/att;->mFlags:I

    .line 28
    iput v0, p0, Ldef/att;->mRequestCode:I

    .line 38
    iput-object p1, p0, Ldef/att;->mPath:Ljava/lang/String;

    return-void
.end method

.method public constructor <init>(Ljava/lang/String;Landroid/net/Uri;)V
    .locals 1
    .param p1    # Ljava/lang/String;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param
    .param p2    # Landroid/net/Uri;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param

    .line 41
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 26
    new-instance v0, Landroid/os/Bundle;

    invoke-direct {v0}, Landroid/os/Bundle;-><init>()V

    iput-object v0, p0, Ldef/att;->mBundle:Landroid/os/Bundle;

    const/4 v0, -0x1

    .line 27
    iput v0, p0, Ldef/att;->mFlags:I

    .line 28
    iput v0, p0, Ldef/att;->mRequestCode:I

    .line 42
    iput-object p1, p0, Ldef/att;->mPath:Ljava/lang/String;

    .line 43
    iput-object p2, p0, Ldef/att;->mUri:Landroid/net/Uri;

    return-void
.end method


# virtual methods
.method public Q(Ljava/lang/String;Ljava/lang/String;)Ldef/att;
    .locals 1
    .param p1    # Ljava/lang/String;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param

    .line 56
    iget-object v0, p0, Ldef/att;->mBundle:Landroid/os/Bundle;

    invoke-virtual {v0, p1, p2}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    return-object p0
.end method

.method public XN()V
    .locals 1

    const/4 v0, 0x0

    .line 135
    invoke-virtual {p0, v0}, Ldef/att;->cn(Landroid/content/Context;)V

    return-void
.end method

.method public a(Landroid/content/Context;ILdef/ats;)V
    .locals 0
    .param p1    # Landroid/content/Context;
        .annotation build Landroid/support/annotation/Nullable;
        .end annotation
    .end param
    .param p3    # Ldef/ats;
        .annotation build Landroid/support/annotation/Nullable;
        .end annotation
    .end param

    .line 151
    iput-object p1, p0, Ldef/att;->mContext:Landroid/content/Context;

    .line 152
    iput p2, p0, Ldef/att;->mRequestCode:I

    .line 153
    iput-object p3, p0, Ldef/att;->bKr:Ldef/ats;

    .line 154
    invoke-static {}, Ldef/atr;->XL()Ldef/atr;

    move-result-object p1

    invoke-virtual {p1, p0}, Ldef/atr;->e(Ldef/att;)V

    return-void
.end method

.method public a(Landroid/content/Context;Ldef/ats;)V
    .locals 1
    .param p1    # Landroid/content/Context;
        .annotation build Landroid/support/annotation/Nullable;
        .end annotation
    .end param
    .param p2    # Ldef/ats;
        .annotation build Landroid/support/annotation/Nullable;
        .end annotation
    .end param

    const/4 v0, -0x1

    .line 147
    invoke-virtual {p0, p1, v0, p2}, Ldef/att;->a(Landroid/content/Context;ILdef/ats;)V

    return-void
.end method

.method public am(Ljava/lang/Object;)Ldef/att;
    .locals 0

    .line 51
    iput-object p1, p0, Ldef/att;->mTag:Ljava/lang/Object;

    return-object p0
.end method

.method public b(Landroid/support/v4/app/ActivityOptionsCompat;)Ldef/att;
    .locals 0

    .line 124
    iput-object p1, p0, Ldef/att;->bKs:Landroid/support/v4/app/ActivityOptionsCompat;

    return-object p0
.end method

.method public b(Ljava/lang/String;D)Ldef/att;
    .locals 1
    .param p1    # Ljava/lang/String;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param

    .line 81
    iget-object v0, p0, Ldef/att;->mBundle:Landroid/os/Bundle;

    invoke-virtual {v0, p1, p2, p3}, Landroid/os/Bundle;->putDouble(Ljava/lang/String;D)V

    return-object p0
.end method

.method public b(Ljava/lang/String;[Ljava/lang/CharSequence;)Ldef/att;
    .locals 1
    .param p1    # Ljava/lang/String;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param

    .line 96
    iget-object v0, p0, Ldef/att;->mBundle:Landroid/os/Bundle;

    invoke-virtual {v0, p1, p2}, Landroid/os/Bundle;->putCharSequenceArray(Ljava/lang/String;[Ljava/lang/CharSequence;)V

    return-object p0
.end method

.method public bh(II)Ldef/att;
    .locals 0

    .line 129
    iput p1, p0, Ldef/att;->mEnterAnim:I

    .line 130
    iput p2, p0, Ldef/att;->bKt:I

    return-object p0
.end method

.method public c(Ljava/lang/String;F)Ldef/att;
    .locals 1
    .param p1    # Ljava/lang/String;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param

    .line 76
    iget-object v0, p0, Ldef/att;->mBundle:Landroid/os/Bundle;

    invoke-virtual {v0, p1, p2}, Landroid/os/Bundle;->putFloat(Ljava/lang/String;F)V

    return-object p0
.end method

.method public c(Ljava/lang/String;Landroid/os/Parcelable;)Ldef/att;
    .locals 1
    .param p1    # Ljava/lang/String;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param

    .line 91
    iget-object v0, p0, Ldef/att;->mBundle:Landroid/os/Bundle;

    invoke-virtual {v0, p1, p2}, Landroid/os/Bundle;->putParcelable(Ljava/lang/String;Landroid/os/Parcelable;)V

    return-object p0
.end method

.method public c(Ljava/lang/String;Ljava/lang/CharSequence;)Ldef/att;
    .locals 1
    .param p1    # Ljava/lang/String;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param

    .line 86
    iget-object v0, p0, Ldef/att;->mBundle:Landroid/os/Bundle;

    invoke-virtual {v0, p1, p2}, Landroid/os/Bundle;->putCharSequence(Ljava/lang/String;Ljava/lang/CharSequence;)V

    return-object p0
.end method

.method public cn(Landroid/content/Context;)V
    .locals 1
    .param p1    # Landroid/content/Context;
        .annotation build Landroid/support/annotation/Nullable;
        .end annotation
    .end param

    const/4 v0, -0x1

    .line 139
    invoke-virtual {p0, p1, v0}, Ldef/att;->o(Landroid/content/Context;I)V

    return-void
.end method

.method public f(Ljava/lang/String;Ljava/util/ArrayList;)Ldef/att;
    .locals 1
    .param p1    # Ljava/lang/String;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/util/ArrayList<",
            "Ljava/lang/CharSequence;",
            ">;)",
            "Ldef/att;"
        }
    .end annotation

    .line 101
    iget-object v0, p0, Ldef/att;->mBundle:Landroid/os/Bundle;

    invoke-virtual {v0, p1, p2}, Landroid/os/Bundle;->putCharSequenceArrayList(Ljava/lang/String;Ljava/util/ArrayList;)V

    return-object p0
.end method

.method public g(Ljava/lang/String;J)Ldef/att;
    .locals 1
    .param p1    # Ljava/lang/String;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param

    .line 66
    iget-object v0, p0, Ldef/att;->mBundle:Landroid/os/Bundle;

    invoke-virtual {v0, p1, p2, p3}, Landroid/os/Bundle;->putLong(Ljava/lang/String;J)V

    return-object p0
.end method

.method public g(Ljava/lang/String;Ljava/util/ArrayList;)Ldef/att;
    .locals 1
    .param p1    # Ljava/lang/String;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param
    .param p2    # Ljava/util/ArrayList;
        .annotation build Landroid/support/annotation/Nullable;
        .end annotation
    .end param
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/util/ArrayList<",
            "+",
            "Landroid/os/Parcelable;",
            ">;)",
            "Ldef/att;"
        }
    .end annotation

    .line 106
    iget-object v0, p0, Ldef/att;->mBundle:Landroid/os/Bundle;

    invoke-virtual {v0, p1, p2}, Landroid/os/Bundle;->putParcelableArrayList(Ljava/lang/String;Ljava/util/ArrayList;)V

    return-object p0
.end method

.method public g(Ljava/lang/String;Z)Ldef/att;
    .locals 1
    .param p1    # Ljava/lang/String;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param

    .line 71
    iget-object v0, p0, Ldef/att;->mBundle:Landroid/os/Bundle;

    invoke-virtual {v0, p1, p2}, Landroid/os/Bundle;->putBoolean(Ljava/lang/String;Z)V

    return-object p0
.end method

.method public getPath()Ljava/lang/String;
    .locals 1

    .line 47
    iget-object v0, p0, Ldef/att;->mPath:Ljava/lang/String;

    return-object v0
.end method

.method public jm(I)Ldef/att;
    .locals 0

    .line 112
    iput p1, p0, Ldef/att;->mFlags:I

    return-object p0
.end method

.method public m(Landroid/os/Bundle;)Ldef/att;
    .locals 0

    if-eqz p1, :cond_0

    .line 118
    iput-object p1, p0, Ldef/att;->mBundle:Landroid/os/Bundle;

    :cond_0
    return-object p0
.end method

.method public o(Landroid/content/Context;I)V
    .locals 1
    .param p1    # Landroid/content/Context;
        .annotation build Landroid/support/annotation/Nullable;
        .end annotation
    .end param

    const/4 v0, 0x0

    .line 143
    invoke-virtual {p0, p1, p2, v0}, Ldef/att;->a(Landroid/content/Context;ILdef/ats;)V

    return-void
.end method

.method public p(Ljava/lang/String;I)Ldef/att;
    .locals 1
    .param p1    # Ljava/lang/String;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param

    .line 61
    iget-object v0, p0, Ldef/att;->mBundle:Landroid/os/Bundle;

    invoke-virtual {v0, p1, p2}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    return-object p0
.end method
