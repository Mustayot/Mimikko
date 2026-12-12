.class final Ldef/hn$13;
.super Ljava/lang/Object;
.source "Collectors.java"

# interfaces
.implements Ldef/is;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Ldef/hn;->b(Ldef/kk;)Ldef/hm;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Ldef/is<",
        "[I",
        "Ljava/lang/Integer;",
        ">;"
    }
.end annotation


# direct methods
.method constructor <init>()V
    .locals 0

    .line 386
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public synthetic apply(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    .line 386
    check-cast p1, [I

    invoke-virtual {p0, p1}, Ldef/hn$13;->d([I)Ljava/lang/Integer;

    move-result-object p1

    return-object p1
.end method

.method public d([I)Ljava/lang/Integer;
    .locals 1

    const/4 v0, 0x0

    .line 389
    aget p1, p1, v0

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    return-object p1
.end method
