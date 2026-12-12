.class public abstract Lcom/mimikko/mimikkoui/ui_toolkit_library/adapter/b;
.super Ljava/lang/Object;
.source "AbsLoadViewBinder.java"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "<VH:",
        "Lcom/chad/library/adapter/base/BaseViewHolder;",
        ">",
        "Ljava/lang/Object;"
    }
.end annotation


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 11
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static a(Landroid/view/ViewGroup;Lcom/mimikko/mimikkoui/ui_toolkit_library/adapter/b;)Landroid/view/View;
    .locals 1
    .param p0    # Landroid/view/ViewGroup;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param

    .line 22
    invoke-virtual {p0}, Landroid/view/ViewGroup;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object v0

    .line 21
    invoke-virtual {p1, v0, p0}, Lcom/mimikko/mimikkoui/ui_toolkit_library/adapter/b;->a(Landroid/view/LayoutInflater;Landroid/view/ViewGroup;)Lcom/chad/library/adapter/base/BaseViewHolder;

    move-result-object v0

    .line 23
    invoke-virtual {p0}, Landroid/view/ViewGroup;->getContext()Landroid/content/Context;

    move-result-object p0

    invoke-virtual {p1, p0}, Lcom/mimikko/mimikkoui/ui_toolkit_library/adapter/b;->co(Landroid/content/Context;)V

    .line 24
    invoke-virtual {p1, v0}, Lcom/mimikko/mimikkoui/ui_toolkit_library/adapter/b;->a(Lcom/chad/library/adapter/base/BaseViewHolder;)V

    .line 25
    iget-object p0, v0, Lcom/chad/library/adapter/base/BaseViewHolder;->itemView:Landroid/view/View;

    return-object p0
.end method


# virtual methods
.method protected abstract a(Landroid/view/LayoutInflater;Landroid/view/ViewGroup;)Lcom/chad/library/adapter/base/BaseViewHolder;
    .param p1    # Landroid/view/LayoutInflater;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param
    .param p2    # Landroid/view/ViewGroup;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param
    .annotation build Landroid/support/annotation/NonNull;
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/view/LayoutInflater;",
            "Landroid/view/ViewGroup;",
            ")TVH;"
        }
    .end annotation
.end method

.method protected abstract a(Lcom/chad/library/adapter/base/BaseViewHolder;)V
    .param p1    # Lcom/chad/library/adapter/base/BaseViewHolder;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TVH;)V"
        }
    .end annotation
.end method

.method public co(Landroid/content/Context;)V
    .locals 0

    return-void
.end method
