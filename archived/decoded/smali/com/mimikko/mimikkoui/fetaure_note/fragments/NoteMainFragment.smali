.class public Lcom/mimikko/mimikkoui/fetaure_note/fragments/NoteMainFragment;
.super Lcom/mimikko/mimikkoui/note/ui/list/NoteListFragment;
.source "NoteMainFragment.java"

# interfaces
.implements Ldef/bnt;


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lcom/mimikko/mimikkoui/note/ui/list/NoteListFragment;",
        "Ldef/bnt<",
        "Lcom/trello/rxlifecycle2/android/FragmentEvent;",
        ">;"
    }
.end annotation


# static fields
.field private static final TAG:Ljava/lang/String; = "NoteMainFragment"


# instance fields
.field private final cfp:Lio/reactivex/subjects/BehaviorSubject;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lio/reactivex/subjects/BehaviorSubject<",
            "Lcom/trello/rxlifecycle2/android/FragmentEvent;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 36
    invoke-direct {p0}, Lcom/mimikko/mimikkoui/note/ui/list/NoteListFragment;-><init>()V

    .line 40
    invoke-static {}, Lio/reactivex/subjects/BehaviorSubject;->create()Lio/reactivex/subjects/BehaviorSubject;

    move-result-object v0

    iput-object v0, p0, Lcom/mimikko/mimikkoui/fetaure_note/fragments/NoteMainFragment;->cfp:Lio/reactivex/subjects/BehaviorSubject;

    return-void
.end method

.method private synthetic b(Ldef/bfz;)V
    .locals 1

    .line 196
    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/fetaure_note/fragments/NoteMainFragment;->getActivity()Landroid/app/Activity;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 197
    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/fetaure_note/fragments/NoteMainFragment;->getActivity()Landroid/app/Activity;

    move-result-object v0

    invoke-static {v0, p1}, Ldef/axs;->b(Landroid/app/Activity;Landroid/app/Dialog;)Z

    :cond_0
    return-void
.end method

.method public static synthetic lambda$HJJyIDMtvkZqjdJb24ZahVXRyz0(Lcom/mimikko/mimikkoui/fetaure_note/fragments/NoteMainFragment;Ldef/bfz;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/mimikko/mimikkoui/fetaure_note/fragments/NoteMainFragment;->b(Ldef/bfz;)V

    return-void
.end method


# virtual methods
.method public Xq()Z
    .locals 1

    .line 94
    invoke-static {}, Lcom/mimikko/common/b;->Xq()Z

    move-result v0

    return v0
.end method

.method public final a(Lcom/trello/rxlifecycle2/android/FragmentEvent;)Ldef/bnu;
    .locals 1
    .param p1    # Lcom/trello/rxlifecycle2/android/FragmentEvent;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param
    .annotation build Landroid/support/annotation/CheckResult;
    .end annotation

    .annotation build Landroid/support/annotation/NonNull;
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Ljava/lang/Object;",
            ">(",
            "Lcom/trello/rxlifecycle2/android/FragmentEvent;",
            ")",
            "Ldef/bnu<",
            "TT;>;"
        }
    .end annotation

    .line 108
    iget-object v0, p0, Lcom/mimikko/mimikkoui/fetaure_note/fragments/NoteMainFragment;->cfp:Lio/reactivex/subjects/BehaviorSubject;

    invoke-static {v0, p1}, Ldef/bnw;->a(Lio/reactivex/Observable;Ljava/lang/Object;)Ldef/bnu;

    move-result-object p1

    return-object p1
.end method

.method protected a(Ldef/bfz;)V
    .locals 2
    .param p1    # Ldef/bfz;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param

    .line 192
    invoke-super {p0, p1}, Lcom/mimikko/mimikkoui/note/ui/list/NoteListFragment;->a(Ldef/bfz;)V

    .line 193
    invoke-virtual {p1}, Ldef/bfz;->getWindow()Landroid/view/Window;

    move-result-object v0

    if-eqz v0, :cond_0

    const/4 v0, 0x0

    .line 194
    invoke-virtual {p1, v0}, Ldef/bfz;->setCancelable(Z)V

    .line 195
    invoke-virtual {p1}, Ldef/bfz;->getWindow()Landroid/view/Window;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/Window;->getDecorView()Landroid/view/View;

    move-result-object v0

    new-instance v1, Lcom/mimikko/mimikkoui/fetaure_note/fragments/-$$Lambda$NoteMainFragment$HJJyIDMtvkZqjdJb24ZahVXRyz0;

    invoke-direct {v1, p0, p1}, Lcom/mimikko/mimikkoui/fetaure_note/fragments/-$$Lambda$NoteMainFragment$HJJyIDMtvkZqjdJb24ZahVXRyz0;-><init>(Lcom/mimikko/mimikkoui/fetaure_note/fragments/NoteMainFragment;Ldef/bfz;)V

    invoke-virtual {v0, v1}, Landroid/view/View;->post(Ljava/lang/Runnable;)Z

    :cond_0
    return-void
.end method

.method protected agH()V
    .locals 3

    .line 44
    invoke-static {}, Ldef/atr;->XL()Ldef/atr;

    move-result-object v0

    const-string v1, "/store/shopcenter"

    .line 45
    invoke-virtual {v0, v1}, Ldef/atr;->eA(Ljava/lang/String;)Ldef/att;

    move-result-object v0

    const-string v1, "WhichPage"

    const-string v2, "Main"

    .line 46
    invoke-virtual {v0, v1, v2}, Ldef/att;->Q(Ljava/lang/String;Ljava/lang/String;)Ldef/att;

    move-result-object v0

    .line 47
    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/fetaure_note/fragments/NoteMainFragment;->getActivity()Landroid/app/Activity;

    move-result-object v1

    invoke-virtual {v0, v1}, Ldef/att;->cn(Landroid/content/Context;)V

    return-void
.end method

.method protected agI()V
    .locals 3

    .line 52
    invoke-static {}, Ldef/atr;->XL()Ldef/atr;

    move-result-object v0

    const-string v1, "/store/shopcenter"

    .line 53
    invoke-virtual {v0, v1}, Ldef/atr;->eA(Ljava/lang/String;)Ldef/att;

    move-result-object v0

    const-string v1, "WhichPage"

    const-string v2, "Vip"

    .line 54
    invoke-virtual {v0, v1, v2}, Ldef/att;->Q(Ljava/lang/String;Ljava/lang/String;)Ldef/att;

    move-result-object v0

    .line 55
    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/fetaure_note/fragments/NoteMainFragment;->getActivity()Landroid/app/Activity;

    move-result-object v1

    invoke-virtual {v0, v1}, Ldef/att;->cn(Landroid/content/Context;)V

    return-void
.end method

.method public agJ()V
    .locals 2

    .line 71
    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/fetaure_note/fragments/NoteMainFragment;->Xq()Z

    move-result v0

    if-nez v0, :cond_0

    .line 72
    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/fetaure_note/fragments/NoteMainFragment;->getActivity()Landroid/app/Activity;

    move-result-object v0

    const-string v1, "\u9601\u4e0b,\u8bf7\u5148\u767b\u5f55\u54e6~"

    invoke-static {v0, v1}, Ldef/bht;->a(Landroid/content/Context;Ljava/lang/CharSequence;)V

    return-void

    .line 76
    :cond_0
    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/fetaure_note/fragments/NoteMainFragment;->getUserId()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/fetaure_note/fragments/NoteMainFragment;->aoN()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_1

    .line 77
    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/fetaure_note/fragments/NoteMainFragment;->getActivity()Landroid/app/Activity;

    move-result-object v0

    const-string v1, "\u9601\u4e0b,\u60a8\u6ca1\u6709\u6743\u9650\u66f4\u6539\u5bc6\u7801~"

    invoke-static {v0, v1}, Ldef/bht;->a(Landroid/content/Context;Ljava/lang/CharSequence;)V

    return-void

    .line 81
    :cond_1
    invoke-static {}, Ldef/atr;->XL()Ldef/atr;

    move-result-object v0

    const-string v1, "/user/verify"

    .line 82
    invoke-virtual {v0, v1}, Ldef/atr;->eA(Ljava/lang/String;)Ldef/att;

    move-result-object v0

    .line 83
    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/fetaure_note/fragments/NoteMainFragment;->getActivity()Landroid/app/Activity;

    move-result-object v1

    invoke-virtual {v0, v1}, Ldef/att;->cn(Landroid/content/Context;)V

    return-void
.end method

.method public final agK()Lio/reactivex/Observable;
    .locals 1
    .annotation build Landroid/support/annotation/CheckResult;
    .end annotation

    .annotation build Landroid/support/annotation/NonNull;
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lio/reactivex/Observable<",
            "Lcom/trello/rxlifecycle2/android/FragmentEvent;",
            ">;"
        }
    .end annotation

    .line 101
    iget-object v0, p0, Lcom/mimikko/mimikkoui/fetaure_note/fragments/NoteMainFragment;->cfp:Lio/reactivex/subjects/BehaviorSubject;

    invoke-virtual {v0}, Lio/reactivex/subjects/BehaviorSubject;->hide()Lio/reactivex/Observable;

    move-result-object v0

    return-object v0
.end method

.method public final agL()Ldef/bnu;
    .locals 1
    .annotation build Landroid/support/annotation/CheckResult;
    .end annotation

    .annotation build Landroid/support/annotation/NonNull;
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Ljava/lang/Object;",
            ">()",
            "Ldef/bnu<",
            "TT;>;"
        }
    .end annotation

    .line 115
    iget-object v0, p0, Lcom/mimikko/mimikkoui/fetaure_note/fragments/NoteMainFragment;->cfp:Lio/reactivex/subjects/BehaviorSubject;

    invoke-static {v0}, Lcom/trello/rxlifecycle2/android/c;->i(Lio/reactivex/Observable;)Ldef/bnu;

    move-result-object v0

    return-object v0
.end method

.method protected agM()V
    .locals 1

    .line 205
    invoke-super {p0}, Lcom/mimikko/mimikkoui/note/ui/list/NoteListFragment;->agM()V

    .line 206
    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/fetaure_note/fragments/NoteMainFragment;->getActivity()Landroid/app/Activity;

    move-result-object v0

    invoke-static {v0, p0}, Ldef/axs;->b(Landroid/app/Activity;Lcom/mimikko/mimikkoui/fetaure_note/fragments/NoteMainFragment;)V

    return-void
.end method

.method protected agN()V
    .locals 1

    .line 211
    invoke-super {p0}, Lcom/mimikko/mimikkoui/note/ui/list/NoteListFragment;->agN()V

    .line 212
    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/fetaure_note/fragments/NoteMainFragment;->getActivity()Landroid/app/Activity;

    move-result-object v0

    invoke-static {v0, p0}, Ldef/axs;->c(Landroid/app/Activity;Lcom/mimikko/mimikkoui/fetaure_note/fragments/NoteMainFragment;)V

    return-void
.end method

.method public synthetic az(Ljava/lang/Object;)Ldef/bnu;
    .locals 0
    .param p1    # Ljava/lang/Object;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param
    .annotation build Landroid/support/annotation/CheckResult;
    .end annotation

    .annotation build Landroid/support/annotation/NonNull;
    .end annotation

    .line 36
    check-cast p1, Lcom/trello/rxlifecycle2/android/FragmentEvent;

    invoke-virtual {p0, p1}, Lcom/mimikko/mimikkoui/fetaure_note/fragments/NoteMainFragment;->a(Lcom/trello/rxlifecycle2/android/FragmentEvent;)Ldef/bnu;

    move-result-object p1

    return-object p1
.end method

.method public do(Z)V
    .locals 1
    .annotation runtime Lcom/mimikko/common/utils/eventbus/b;
        XV = 0x30008
        XW = .enum Lcom/mimikko/common/utils/eventbus/EventThread;->MAIN_THREAD:Lcom/mimikko/common/utils/eventbus/EventThread;
    .end annotation

    const-string p1, "NoteMainFragment"

    const-string v0, " verifySuccess "

    .line 217
    invoke-static {p1, v0}, Ldef/bgl;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 218
    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/fetaure_note/fragments/NoteMainFragment;->aoQ()V

    return-void
.end method

.method protected getSkinThemeColor()I
    .locals 1

    .line 65
    invoke-static {}, Ldef/bja;->auY()Ldef/bja;

    move-result-object v0

    invoke-virtual {v0}, Ldef/bja;->getSkinThemeColor()I

    move-result v0

    return v0
.end method

.method public getUserId()Ljava/lang/String;
    .locals 1

    .line 89
    invoke-static {}, Ldef/bjw;->getUserId()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public isVip()Z
    .locals 1

    .line 60
    invoke-static {}, Lcom/mimikko/common/b;->Xo()Z

    move-result v0

    return v0
.end method

.method public onAttach(Landroid/app/Activity;)V
    .locals 1
    .annotation build Landroid/support/annotation/CallSuper;
    .end annotation

    .line 121
    invoke-super {p0, p1}, Lcom/mimikko/mimikkoui/note/ui/list/NoteListFragment;->onAttach(Landroid/app/Activity;)V

    .line 122
    iget-object p1, p0, Lcom/mimikko/mimikkoui/fetaure_note/fragments/NoteMainFragment;->cfp:Lio/reactivex/subjects/BehaviorSubject;

    sget-object v0, Lcom/trello/rxlifecycle2/android/FragmentEvent;->ATTACH:Lcom/trello/rxlifecycle2/android/FragmentEvent;

    invoke-virtual {p1, v0}, Lio/reactivex/subjects/BehaviorSubject;->onNext(Ljava/lang/Object;)V

    return-void
.end method

.method public onCreate(Landroid/os/Bundle;)V
    .locals 1
    .param p1    # Landroid/os/Bundle;
        .annotation build Landroid/support/annotation/Nullable;
        .end annotation
    .end param
    .annotation build Landroid/support/annotation/CallSuper;
    .end annotation

    .line 128
    invoke-super {p0, p1}, Lcom/mimikko/mimikkoui/note/ui/list/NoteListFragment;->onCreate(Landroid/os/Bundle;)V

    .line 129
    iget-object p1, p0, Lcom/mimikko/mimikkoui/fetaure_note/fragments/NoteMainFragment;->cfp:Lio/reactivex/subjects/BehaviorSubject;

    sget-object v0, Lcom/trello/rxlifecycle2/android/FragmentEvent;->CREATE:Lcom/trello/rxlifecycle2/android/FragmentEvent;

    invoke-virtual {p1, v0}, Lio/reactivex/subjects/BehaviorSubject;->onNext(Ljava/lang/Object;)V

    .line 130
    invoke-static {}, Lcom/mimikko/common/utils/eventbus/a;->XT()Lcom/mimikko/common/utils/eventbus/a;

    move-result-object p1

    invoke-virtual {p1, p0}, Lcom/mimikko/common/utils/eventbus/a;->ap(Ljava/lang/Object;)V

    return-void
.end method

.method public onDestroy()V
    .locals 2
    .annotation build Landroid/support/annotation/CallSuper;
    .end annotation

    .line 178
    iget-object v0, p0, Lcom/mimikko/mimikkoui/fetaure_note/fragments/NoteMainFragment;->cfp:Lio/reactivex/subjects/BehaviorSubject;

    sget-object v1, Lcom/trello/rxlifecycle2/android/FragmentEvent;->DESTROY:Lcom/trello/rxlifecycle2/android/FragmentEvent;

    invoke-virtual {v0, v1}, Lio/reactivex/subjects/BehaviorSubject;->onNext(Ljava/lang/Object;)V

    .line 179
    invoke-super {p0}, Lcom/mimikko/mimikkoui/note/ui/list/NoteListFragment;->onDestroy()V

    .line 180
    invoke-static {}, Lcom/mimikko/common/utils/eventbus/a;->XT()Lcom/mimikko/common/utils/eventbus/a;

    move-result-object v0

    invoke-virtual {v0, p0}, Lcom/mimikko/common/utils/eventbus/a;->aq(Ljava/lang/Object;)V

    return-void
.end method

.method public onDestroyView()V
    .locals 2
    .annotation build Landroid/support/annotation/CallSuper;
    .end annotation

    .line 171
    iget-object v0, p0, Lcom/mimikko/mimikkoui/fetaure_note/fragments/NoteMainFragment;->cfp:Lio/reactivex/subjects/BehaviorSubject;

    sget-object v1, Lcom/trello/rxlifecycle2/android/FragmentEvent;->DESTROY_VIEW:Lcom/trello/rxlifecycle2/android/FragmentEvent;

    invoke-virtual {v0, v1}, Lio/reactivex/subjects/BehaviorSubject;->onNext(Ljava/lang/Object;)V

    .line 172
    invoke-super {p0}, Lcom/mimikko/mimikkoui/note/ui/list/NoteListFragment;->onDestroyView()V

    return-void
.end method

.method public onDetach()V
    .locals 2
    .annotation build Landroid/support/annotation/CallSuper;
    .end annotation

    .line 186
    iget-object v0, p0, Lcom/mimikko/mimikkoui/fetaure_note/fragments/NoteMainFragment;->cfp:Lio/reactivex/subjects/BehaviorSubject;

    sget-object v1, Lcom/trello/rxlifecycle2/android/FragmentEvent;->DETACH:Lcom/trello/rxlifecycle2/android/FragmentEvent;

    invoke-virtual {v0, v1}, Lio/reactivex/subjects/BehaviorSubject;->onNext(Ljava/lang/Object;)V

    .line 187
    invoke-super {p0}, Lcom/mimikko/mimikkoui/note/ui/list/NoteListFragment;->onDetach()V

    return-void
.end method

.method public onPause()V
    .locals 2
    .annotation build Landroid/support/annotation/CallSuper;
    .end annotation

    .line 157
    iget-object v0, p0, Lcom/mimikko/mimikkoui/fetaure_note/fragments/NoteMainFragment;->cfp:Lio/reactivex/subjects/BehaviorSubject;

    sget-object v1, Lcom/trello/rxlifecycle2/android/FragmentEvent;->PAUSE:Lcom/trello/rxlifecycle2/android/FragmentEvent;

    invoke-virtual {v0, v1}, Lio/reactivex/subjects/BehaviorSubject;->onNext(Ljava/lang/Object;)V

    .line 158
    invoke-super {p0}, Lcom/mimikko/mimikkoui/note/ui/list/NoteListFragment;->onPause()V

    return-void
.end method

.method public onResume()V
    .locals 2
    .annotation build Landroid/support/annotation/CallSuper;
    .end annotation

    .line 150
    invoke-super {p0}, Lcom/mimikko/mimikkoui/note/ui/list/NoteListFragment;->onResume()V

    .line 151
    iget-object v0, p0, Lcom/mimikko/mimikkoui/fetaure_note/fragments/NoteMainFragment;->cfp:Lio/reactivex/subjects/BehaviorSubject;

    sget-object v1, Lcom/trello/rxlifecycle2/android/FragmentEvent;->RESUME:Lcom/trello/rxlifecycle2/android/FragmentEvent;

    invoke-virtual {v0, v1}, Lio/reactivex/subjects/BehaviorSubject;->onNext(Ljava/lang/Object;)V

    return-void
.end method

.method public onStart()V
    .locals 2
    .annotation build Landroid/support/annotation/CallSuper;
    .end annotation

    .line 143
    invoke-super {p0}, Lcom/mimikko/mimikkoui/note/ui/list/NoteListFragment;->onStart()V

    .line 144
    iget-object v0, p0, Lcom/mimikko/mimikkoui/fetaure_note/fragments/NoteMainFragment;->cfp:Lio/reactivex/subjects/BehaviorSubject;

    sget-object v1, Lcom/trello/rxlifecycle2/android/FragmentEvent;->START:Lcom/trello/rxlifecycle2/android/FragmentEvent;

    invoke-virtual {v0, v1}, Lio/reactivex/subjects/BehaviorSubject;->onNext(Ljava/lang/Object;)V

    return-void
.end method

.method public onStop()V
    .locals 2
    .annotation build Landroid/support/annotation/CallSuper;
    .end annotation

    .line 164
    iget-object v0, p0, Lcom/mimikko/mimikkoui/fetaure_note/fragments/NoteMainFragment;->cfp:Lio/reactivex/subjects/BehaviorSubject;

    sget-object v1, Lcom/trello/rxlifecycle2/android/FragmentEvent;->STOP:Lcom/trello/rxlifecycle2/android/FragmentEvent;

    invoke-virtual {v0, v1}, Lio/reactivex/subjects/BehaviorSubject;->onNext(Ljava/lang/Object;)V

    .line 165
    invoke-super {p0}, Lcom/mimikko/mimikkoui/note/ui/list/NoteListFragment;->onStop()V

    return-void
.end method

.method public onViewCreated(Landroid/view/View;Landroid/os/Bundle;)V
    .locals 0
    .param p2    # Landroid/os/Bundle;
        .annotation build Landroid/support/annotation/Nullable;
        .end annotation
    .end param
    .annotation build Landroid/support/annotation/CallSuper;
    .end annotation

    .line 136
    invoke-super {p0, p1, p2}, Lcom/mimikko/mimikkoui/note/ui/list/NoteListFragment;->onViewCreated(Landroid/view/View;Landroid/os/Bundle;)V

    .line 137
    iget-object p1, p0, Lcom/mimikko/mimikkoui/fetaure_note/fragments/NoteMainFragment;->cfp:Lio/reactivex/subjects/BehaviorSubject;

    sget-object p2, Lcom/trello/rxlifecycle2/android/FragmentEvent;->CREATE_VIEW:Lcom/trello/rxlifecycle2/android/FragmentEvent;

    invoke-virtual {p1, p2}, Lio/reactivex/subjects/BehaviorSubject;->onNext(Ljava/lang/Object;)V

    return-void
.end method
