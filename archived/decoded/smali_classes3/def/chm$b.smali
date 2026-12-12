.class final Ldef/chm$b;
.super Ljava/lang/Object;
.source "SignatureImpl.java"

# interfaces
.implements Ldef/chm$a;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ldef/chm;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "b"
.end annotation


# instance fields
.field private ebR:Ljava/lang/ref/SoftReference;


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 212
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 213
    invoke-direct {p0}, Ldef/chm$b;->aXl()[Ljava/lang/String;

    return-void
.end method

.method private aXk()[Ljava/lang/String;
    .locals 1

    .line 233
    iget-object v0, p0, Ldef/chm$b;->ebR:Ljava/lang/ref/SoftReference;

    invoke-virtual {v0}, Ljava/lang/ref/SoftReference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Ljava/lang/String;

    return-object v0
.end method

.method private aXl()[Ljava/lang/String;
    .locals 2

    const/4 v0, 0x3

    .line 237
    new-array v0, v0, [Ljava/lang/String;

    .line 238
    new-instance v1, Ljava/lang/ref/SoftReference;

    invoke-direct {v1, v0}, Ljava/lang/ref/SoftReference;-><init>(Ljava/lang/Object;)V

    iput-object v1, p0, Ldef/chm$b;->ebR:Ljava/lang/ref/SoftReference;

    return-object v0
.end method


# virtual methods
.method public e(ILjava/lang/String;)V
    .locals 1

    .line 225
    invoke-direct {p0}, Ldef/chm$b;->aXk()[Ljava/lang/String;

    move-result-object v0

    if-nez v0, :cond_0

    .line 227
    invoke-direct {p0}, Ldef/chm$b;->aXl()[Ljava/lang/String;

    move-result-object v0

    .line 229
    :cond_0
    aput-object p2, v0, p1

    return-void
.end method

.method public jl(I)Ljava/lang/String;
    .locals 1

    .line 217
    invoke-direct {p0}, Ldef/chm$b;->aXk()[Ljava/lang/String;

    move-result-object v0

    if-nez v0, :cond_0

    const/4 p1, 0x0

    return-object p1

    .line 221
    :cond_0
    aget-object p1, v0, p1

    return-object p1
.end method
