.class public Lcom/mimikko/user/beans/LoginMode;
.super Ljava/lang/Object;
.source "LoginMode.java"


# instance fields
.field private icon:Landroid/graphics/drawable/Drawable;

.field private isBind:Z

.field private label:Ljava/lang/String;

.field private type:Ljava/lang/String;


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 19
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public constructor <init>(Ljava/lang/String;Landroid/graphics/drawable/Drawable;Ljava/lang/String;Z)V
    .locals 0

    .line 21
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 22
    iput-object p1, p0, Lcom/mimikko/user/beans/LoginMode;->label:Ljava/lang/String;

    .line 23
    iput-object p2, p0, Lcom/mimikko/user/beans/LoginMode;->icon:Landroid/graphics/drawable/Drawable;

    .line 24
    iput-object p3, p0, Lcom/mimikko/user/beans/LoginMode;->type:Ljava/lang/String;

    .line 25
    iput-boolean p4, p0, Lcom/mimikko/user/beans/LoginMode;->isBind:Z

    return-void
.end method


# virtual methods
.method public getIcon()Landroid/graphics/drawable/Drawable;
    .locals 1

    .line 33
    iget-object v0, p0, Lcom/mimikko/user/beans/LoginMode;->icon:Landroid/graphics/drawable/Drawable;

    return-object v0
.end method

.method public getLabel()Ljava/lang/String;
    .locals 1

    .line 29
    iget-object v0, p0, Lcom/mimikko/user/beans/LoginMode;->label:Ljava/lang/String;

    return-object v0
.end method

.method public getType()Ljava/lang/String;
    .locals 1

    .line 37
    iget-object v0, p0, Lcom/mimikko/user/beans/LoginMode;->type:Ljava/lang/String;

    return-object v0
.end method

.method public isBind()Z
    .locals 1

    .line 41
    iget-boolean v0, p0, Lcom/mimikko/user/beans/LoginMode;->isBind:Z

    return v0
.end method

.method public setBind(Z)V
    .locals 0

    .line 58
    iput-boolean p1, p0, Lcom/mimikko/user/beans/LoginMode;->isBind:Z

    return-void
.end method

.method public setIcon(Landroid/graphics/drawable/Drawable;)V
    .locals 0

    .line 50
    iput-object p1, p0, Lcom/mimikko/user/beans/LoginMode;->icon:Landroid/graphics/drawable/Drawable;

    return-void
.end method

.method public setLabel(Ljava/lang/String;)V
    .locals 0

    .line 46
    iput-object p1, p0, Lcom/mimikko/user/beans/LoginMode;->label:Ljava/lang/String;

    return-void
.end method

.method public setType(Ljava/lang/String;)V
    .locals 0

    .line 54
    iput-object p1, p0, Lcom/mimikko/user/beans/LoginMode;->type:Ljava/lang/String;

    return-void
.end method
