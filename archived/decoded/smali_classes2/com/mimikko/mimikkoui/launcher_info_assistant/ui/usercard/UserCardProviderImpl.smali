.class public Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/usercard/UserCardProviderImpl;
.super Lcom/mimikko/mimikkoui/launcher_info_assistent/providers/BaseServiceCardProvider;
.source "UserCardProviderImpl.java"


# static fields
.field private static final TAG:Ljava/lang/String; = "UserCardProviderImpl"


# instance fields
.field private cxP:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/mimikko/mimikkoui/launcher_info_assistent/providers/b;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 25
    invoke-direct {p0}, Lcom/mimikko/mimikkoui/launcher_info_assistent/providers/BaseServiceCardProvider;-><init>()V

    return-void
.end method


# virtual methods
.method public a(Lcom/mimikko/mimikkoui/launcher_info_assistent/providers/c;Lcom/mimikko/mimikkoui/launcher_info_assistent/providers/b;)V
    .locals 2

    const-string p1, "UserCardProviderImpl"

    .line 61
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "bindCardView: title="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object p2, p2, Lcom/mimikko/mimikkoui/launcher_info_assistent/providers/b;->title:Ljava/lang/String;

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-static {p1, p2}, Ldef/bgl;->d(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public a(Lcom/mimikko/mimikkoui/launcher_info_assistent/providers/b;)Z
    .locals 0

    const/4 p1, 0x1

    return p1
.end method

.method public c(Landroid/content/Context;Landroid/view/ViewGroup;)Lcom/mimikko/mimikkoui/launcher_info_assistent/providers/c;
    .locals 2

    .line 54
    invoke-static {p1}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object p1

    sget v0, Ldef/bak$l;->card_user:I

    const/4 v1, 0x0

    invoke-virtual {p1, v0, p2, v1}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    move-result-object p1

    const-string p2, "UserCardProviderImpl"

    const-string v0, "createCardView: "

    .line 55
    invoke-static {p2, v0}, Ldef/bgl;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 56
    new-instance p2, Lcom/mimikko/mimikkoui/launcher_info_assistent/providers/c;

    invoke-direct {p2, p1}, Lcom/mimikko/mimikkoui/launcher_info_assistent/providers/c;-><init>(Landroid/view/View;)V

    return-object p2
.end method

.method public eg(Landroid/content/Context;)Ljava/util/List;
    .locals 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            ")",
            "Ljava/util/List<",
            "Lcom/mimikko/mimikkoui/launcher_info_assistent/providers/b;",
            ">;"
        }
    .end annotation

    .line 42
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/usercard/UserCardProviderImpl;->cxP:Ljava/util/List;

    if-nez v0, :cond_0

    .line 43
    new-instance v0, Lcom/mimikko/mimikkoui/launcher_info_assistent/providers/b;

    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/usercard/UserCardProviderImpl;->getType()I

    move-result v1

    sget v2, Ldef/bak$h;->ic_service_card_mimikko_40dp:I

    sget v3, Ldef/bak$o;->service_card_user_card_title:I

    .line 44
    invoke-virtual {p1, v3}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v3

    sget v4, Ldef/bak$o;->service_card_user_card_desc:I

    .line 45
    invoke-virtual {p1, v4}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object p1

    invoke-direct {v0, v1, v2, v3, p1}, Lcom/mimikko/mimikkoui/launcher_info_assistent/providers/b;-><init>(IILjava/lang/String;Ljava/lang/String;)V

    .line 46
    new-instance p1, Ljava/util/ArrayList;

    const/4 v1, 0x1

    invoke-direct {p1, v1}, Ljava/util/ArrayList;-><init>(I)V

    iput-object p1, p0, Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/usercard/UserCardProviderImpl;->cxP:Ljava/util/List;

    .line 47
    iget-object p1, p0, Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/usercard/UserCardProviderImpl;->cxP:Ljava/util/List;

    invoke-interface {p1, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 49
    :cond_0
    iget-object p1, p0, Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/usercard/UserCardProviderImpl;->cxP:Ljava/util/List;

    return-object p1
.end method

.method public getSpanCount()I
    .locals 1

    const/4 v0, 0x1

    return v0
.end method

.method public getType()I
    .locals 1

    const/4 v0, 0x0

    return v0
.end method
