.class Ldef/yw$1$2;
.super Ljava/lang/Object;
.source "RxSharedPreferences.java"

# interfaces
.implements Lio/reactivex/functions/Cancellable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Ldef/yw$1;->subscribe(Lio/reactivex/ObservableEmitter;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic aRX:Ldef/yw$1;

.field final synthetic aRY:Landroid/content/SharedPreferences$OnSharedPreferenceChangeListener;


# direct methods
.method constructor <init>(Ldef/yw$1;Landroid/content/SharedPreferences$OnSharedPreferenceChangeListener;)V
    .locals 0

    .line 47
    iput-object p1, p0, Ldef/yw$1$2;->aRX:Ldef/yw$1;

    iput-object p2, p0, Ldef/yw$1$2;->aRY:Landroid/content/SharedPreferences$OnSharedPreferenceChangeListener;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public cancel()V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 49
    iget-object v0, p0, Ldef/yw$1$2;->aRX:Ldef/yw$1;

    iget-object v0, v0, Ldef/yw$1;->aRU:Landroid/content/SharedPreferences;

    iget-object v1, p0, Ldef/yw$1$2;->aRY:Landroid/content/SharedPreferences$OnSharedPreferenceChangeListener;

    invoke-interface {v0, v1}, Landroid/content/SharedPreferences;->unregisterOnSharedPreferenceChangeListener(Landroid/content/SharedPreferences$OnSharedPreferenceChangeListener;)V

    return-void
.end method
