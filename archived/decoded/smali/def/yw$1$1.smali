.class Ldef/yw$1$1;
.super Ljava/lang/Object;
.source "RxSharedPreferences.java"

# interfaces
.implements Landroid/content/SharedPreferences$OnSharedPreferenceChangeListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Ldef/yw$1;->subscribe(Lio/reactivex/ObservableEmitter;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic aRW:Lio/reactivex/ObservableEmitter;

.field final synthetic aRX:Ldef/yw$1;


# direct methods
.method constructor <init>(Ldef/yw$1;Lio/reactivex/ObservableEmitter;)V
    .locals 0

    .line 40
    iput-object p1, p0, Ldef/yw$1$1;->aRX:Ldef/yw$1;

    iput-object p2, p0, Ldef/yw$1$1;->aRW:Lio/reactivex/ObservableEmitter;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onSharedPreferenceChanged(Landroid/content/SharedPreferences;Ljava/lang/String;)V
    .locals 0

    .line 43
    iget-object p1, p0, Ldef/yw$1$1;->aRW:Lio/reactivex/ObservableEmitter;

    invoke-interface {p1, p2}, Lio/reactivex/ObservableEmitter;->onNext(Ljava/lang/Object;)V

    return-void
.end method
