.class public final Ldef/mp;
.super Ljava/lang/Object;
.source "IntegerArrayAdapter.java"

# interfaces
.implements Ldef/mh;


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Ldef/mh<",
        "[I>;"
    }
.end annotation


# static fields
.field private static final TAG:Ljava/lang/String; = "IntegerArrayPool"


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 7
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public synthetic J(Ljava/lang/Object;)I
    .locals 0

    .line 6
    check-cast p1, [I

    invoke-virtual {p0, p1}, Ldef/mp;->h([I)I

    move-result p1

    return p1
.end method

.method public synthetic bY(I)Ljava/lang/Object;
    .locals 0

    .line 6
    invoke-virtual {p0, p1}, Ldef/mp;->cb(I)[I

    move-result-object p1

    return-object p1
.end method

.method public cb(I)[I
    .locals 0

    .line 22
    new-array p1, p1, [I

    return-object p1
.end method

.method public getTag()Ljava/lang/String;
    .locals 1

    const-string v0, "IntegerArrayPool"

    return-object v0
.end method

.method public h([I)I
    .locals 0

    .line 17
    array-length p1, p1

    return p1
.end method

.method public xY()I
    .locals 1

    const/4 v0, 0x4

    return v0
.end method
