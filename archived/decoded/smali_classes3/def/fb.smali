.class public final Ldef/fb;
.super Ldef/fj;
.source "Postcard.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Ldef/fb$a;
    }
.end annotation


# instance fields
.field private enterAnim:I

.field private exitAnim:I

.field private flags:I

.field private mBundle:Landroid/os/Bundle;

.field private mD:I

.field private mE:Ldef/fv;

.field private mF:Z

.field private mG:Landroid/os/Bundle;

.field private serializationService:Ldef/fq;

.field private tag:Ljava/lang/Object;

.field private uri:Landroid/net/Uri;


# direct methods
.method public constructor <init>()V
    .locals 1

    const/4 v0, 0x0

    .line 71
    invoke-direct {p0, v0, v0}, Ldef/fb;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public constructor <init>(Ljava/lang/String;Ljava/lang/String;)V
    .locals 1

    const/4 v0, 0x0

    .line 75
    invoke-direct {p0, p1, p2, v0, v0}, Ldef/fb;-><init>(Ljava/lang/String;Ljava/lang/String;Landroid/net/Uri;Landroid/os/Bundle;)V

    return-void
.end method

.method public constructor <init>(Ljava/lang/String;Ljava/lang/String;Landroid/net/Uri;Landroid/os/Bundle;)V
    .locals 1

    .line 78
    invoke-direct {p0}, Ldef/fj;-><init>()V

    const/4 v0, -0x1

    .line 38
    iput v0, p0, Ldef/fb;->flags:I

    const/16 v0, 0x12c

    .line 39
    iput v0, p0, Ldef/fb;->mD:I

    .line 79
    invoke-virtual {p0, p1}, Ldef/fb;->N(Ljava/lang/String;)Ldef/fj;

    .line 80
    invoke-virtual {p0, p2}, Ldef/fb;->O(Ljava/lang/String;)Ldef/fj;

    .line 81
    invoke-virtual {p0, p3}, Ldef/fb;->b(Landroid/net/Uri;)Ldef/fb;

    if-nez p4, :cond_0

    .line 82
    new-instance p4, Landroid/os/Bundle;

    invoke-direct {p4}, Landroid/os/Bundle;-><init>()V

    :cond_0
    iput-object p4, p0, Ldef/fb;->mBundle:Landroid/os/Bundle;

    return-void
.end method


# virtual methods
.method public C(Landroid/content/Context;)Ljava/lang/Object;
    .locals 1

    const/4 v0, 0x0

    .line 140
    invoke-virtual {p0, p1, v0}, Ldef/fb;->a(Landroid/content/Context;Ldef/fi;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

.method public a(Landroid/support/v4/app/ActivityOptionsCompat;)Ldef/fb;
    .locals 0
    .annotation build Landroid/support/annotation/RequiresApi;
        value = 0x10
    .end annotation

    if-eqz p1, :cond_0

    .line 587
    invoke-virtual {p1}, Landroid/support/v4/app/ActivityOptionsCompat;->toBundle()Landroid/os/Bundle;

    move-result-object p1

    iput-object p1, p0, Ldef/fb;->mG:Landroid/os/Bundle;

    :cond_0
    return-object p0
.end method

.method public a(Ldef/fv;)Ldef/fb;
    .locals 0

    .line 66
    iput-object p1, p0, Ldef/fb;->mE:Ldef/fv;

    return-object p0
.end method

.method public a(Ljava/lang/String;B)Ldef/fb;
    .locals 1
    .param p1    # Ljava/lang/String;
        .annotation build Landroid/support/annotation/Nullable;
        .end annotation
    .end param

    .line 337
    iget-object v0, p0, Ldef/fb;->mBundle:Landroid/os/Bundle;

    invoke-virtual {v0, p1, p2}, Landroid/os/Bundle;->putByte(Ljava/lang/String;B)V

    return-object p0
.end method

.method public a(Ljava/lang/String;C)Ldef/fb;
    .locals 1
    .param p1    # Ljava/lang/String;
        .annotation build Landroid/support/annotation/Nullable;
        .end annotation
    .end param

    .line 350
    iget-object v0, p0, Ldef/fb;->mBundle:Landroid/os/Bundle;

    invoke-virtual {v0, p1, p2}, Landroid/os/Bundle;->putChar(Ljava/lang/String;C)V

    return-object p0
.end method

.method public a(Ljava/lang/String;D)Ldef/fb;
    .locals 1
    .param p1    # Ljava/lang/String;
        .annotation build Landroid/support/annotation/Nullable;
        .end annotation
    .end param

    .line 324
    iget-object v0, p0, Ldef/fb;->mBundle:Landroid/os/Bundle;

    invoke-virtual {v0, p1, p2, p3}, Landroid/os/Bundle;->putDouble(Ljava/lang/String;D)V

    return-object p0
.end method

.method public a(Ljava/lang/String;J)Ldef/fb;
    .locals 1
    .param p1    # Ljava/lang/String;
        .annotation build Landroid/support/annotation/Nullable;
        .end annotation
    .end param

    .line 311
    iget-object v0, p0, Ldef/fb;->mBundle:Landroid/os/Bundle;

    invoke-virtual {v0, p1, p2, p3}, Landroid/os/Bundle;->putLong(Ljava/lang/String;J)V

    return-object p0
.end method

.method public a(Ljava/lang/String;Landroid/util/SparseArray;)Ldef/fb;
    .locals 1
    .param p1    # Ljava/lang/String;
        .annotation build Landroid/support/annotation/Nullable;
        .end annotation
    .end param
    .param p2    # Landroid/util/SparseArray;
        .annotation build Landroid/support/annotation/Nullable;
        .end annotation
    .end param
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Landroid/util/SparseArray<",
            "+",
            "Landroid/os/Parcelable;",
            ">;)",
            "Ldef/fb;"
        }
    .end annotation

    .line 431
    iget-object v0, p0, Ldef/fb;->mBundle:Landroid/os/Bundle;

    invoke-virtual {v0, p1, p2}, Landroid/os/Bundle;->putSparseParcelableArray(Ljava/lang/String;Landroid/util/SparseArray;)V

    return-object p0
.end method

.method public a(Ljava/lang/String;Ljava/io/Serializable;)Ldef/fb;
    .locals 1
    .param p1    # Ljava/lang/String;
        .annotation build Landroid/support/annotation/Nullable;
        .end annotation
    .end param
    .param p2    # Ljava/io/Serializable;
        .annotation build Landroid/support/annotation/Nullable;
        .end annotation
    .end param

    .line 483
    iget-object v0, p0, Ldef/fb;->mBundle:Landroid/os/Bundle;

    invoke-virtual {v0, p1, p2}, Landroid/os/Bundle;->putSerializable(Ljava/lang/String;Ljava/io/Serializable;)V

    return-object p0
.end method

.method public a(Ljava/lang/String;Ljava/lang/CharSequence;)Ldef/fb;
    .locals 1
    .param p1    # Ljava/lang/String;
        .annotation build Landroid/support/annotation/Nullable;
        .end annotation
    .end param
    .param p2    # Ljava/lang/CharSequence;
        .annotation build Landroid/support/annotation/Nullable;
        .end annotation
    .end param

    .line 376
    iget-object v0, p0, Ldef/fb;->mBundle:Landroid/os/Bundle;

    invoke-virtual {v0, p1, p2}, Landroid/os/Bundle;->putCharSequence(Ljava/lang/String;Ljava/lang/CharSequence;)V

    return-object p0
.end method

.method public a(Ljava/lang/String;Ljava/util/ArrayList;)Ldef/fb;
    .locals 1
    .param p1    # Ljava/lang/String;
        .annotation build Landroid/support/annotation/Nullable;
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
            "Ldef/fb;"
        }
    .end annotation

    .line 417
    iget-object v0, p0, Ldef/fb;->mBundle:Landroid/os/Bundle;

    invoke-virtual {v0, p1, p2}, Landroid/os/Bundle;->putParcelableArrayList(Ljava/lang/String;Ljava/util/ArrayList;)V

    return-object p0
.end method

.method public a(Ljava/lang/String;S)Ldef/fb;
    .locals 1
    .param p1    # Ljava/lang/String;
        .annotation build Landroid/support/annotation/Nullable;
        .end annotation
    .end param

    .line 285
    iget-object v0, p0, Ldef/fb;->mBundle:Landroid/os/Bundle;

    invoke-virtual {v0, p1, p2}, Landroid/os/Bundle;->putShort(Ljava/lang/String;S)V

    return-object p0
.end method

.method public a(Ljava/lang/String;[C)Ldef/fb;
    .locals 1
    .param p1    # Ljava/lang/String;
        .annotation build Landroid/support/annotation/Nullable;
        .end annotation
    .end param
    .param p2    # [C
        .annotation build Landroid/support/annotation/Nullable;
        .end annotation
    .end param

    .line 522
    iget-object v0, p0, Ldef/fb;->mBundle:Landroid/os/Bundle;

    invoke-virtual {v0, p1, p2}, Landroid/os/Bundle;->putCharArray(Ljava/lang/String;[C)V

    return-object p0
.end method

.method public a(Ljava/lang/String;[F)Ldef/fb;
    .locals 1
    .param p1    # Ljava/lang/String;
        .annotation build Landroid/support/annotation/Nullable;
        .end annotation
    .end param
    .param p2    # [F
        .annotation build Landroid/support/annotation/Nullable;
        .end annotation
    .end param

    .line 535
    iget-object v0, p0, Ldef/fb;->mBundle:Landroid/os/Bundle;

    invoke-virtual {v0, p1, p2}, Landroid/os/Bundle;->putFloatArray(Ljava/lang/String;[F)V

    return-object p0
.end method

.method public a(Ljava/lang/String;[Landroid/os/Parcelable;)Ldef/fb;
    .locals 1
    .param p1    # Ljava/lang/String;
        .annotation build Landroid/support/annotation/Nullable;
        .end annotation
    .end param
    .param p2    # [Landroid/os/Parcelable;
        .annotation build Landroid/support/annotation/Nullable;
        .end annotation
    .end param

    .line 403
    iget-object v0, p0, Ldef/fb;->mBundle:Landroid/os/Bundle;

    invoke-virtual {v0, p1, p2}, Landroid/os/Bundle;->putParcelableArray(Ljava/lang/String;[Landroid/os/Parcelable;)V

    return-object p0
.end method

.method public a(Ljava/lang/String;[Ljava/lang/CharSequence;)Ldef/fb;
    .locals 1
    .param p1    # Ljava/lang/String;
        .annotation build Landroid/support/annotation/Nullable;
        .end annotation
    .end param
    .param p2    # [Ljava/lang/CharSequence;
        .annotation build Landroid/support/annotation/Nullable;
        .end annotation
    .end param

    .line 548
    iget-object v0, p0, Ldef/fb;->mBundle:Landroid/os/Bundle;

    invoke-virtual {v0, p1, p2}, Landroid/os/Bundle;->putCharSequenceArray(Ljava/lang/String;[Ljava/lang/CharSequence;)V

    return-object p0
.end method

.method public a(Ljava/lang/String;[S)Ldef/fb;
    .locals 1
    .param p1    # Ljava/lang/String;
        .annotation build Landroid/support/annotation/Nullable;
        .end annotation
    .end param
    .param p2    # [S
        .annotation build Landroid/support/annotation/Nullable;
        .end annotation
    .end param

    .line 509
    iget-object v0, p0, Ldef/fb;->mBundle:Landroid/os/Bundle;

    invoke-virtual {v0, p1, p2}, Landroid/os/Bundle;->putShortArray(Ljava/lang/String;[S)V

    return-object p0
.end method

.method public a(Landroid/content/Context;Ldef/fi;)Ljava/lang/Object;
    .locals 2

    .line 149
    invoke-static {}, Ldef/ga;->ff()Ldef/ga;

    move-result-object v0

    const/4 v1, -0x1

    invoke-virtual {v0, p1, p0, v1, p2}, Ldef/ga;->a(Landroid/content/Context;Ldef/fb;ILdef/fi;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

.method public a(Landroid/app/Activity;ILdef/fi;)V
    .locals 1

    .line 169
    invoke-static {}, Ldef/ga;->ff()Ldef/ga;

    move-result-object v0

    invoke-virtual {v0, p1, p0, p2, p3}, Ldef/ga;->a(Landroid/content/Context;Ldef/fb;ILdef/fi;)Ljava/lang/Object;

    return-void
.end method

.method public b(Landroid/net/Uri;)Ldef/fb;
    .locals 0

    .line 122
    iput-object p1, p0, Ldef/fb;->uri:Landroid/net/Uri;

    return-object p0
.end method

.method public b(Ljava/lang/String;F)Ldef/fb;
    .locals 1
    .param p1    # Ljava/lang/String;
        .annotation build Landroid/support/annotation/Nullable;
        .end annotation
    .end param

    .line 363
    iget-object v0, p0, Ldef/fb;->mBundle:Landroid/os/Bundle;

    invoke-virtual {v0, p1, p2}, Landroid/os/Bundle;->putFloat(Ljava/lang/String;F)V

    return-object p0
.end method

.method public b(Ljava/lang/String;Landroid/os/Bundle;)Ldef/fb;
    .locals 1
    .param p1    # Ljava/lang/String;
        .annotation build Landroid/support/annotation/Nullable;
        .end annotation
    .end param
    .param p2    # Landroid/os/Bundle;
        .annotation build Landroid/support/annotation/Nullable;
        .end annotation
    .end param

    .line 561
    iget-object v0, p0, Ldef/fb;->mBundle:Landroid/os/Bundle;

    invoke-virtual {v0, p1, p2}, Landroid/os/Bundle;->putBundle(Ljava/lang/String;Landroid/os/Bundle;)V

    return-object p0
.end method

.method public b(Ljava/lang/String;Landroid/os/Parcelable;)Ldef/fb;
    .locals 1
    .param p1    # Ljava/lang/String;
        .annotation build Landroid/support/annotation/Nullable;
        .end annotation
    .end param
    .param p2    # Landroid/os/Parcelable;
        .annotation build Landroid/support/annotation/Nullable;
        .end annotation
    .end param

    .line 389
    iget-object v0, p0, Ldef/fb;->mBundle:Landroid/os/Bundle;

    invoke-virtual {v0, p1, p2}, Landroid/os/Bundle;->putParcelable(Ljava/lang/String;Landroid/os/Parcelable;)V

    return-object p0
.end method

.method public b(Ljava/lang/String;Ljava/util/ArrayList;)Ldef/fb;
    .locals 1
    .param p1    # Ljava/lang/String;
        .annotation build Landroid/support/annotation/Nullable;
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
            "Ljava/lang/Integer;",
            ">;)",
            "Ldef/fb;"
        }
    .end annotation

    .line 444
    iget-object v0, p0, Ldef/fb;->mBundle:Landroid/os/Bundle;

    invoke-virtual {v0, p1, p2}, Landroid/os/Bundle;->putIntegerArrayList(Ljava/lang/String;Ljava/util/ArrayList;)V

    return-object p0
.end method

.method public b(Ljava/lang/String;[B)Ldef/fb;
    .locals 1
    .param p1    # Ljava/lang/String;
        .annotation build Landroid/support/annotation/Nullable;
        .end annotation
    .end param
    .param p2    # [B
        .annotation build Landroid/support/annotation/Nullable;
        .end annotation
    .end param

    .line 496
    iget-object v0, p0, Ldef/fb;->mBundle:Landroid/os/Bundle;

    invoke-virtual {v0, p1, p2}, Landroid/os/Bundle;->putByteArray(Ljava/lang/String;[B)V

    return-object p0
.end method

.method public b(Landroid/app/Activity;I)V
    .locals 1

    const/4 v0, 0x0

    .line 159
    invoke-virtual {p0, p1, p2, v0}, Ldef/fb;->a(Landroid/app/Activity;ILdef/fi;)V

    return-void
.end method

.method public c(Landroid/os/Bundle;)Ldef/fb;
    .locals 0

    if-eqz p1, :cond_0

    .line 187
    iput-object p1, p0, Ldef/fb;->mBundle:Landroid/os/Bundle;

    :cond_0
    return-object p0
.end method

.method public c(Ljava/lang/String;Ljava/util/ArrayList;)Ldef/fb;
    .locals 1
    .param p1    # Ljava/lang/String;
        .annotation build Landroid/support/annotation/Nullable;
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
            "Ljava/lang/String;",
            ">;)",
            "Ldef/fb;"
        }
    .end annotation

    .line 457
    iget-object v0, p0, Ldef/fb;->mBundle:Landroid/os/Bundle;

    invoke-virtual {v0, p1, p2}, Landroid/os/Bundle;->putStringArrayList(Ljava/lang/String;Ljava/util/ArrayList;)V

    return-object p0
.end method

.method public c(Ljava/lang/String;Z)Ldef/fb;
    .locals 1
    .param p1    # Ljava/lang/String;
        .annotation build Landroid/support/annotation/Nullable;
        .end annotation
    .end param

    .line 272
    iget-object v0, p0, Ldef/fb;->mBundle:Landroid/os/Bundle;

    invoke-virtual {v0, p1, p2}, Landroid/os/Bundle;->putBoolean(Ljava/lang/String;Z)V

    return-object p0
.end method

.method public d(Ljava/lang/String;Ljava/lang/Object;)Ldef/fb;
    .locals 2
    .param p1    # Ljava/lang/String;
        .annotation build Landroid/support/annotation/Nullable;
        .end annotation
    .end param
    .param p2    # Ljava/lang/Object;
        .annotation build Landroid/support/annotation/Nullable;
        .end annotation
    .end param

    .line 243
    invoke-static {}, Ldef/ga;->ff()Ldef/ga;

    move-result-object v0

    const-class v1, Ldef/fq;

    invoke-virtual {v0, v1}, Ldef/ga;->n(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ldef/fq;

    iput-object v0, p0, Ldef/fb;->serializationService:Ldef/fq;

    .line 244
    iget-object v0, p0, Ldef/fb;->mBundle:Landroid/os/Bundle;

    iget-object v1, p0, Ldef/fb;->serializationService:Ldef/fq;

    invoke-interface {v1, p2}, Ldef/fq;->n(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {v0, p1, p2}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    return-object p0
.end method

.method public d(Ljava/lang/String;Ljava/util/ArrayList;)Ldef/fb;
    .locals 1
    .param p1    # Ljava/lang/String;
        .annotation build Landroid/support/annotation/Nullable;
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
            "Ljava/lang/CharSequence;",
            ">;)",
            "Ldef/fb;"
        }
    .end annotation

    .line 470
    iget-object v0, p0, Ldef/fb;->mBundle:Landroid/os/Bundle;

    invoke-virtual {v0, p1, p2}, Landroid/os/Bundle;->putCharSequenceArrayList(Ljava/lang/String;Ljava/util/ArrayList;)V

    return-object p0
.end method

.method public e(II)Ldef/fb;
    .locals 0

    .line 573
    iput p1, p0, Ldef/fb;->enterAnim:I

    .line 574
    iput p2, p0, Ldef/fb;->exitAnim:I

    return-object p0
.end method

.method public eL()Landroid/os/Bundle;
    .locals 1

    .line 50
    iget-object v0, p0, Ldef/fb;->mG:Landroid/os/Bundle;

    return-object v0
.end method

.method public eM()I
    .locals 1

    .line 54
    iget v0, p0, Ldef/fb;->enterAnim:I

    return v0
.end method

.method public eN()I
    .locals 1

    .line 58
    iget v0, p0, Ldef/fb;->exitAnim:I

    return v0
.end method

.method public eO()Ldef/fv;
    .locals 1

    .line 62
    iget-object v0, p0, Ldef/fb;->mE:Ldef/fv;

    return-object v0
.end method

.method public eP()Z
    .locals 1

    .line 86
    iget-boolean v0, p0, Ldef/fb;->mF:Z

    return v0
.end method

.method public eQ()Ljava/lang/Object;
    .locals 1

    const/4 v0, 0x0

    .line 131
    invoke-virtual {p0, v0}, Ldef/fb;->C(Landroid/content/Context;)Ljava/lang/Object;

    move-result-object v0

    return-object v0
.end method

.method public eR()Ldef/fb;
    .locals 1

    const/4 v0, 0x1

    .line 178
    iput-boolean v0, p0, Ldef/fb;->mF:Z

    return-object p0
.end method

.method public getExtras()Landroid/os/Bundle;
    .locals 1

    .line 99
    iget-object v0, p0, Ldef/fb;->mBundle:Landroid/os/Bundle;

    return-object v0
.end method

.method public getFlags()I
    .locals 1

    .line 232
    iget v0, p0, Ldef/fb;->flags:I

    return v0
.end method

.method public getTag()Ljava/lang/Object;
    .locals 1

    .line 90
    iget-object v0, p0, Ldef/fb;->tag:Ljava/lang/Object;

    return-object v0
.end method

.method public getTimeout()I
    .locals 1

    .line 103
    iget v0, p0, Ldef/fb;->mD:I

    return v0
.end method

.method public getUri()Landroid/net/Uri;
    .locals 1

    .line 118
    iget-object v0, p0, Ldef/fb;->uri:Landroid/net/Uri;

    return-object v0
.end method

.method public i(Ljava/lang/String;I)Ldef/fb;
    .locals 1
    .param p1    # Ljava/lang/String;
        .annotation build Landroid/support/annotation/Nullable;
        .end annotation
    .end param

    .line 298
    iget-object v0, p0, Ldef/fb;->mBundle:Landroid/os/Bundle;

    invoke-virtual {v0, p1, p2}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    return-object p0
.end method

.method public l(Ljava/lang/String;Ljava/lang/String;)Ldef/fb;
    .locals 1
    .param p1    # Ljava/lang/String;
        .annotation build Landroid/support/annotation/Nullable;
        .end annotation
    .end param
    .param p2    # Ljava/lang/String;
        .annotation build Landroid/support/annotation/Nullable;
        .end annotation
    .end param

    .line 259
    iget-object v0, p0, Ldef/fb;->mBundle:Landroid/os/Bundle;

    invoke-virtual {v0, p1, p2}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    return-object p0
.end method

.method public m(Ljava/lang/Object;)Ldef/fb;
    .locals 0

    .line 94
    iput-object p1, p0, Ldef/fb;->tag:Ljava/lang/Object;

    return-object p0
.end method

.method public toString()Ljava/lang/String;
    .locals 2

    .line 594
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "Postcard{uri="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Ldef/fb;->uri:Landroid/net/Uri;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, ", tag="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Ldef/fb;->tag:Ljava/lang/Object;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, ", mBundle="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Ldef/fb;->mBundle:Landroid/os/Bundle;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, ", flags="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Ldef/fb;->flags:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", timeout="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Ldef/fb;->mD:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", provider="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Ldef/fb;->mE:Ldef/fv;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, ", greenChannel="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean v1, p0, Ldef/fb;->mF:Z

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v1, ", optionsCompat="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Ldef/fb;->mG:Landroid/os/Bundle;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, ", enterAnim="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Ldef/fb;->enterAnim:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", exitAnim="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Ldef/fb;->exitAnim:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, "}\n"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 606
    invoke-super {p0}, Ldef/fj;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public y(I)Ldef/fb;
    .locals 0

    .line 113
    iput p1, p0, Ldef/fb;->mD:I

    return-object p0
.end method

.method public z(I)Ldef/fb;
    .locals 0

    .line 227
    iput p1, p0, Ldef/fb;->flags:I

    return-object p0
.end method
