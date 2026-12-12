.class public final Ldef/mn;
.super Ljava/lang/Object;
.source "ByteArrayAdapter.java"

# interfaces
.implements Ldef/mh;


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Ldef/mh<",
        "[B>;"
    }
.end annotation


# static fields
.field private static final TAG:Ljava/lang/String; = "ByteArrayPool"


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
    check-cast p1, [B

    invoke-virtual {p0, p1}, Ldef/mn;->s([B)I

    move-result p1

    return p1
.end method

.method public synthetic bY(I)Ljava/lang/Object;
    .locals 0

    .line 6
    invoke-virtual {p0, p1}, Ldef/mn;->cv(I)[B

    move-result-object p1

    return-object p1
.end method

.method public cv(I)[B
    .locals 0

    .line 22
    new-array p1, p1, [B

    return-object p1
.end method

.method public getTag()Ljava/lang/String;
    .locals 1

    const-string v0, "ByteArrayPool"

    return-object v0
.end method

.method public s([B)I
    .locals 0

    .line 17
    array-length p1, p1

    return p1
.end method

.method public xY()I
    .locals 1

    const/4 v0, 0x1

    return v0
.end method
