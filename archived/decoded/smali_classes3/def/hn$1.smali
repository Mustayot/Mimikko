.class final Ldef/hn$1;
.super Ljava/lang/Object;
.source "Collectors.java"

# interfaces
.implements Ldef/js;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ldef/hn;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Ldef/js<",
        "[J>;"
    }
.end annotation


# direct methods
.method constructor <init>()V
    .locals 0

    .line 20
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public synthetic get()Ljava/lang/Object;
    .locals 1

    .line 20
    invoke-virtual {p0}, Ldef/hn$1;->tN()[J

    move-result-object v0

    return-object v0
.end method

.method public tN()[J
    .locals 1

    const/4 v0, 0x2

    .line 23
    new-array v0, v0, [J

    fill-array-data v0, :array_0

    return-object v0

    nop

    :array_0
    .array-data 8
        0x0
        0x0
    .end array-data
.end method
