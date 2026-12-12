.class public Ldef/blw;
.super Ljava/lang/Object;
.source "UserConverUtils.java"


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 13
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static R(Landroid/content/Context;I)Ljava/lang/String;
    .locals 1

    const/4 v0, 0x1

    if-ne p1, v0, :cond_0

    .line 17
    sget p1, Lcom/mimikko/user/b$q;->gender_male:I

    invoke-virtual {p0, p1}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_0
    const/4 v0, 0x2

    if-ne p1, v0, :cond_1

    .line 19
    sget p1, Lcom/mimikko/user/b$q;->gender_female:I

    invoke-virtual {p0, p1}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_1
    const-string p0, ""

    return-object p0
.end method

.method public static S(Landroid/content/Context;I)Ljava/lang/String;
    .locals 1

    if-nez p1, :cond_0

    .line 34
    sget p1, Lcom/mimikko/user/b$q;->career_soho:I

    invoke-virtual {p0, p1}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_0
    const/4 v0, 0x1

    if-ne p1, v0, :cond_1

    .line 36
    sget p1, Lcom/mimikko/user/b$q;->career_office:I

    invoke-virtual {p0, p1}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_1
    const/4 v0, 0x2

    if-ne p1, v0, :cond_2

    .line 38
    sget p1, Lcom/mimikko/user/b$q;->career_student:I

    invoke-virtual {p0, p1}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_2
    const-string p0, ""

    return-object p0
.end method

.method public static aq(Landroid/content/Context;Ljava/lang/String;)I
    .locals 1

    .line 26
    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_2

    if-nez p0, :cond_0

    goto :goto_1

    .line 29
    :cond_0
    sget v0, Lcom/mimikko/user/b$q;->gender_male:I

    invoke-virtual {p0, v0}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p1, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_1

    const/4 p0, 0x1

    goto :goto_0

    :cond_1
    const/4 p0, 0x2

    :goto_0
    return p0

    :cond_2
    :goto_1
    const/4 p0, 0x0

    return p0
.end method

.method public static ar(Landroid/content/Context;Ljava/lang/String;)I
    .locals 2

    .line 45
    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_4

    if-nez p0, :cond_0

    goto :goto_0

    .line 49
    :cond_0
    sget v0, Lcom/mimikko/user/b$q;->career_soho:I

    invoke-virtual {p0, v0}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    return v1

    .line 51
    :cond_1
    sget v0, Lcom/mimikko/user/b$q;->career_office:I

    invoke-virtual {p0, v0}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_2

    const/4 p0, 0x1

    return p0

    .line 53
    :cond_2
    sget v0, Lcom/mimikko/user/b$q;->career_student:I

    invoke-virtual {p0, v0}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p1, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_3

    const/4 p0, 0x2

    return p0

    :cond_3
    return v1

    :cond_4
    :goto_0
    return v1
.end method

.method public static pv(I)Lcom/mimikko/common/config/enums/Career;
    .locals 0

    packed-switch p0, :pswitch_data_0

    .line 64
    sget-object p0, Lcom/mimikko/common/config/enums/Career;->SOHO:Lcom/mimikko/common/config/enums/Career;

    return-object p0

    .line 62
    :pswitch_0
    sget-object p0, Lcom/mimikko/common/config/enums/Career;->STUDENT:Lcom/mimikko/common/config/enums/Career;

    return-object p0

    .line 61
    :pswitch_1
    sget-object p0, Lcom/mimikko/common/config/enums/Career;->OFFICE:Lcom/mimikko/common/config/enums/Career;

    return-object p0

    :pswitch_data_0
    .packed-switch 0x1
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method
