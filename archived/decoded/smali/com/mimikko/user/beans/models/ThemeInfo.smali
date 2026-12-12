.class public abstract Lcom/mimikko/user/beans/models/ThemeInfo;
.super Ljava/lang/Object;
.source "ThemeInfo.java"

# interfaces
.implements Landroid/os/Parcelable;
.implements Lio/requery/v;


# annotations
.annotation runtime Lio/requery/Entity;
.end annotation

.annotation runtime Lio/requery/aj;
    name = "ThemeInfo"
.end annotation


# instance fields
.field skinAlpha:I

.field skinFuzzy:I

.field skinImgUrl:Ljava/lang/String;

.field skinThemeColor:I

.field skinType:I

.field themeId:Ljava/lang/String;
    .annotation runtime Lio/requery/m;
    .end annotation
.end field


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 16
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const-string v0, "fakerandomkey"

    .line 18
    iput-object v0, p0, Lcom/mimikko/user/beans/models/ThemeInfo;->themeId:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public abstract getSkinAlpha()I
.end method

.method public abstract getSkinFuzzy()I
.end method

.method public abstract getSkinImgUrl()Ljava/lang/String;
.end method

.method public abstract getSkinThemeColor()I
.end method

.method public abstract getSkinType()I
.end method

.method public abstract getThemeId()Ljava/lang/String;
.end method
