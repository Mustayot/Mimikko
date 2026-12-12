.class public Lcom/mimikko/servant/function/setting/ServantNoticeSettingActivity$b;
.super Ldef/bis;
.source "ServantNoticeSettingActivity.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/mimikko/servant/function/setting/ServantNoticeSettingActivity;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "b"
.end annotation


# instance fields
.field dhL:Lcom/mimikko/servant/utils/f;


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 48
    invoke-direct {p0}, Ldef/bis;-><init>()V

    .line 50
    invoke-static {}, Lcom/mimikko/servant/utils/f;->ayX()Lcom/mimikko/servant/utils/f;

    move-result-object v0

    iput-object v0, p0, Lcom/mimikko/servant/function/setting/ServantNoticeSettingActivity$b;->dhL:Lcom/mimikko/servant/utils/f;

    return-void
.end method


# virtual methods
.method public a(Landroid/view/View;Ldef/bit;I)Z
    .locals 6
    .param p1    # Landroid/view/View;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param
    .param p2    # Ldef/bit;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param

    .line 79
    iget-object v0, p2, Ldef/bit;->title:Ljava/lang/String;

    sget v1, Lcom/mimikko/servant/b$n;->text_notice_random_switch:I

    invoke-virtual {p0, v1}, Lcom/mimikko/servant/function/setting/ServantNoticeSettingActivity$b;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result v0

    const/4 v1, 0x1

    if-eqz v0, :cond_1

    .line 80
    move-object v0, p2

    check-cast v0, Ldef/biw;

    .line 81
    iget-boolean v2, v0, Ldef/biw;->checked:Z

    xor-int/2addr v2, v1

    .line 82
    invoke-virtual {v0, p1, v2}, Ldef/biw;->j(Landroid/view/View;Z)V

    .line 83
    iget-object v0, p0, Lcom/mimikko/servant/function/setting/ServantNoticeSettingActivity$b;->dhL:Lcom/mimikko/servant/utils/f;

    invoke-virtual {v0, v2}, Lcom/mimikko/servant/utils/f;->fj(Z)V

    .line 84
    invoke-virtual {p0}, Lcom/mimikko/servant/function/setting/ServantNoticeSettingActivity$b;->auR()Ljava/util/List;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_0
    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_2

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ldef/bit;

    .line 85
    invoke-virtual {v3}, Ldef/bit;->auT()Ljava/lang/Object;

    move-result-object v4

    instance-of v4, v4, Lcom/mimikko/servant/function/setting/ServantNoticeSettingActivity$a;

    if-eqz v4, :cond_0

    .line 86
    invoke-virtual {v3, v2}, Ldef/bit;->setEnable(Z)V

    .line 87
    new-array v4, v1, [Ldef/bit;

    const/4 v5, 0x0

    aput-object v3, v4, v5

    invoke-virtual {p0, v4}, Lcom/mimikko/servant/function/setting/ServantNoticeSettingActivity$b;->a([Ldef/bit;)V

    goto :goto_0

    .line 90
    :cond_1
    invoke-virtual {p2}, Ldef/bit;->auT()Ljava/lang/Object;

    move-result-object v0

    instance-of v0, v0, Lcom/mimikko/servant/function/setting/ServantNoticeSettingActivity$a;

    if-eqz v0, :cond_2

    .line 91
    invoke-virtual {p2}, Ldef/bit;->auT()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/mimikko/servant/function/setting/ServantNoticeSettingActivity$a;

    .line 92
    move-object v2, p2

    check-cast v2, Ldef/biw;

    .line 93
    iget-boolean v3, v2, Ldef/biw;->checked:Z

    xor-int/2addr v1, v3

    invoke-virtual {v2, p1, v1}, Ldef/biw;->j(Landroid/view/View;Z)V

    .line 94
    iget-object v1, p0, Lcom/mimikko/servant/function/setting/ServantNoticeSettingActivity$b;->dhL:Lcom/mimikko/servant/utils/f;

    iget v0, v0, Lcom/mimikko/servant/function/setting/ServantNoticeSettingActivity$a;->flag:I

    iget-boolean v2, v2, Ldef/biw;->checked:Z

    invoke-virtual {v1, v0, v2}, Lcom/mimikko/servant/utils/f;->u(IZ)V

    .line 96
    :cond_2
    invoke-super {p0, p1, p2, p3}, Ldef/bis;->a(Landroid/view/View;Ldef/bit;I)Z

    move-result p1

    return p1
.end method

.method protected abU()V
    .locals 6

    .line 59
    iget-object v0, p0, Lcom/mimikko/servant/function/setting/ServantNoticeSettingActivity$b;->dhL:Lcom/mimikko/servant/utils/f;

    invoke-virtual {v0}, Lcom/mimikko/servant/utils/f;->azj()Z

    move-result v0

    .line 60
    sget v1, Lcom/mimikko/servant/b$n;->text_notice_random_switch:I

    invoke-virtual {p0, v1}, Lcom/mimikko/servant/function/setting/ServantNoticeSettingActivity$b;->getString(I)Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x1

    const/4 v3, 0x0

    invoke-static {v1, v0, v2, v3}, Ldef/bit;->a(Ljava/lang/String;ZZLjava/lang/Object;)Ldef/biw;

    move-result-object v1

    invoke-virtual {p0, v1}, Lcom/mimikko/servant/function/setting/ServantNoticeSettingActivity$b;->b(Ldef/bit;)V

    .line 62
    invoke-static {}, Ldef/bit;->auS()Ldef/bit;

    move-result-object v1

    invoke-virtual {p0, v1}, Lcom/mimikko/servant/function/setting/ServantNoticeSettingActivity$b;->b(Ldef/bit;)V

    .line 64
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    .line 65
    new-instance v3, Lcom/mimikko/servant/function/setting/ServantNoticeSettingActivity$a;

    sget v4, Lcom/mimikko/servant/b$n;->text_notice_random_identity_switch:I

    invoke-direct {v3, v4, v2}, Lcom/mimikko/servant/function/setting/ServantNoticeSettingActivity$a;-><init>(II)V

    invoke-interface {v1, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 66
    new-instance v2, Lcom/mimikko/servant/function/setting/ServantNoticeSettingActivity$a;

    sget v3, Lcom/mimikko/servant/b$n;->text_notice_random_official_switch:I

    const/4 v4, 0x2

    invoke-direct {v2, v3, v4}, Lcom/mimikko/servant/function/setting/ServantNoticeSettingActivity$a;-><init>(II)V

    invoke-interface {v1, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 67
    new-instance v2, Lcom/mimikko/servant/function/setting/ServantNoticeSettingActivity$a;

    sget v3, Lcom/mimikko/servant/b$n;->text_notice_random_cute_switch:I

    const/16 v4, 0x8

    invoke-direct {v2, v3, v4}, Lcom/mimikko/servant/function/setting/ServantNoticeSettingActivity$a;-><init>(II)V

    invoke-interface {v1, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 68
    new-instance v2, Lcom/mimikko/servant/function/setting/ServantNoticeSettingActivity$a;

    sget v3, Lcom/mimikko/servant/b$n;->text_notice_random_birthday_switch:I

    const/16 v4, 0x10

    invoke-direct {v2, v3, v4}, Lcom/mimikko/servant/function/setting/ServantNoticeSettingActivity$a;-><init>(II)V

    invoke-interface {v1, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 69
    new-instance v2, Lcom/mimikko/servant/function/setting/ServantNoticeSettingActivity$a;

    sget v3, Lcom/mimikko/servant/b$n;->text_notice_random_daily_switch:I

    const/16 v4, 0x20

    invoke-direct {v2, v3, v4}, Lcom/mimikko/servant/function/setting/ServantNoticeSettingActivity$a;-><init>(II)V

    invoke-interface {v1, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 71
    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_0

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/mimikko/servant/function/setting/ServantNoticeSettingActivity$a;

    .line 72
    iget v3, v2, Lcom/mimikko/servant/function/setting/ServantNoticeSettingActivity$a;->bVH:I

    invoke-virtual {p0, v3}, Lcom/mimikko/servant/function/setting/ServantNoticeSettingActivity$b;->getString(I)Ljava/lang/String;

    move-result-object v3

    iget-object v4, p0, Lcom/mimikko/servant/function/setting/ServantNoticeSettingActivity$b;->dhL:Lcom/mimikko/servant/utils/f;

    iget v5, v2, Lcom/mimikko/servant/function/setting/ServantNoticeSettingActivity$a;->flag:I

    .line 73
    invoke-virtual {v4, v5}, Lcom/mimikko/servant/utils/f;->oO(I)Z

    move-result v4

    .line 72
    invoke-static {v3, v4, v0, v2}, Ldef/bit;->a(Ljava/lang/String;ZZLjava/lang/Object;)Ldef/biw;

    move-result-object v2

    invoke-virtual {p0, v2}, Lcom/mimikko/servant/function/setting/ServantNoticeSettingActivity$b;->b(Ldef/bit;)V

    goto :goto_0

    :cond_0
    return-void
.end method

.method protected afc()V
    .locals 0

    return-void
.end method
