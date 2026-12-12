.class public abstract Lcom/mimikko/mimikkoui/note/base/BaseActivity;
.super Landroid/support/v7/app/AppCompatActivity;
.source "BaseActivity.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 13
    invoke-direct {p0}, Landroid/support/v7/app/AppCompatActivity;-><init>()V

    return-void
.end method


# virtual methods
.method protected abstract abY()V
.end method

.method protected aca()V
    .locals 0

    return-void
.end method

.method protected acf()V
    .locals 0

    return-void
.end method

.method protected abstract getLayoutId()I
.end method

.method public onClick(Landroid/view/View;)V
    .locals 0

    return-void
.end method

.method protected onCreate(Landroid/os/Bundle;)V
    .locals 0
    .param p1    # Landroid/os/Bundle;
        .annotation build Landroid/support/annotation/Nullable;
        .end annotation
    .end param

    .line 17
    invoke-super {p0, p1}, Landroid/support/v7/app/AppCompatActivity;->onCreate(Landroid/os/Bundle;)V

    const/4 p1, 0x1

    .line 19
    invoke-virtual {p0, p1}, Lcom/mimikko/mimikkoui/note/base/BaseActivity;->requestWindowFeature(I)Z

    .line 20
    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/note/base/BaseActivity;->getLayoutId()I

    move-result p1

    invoke-virtual {p0, p1}, Lcom/mimikko/mimikkoui/note/base/BaseActivity;->setContentView(I)V

    .line 21
    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/note/base/BaseActivity;->abY()V

    .line 22
    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/note/base/BaseActivity;->aca()V

    .line 23
    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/note/base/BaseActivity;->acf()V

    return-void
.end method
