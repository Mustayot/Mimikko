.class Ldef/yv$2;
.super Ljava/lang/Object;
.source "RealPreference.java"

# interfaces
.implements Lio/reactivex/functions/Predicate;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Ldef/yv;-><init>(Landroid/content/SharedPreferences;Ljava/lang/String;Ljava/lang/Object;Ldef/yt$a;Lio/reactivex/Observable;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Lio/reactivex/functions/Predicate<",
        "Ljava/lang/String;",
        ">;"
    }
.end annotation


# instance fields
.field final synthetic aRN:Ldef/yv;

.field final synthetic aRO:Ljava/lang/String;


# direct methods
.method constructor <init>(Ldef/yv;Ljava/lang/String;)V
    .locals 0

    .line 26
    iput-object p1, p0, Ldef/yv$2;->aRN:Ldef/yv;

    iput-object p2, p0, Ldef/yv$2;->aRO:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public bY(Ljava/lang/String;)Z
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 28
    iget-object v0, p0, Ldef/yv$2;->aRO:Ljava/lang/String;

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    return p1
.end method

.method public synthetic test(Ljava/lang/Object;)Z
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 26
    check-cast p1, Ljava/lang/String;

    invoke-virtual {p0, p1}, Ldef/yv$2;->bY(Ljava/lang/String;)Z

    move-result p1

    return p1
.end method
