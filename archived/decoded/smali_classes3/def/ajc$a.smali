.class final Ldef/ajc$a;
.super Lio/reactivex/android/MainThreadDisposable;
.source "AdapterDataChangeObservable.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ldef/ajc;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = "a"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "<T::",
        "Landroid/widget/Adapter;",
        ">",
        "Lio/reactivex/android/MainThreadDisposable;"
    }
.end annotation


# instance fields
.field private final bpC:Landroid/widget/Adapter;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "TT;"
        }
    .end annotation
.end field

.field private final bpD:Landroid/database/DataSetObserver;


# direct methods
.method constructor <init>(Landroid/widget/Adapter;Lio/reactivex/Observer;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TT;",
            "Lio/reactivex/Observer<",
            "-TT;>;)V"
        }
    .end annotation

    .line 35
    invoke-direct {p0}, Lio/reactivex/android/MainThreadDisposable;-><init>()V

    .line 36
    iput-object p1, p0, Ldef/ajc$a;->bpC:Landroid/widget/Adapter;

    .line 37
    new-instance v0, Ldef/ajc$a$1;

    invoke-direct {v0, p0, p2, p1}, Ldef/ajc$a$1;-><init>(Ldef/ajc$a;Lio/reactivex/Observer;Landroid/widget/Adapter;)V

    iput-object v0, p0, Ldef/ajc$a;->bpD:Landroid/database/DataSetObserver;

    return-void
.end method

.method static synthetic a(Ldef/ajc$a;)Landroid/database/DataSetObserver;
    .locals 0

    .line 31
    iget-object p0, p0, Ldef/ajc$a;->bpD:Landroid/database/DataSetObserver;

    return-object p0
.end method


# virtual methods
.method protected onDispose()V
    .locals 2

    .line 47
    iget-object v0, p0, Ldef/ajc$a;->bpC:Landroid/widget/Adapter;

    iget-object v1, p0, Ldef/ajc$a;->bpD:Landroid/database/DataSetObserver;

    invoke-interface {v0, v1}, Landroid/widget/Adapter;->unregisterDataSetObserver(Landroid/database/DataSetObserver;)V

    return-void
.end method
