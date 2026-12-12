.class final Ldef/aku$1;
.super Ljava/lang/Object;
.source "RxSearchView.java"

# interfaces
.implements Lio/reactivex/functions/Consumer;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Ldef/aku;->a(Landroid/widget/SearchView;Z)Lio/reactivex/functions/Consumer;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Lio/reactivex/functions/Consumer<",
        "Ljava/lang/CharSequence;",
        ">;"
    }
.end annotation


# instance fields
.field final synthetic bqh:Landroid/widget/SearchView;

.field final synthetic bqi:Z


# direct methods
.method constructor <init>(Landroid/widget/SearchView;Z)V
    .locals 0

    .line 59
    iput-object p1, p0, Ldef/aku$1;->bqh:Landroid/widget/SearchView;

    iput-boolean p2, p0, Ldef/aku$1;->bqi:Z

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public synthetic accept(Ljava/lang/Object;)V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 59
    check-cast p1, Ljava/lang/CharSequence;

    invoke-virtual {p0, p1}, Ldef/aku$1;->h(Ljava/lang/CharSequence;)V

    return-void
.end method

.method public h(Ljava/lang/CharSequence;)V
    .locals 2

    .line 61
    iget-object v0, p0, Ldef/aku$1;->bqh:Landroid/widget/SearchView;

    iget-boolean v1, p0, Ldef/aku$1;->bqi:Z

    invoke-virtual {v0, p1, v1}, Landroid/widget/SearchView;->setQuery(Ljava/lang/CharSequence;Z)V

    return-void
.end method
