.class Ldef/yv$1;
.super Ljava/lang/Object;
.source "RealPreference.java"

# interfaces
.implements Lio/reactivex/functions/Function;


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
        "Lio/reactivex/functions/Function<",
        "Ljava/lang/String;",
        "TT;>;"
    }
.end annotation


# instance fields
.field final synthetic aRN:Ldef/yv;


# direct methods
.method constructor <init>(Ldef/yv;)V
    .locals 0

    .line 32
    iput-object p1, p0, Ldef/yv$1;->aRN:Ldef/yv;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public synthetic apply(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 32
    check-cast p1, Ljava/lang/String;

    invoke-virtual {p0, p1}, Ldef/yv$1;->bX(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

.method public bX(Ljava/lang/String;)Ljava/lang/Object;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            ")TT;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 34
    iget-object p1, p0, Ldef/yv$1;->aRN:Ldef/yv;

    invoke-virtual {p1}, Ldef/yv;->get()Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method
