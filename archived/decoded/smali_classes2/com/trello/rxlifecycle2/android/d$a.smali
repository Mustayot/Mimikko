.class Lcom/trello/rxlifecycle2/android/d$a;
.super Lio/reactivex/android/MainThreadDisposable;
.source "ViewDetachesOnSubscribe.java"

# interfaces
.implements Landroid/view/View$OnAttachStateChangeListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/trello/rxlifecycle2/android/d;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = "a"
.end annotation


# instance fields
.field final synthetic dAp:Lcom/trello/rxlifecycle2/android/d;

.field final emitter:Lio/reactivex/ObservableEmitter;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lio/reactivex/ObservableEmitter<",
            "Ljava/lang/Object;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>(Lcom/trello/rxlifecycle2/android/d;Lio/reactivex/ObservableEmitter;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lio/reactivex/ObservableEmitter<",
            "Ljava/lang/Object;",
            ">;)V"
        }
    .end annotation

    .line 45
    iput-object p1, p0, Lcom/trello/rxlifecycle2/android/d$a;->dAp:Lcom/trello/rxlifecycle2/android/d;

    invoke-direct {p0}, Lio/reactivex/android/MainThreadDisposable;-><init>()V

    .line 46
    iput-object p2, p0, Lcom/trello/rxlifecycle2/android/d$a;->emitter:Lio/reactivex/ObservableEmitter;

    return-void
.end method


# virtual methods
.method protected onDispose()V
    .locals 1

    .line 61
    iget-object v0, p0, Lcom/trello/rxlifecycle2/android/d$a;->dAp:Lcom/trello/rxlifecycle2/android/d;

    iget-object v0, v0, Lcom/trello/rxlifecycle2/android/d;->view:Landroid/view/View;

    invoke-virtual {v0, p0}, Landroid/view/View;->removeOnAttachStateChangeListener(Landroid/view/View$OnAttachStateChangeListener;)V

    return-void
.end method

.method public onViewAttachedToWindow(Landroid/view/View;)V
    .locals 0

    return-void
.end method

.method public onViewDetachedFromWindow(Landroid/view/View;)V
    .locals 1

    .line 56
    iget-object p1, p0, Lcom/trello/rxlifecycle2/android/d$a;->emitter:Lio/reactivex/ObservableEmitter;

    sget-object v0, Lcom/trello/rxlifecycle2/android/d;->dAo:Ljava/lang/Object;

    invoke-interface {p1, v0}, Lio/reactivex/ObservableEmitter;->onNext(Ljava/lang/Object;)V

    return-void
.end method
