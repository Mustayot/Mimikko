.class Ldef/yw$1;
.super Ljava/lang/Object;
.source "RxSharedPreferences.java"

# interfaces
.implements Lio/reactivex/ObservableOnSubscribe;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Ldef/yw;-><init>(Landroid/content/SharedPreferences;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Lio/reactivex/ObservableOnSubscribe<",
        "Ljava/lang/String;",
        ">;"
    }
.end annotation


# instance fields
.field final synthetic aRU:Landroid/content/SharedPreferences;

.field final synthetic aRV:Ldef/yw;


# direct methods
.method constructor <init>(Ldef/yw;Landroid/content/SharedPreferences;)V
    .locals 0

    .line 38
    iput-object p1, p0, Ldef/yw$1;->aRV:Ldef/yw;

    iput-object p2, p0, Ldef/yw$1;->aRU:Landroid/content/SharedPreferences;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public subscribe(Lio/reactivex/ObservableEmitter;)V
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lio/reactivex/ObservableEmitter<",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 40
    new-instance v0, Ldef/yw$1$1;

    invoke-direct {v0, p0, p1}, Ldef/yw$1$1;-><init>(Ldef/yw$1;Lio/reactivex/ObservableEmitter;)V

    .line 47
    new-instance v1, Ldef/yw$1$2;

    invoke-direct {v1, p0, v0}, Ldef/yw$1$2;-><init>(Ldef/yw$1;Landroid/content/SharedPreferences$OnSharedPreferenceChangeListener;)V

    invoke-interface {p1, v1}, Lio/reactivex/ObservableEmitter;->setCancellable(Lio/reactivex/functions/Cancellable;)V

    .line 53
    iget-object p1, p0, Ldef/yw$1;->aRU:Landroid/content/SharedPreferences;

    invoke-interface {p1, v0}, Landroid/content/SharedPreferences;->registerOnSharedPreferenceChangeListener(Landroid/content/SharedPreferences$OnSharedPreferenceChangeListener;)V

    return-void
.end method
