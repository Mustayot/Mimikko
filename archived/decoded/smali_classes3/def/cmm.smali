.class public final Ldef/cmm;
.super Ljava/lang/Object;
.source "SkinCompatVersionUtils.java"


# static fields
.field private static final TAG:Ljava/lang/String; = "SkinCompatUtils"

.field private static ehK:Ljava/lang/Class;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/Class<",
            "*>;"
        }
    .end annotation
.end field

.field private static ehL:Ljava/lang/reflect/Method;

.field private static ehM:Ljava/lang/reflect/Method;

.field private static ehN:Ljava/lang/Class;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/Class<",
            "*>;"
        }
    .end annotation
.end field

.field private static ehO:Ljava/lang/reflect/Method;

.field private static ehP:Ljava/lang/reflect/Method;


# direct methods
.method static constructor <clinit>()V
    .locals 2

    :try_start_0
    const-string v0, "android.support.v4.graphics.drawable.WrappedDrawable"

    .line 20
    invoke-static {v0}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v0

    sput-object v0, Ldef/cmm;->ehN:Ljava/lang/Class;
    :try_end_0
    .catch Ljava/lang/ClassNotFoundException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    nop

    .line 22
    sget-boolean v0, Ldef/cmq;->DEBUG:Z

    if-eqz v0, :cond_0

    const-string v0, "SkinCompatUtils"

    const-string v1, "hasWrappedDrawable = false"

    .line 23
    invoke-static {v0, v1}, Ldef/cmq;->i(Ljava/lang/String;Ljava/lang/String;)V

    :cond_0
    :goto_0
    :try_start_1
    const-string v0, "android.support.v4.graphics.drawable.DrawableWrapper"

    .line 27
    invoke-static {v0}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v0

    sput-object v0, Ldef/cmm;->ehK:Ljava/lang/Class;
    :try_end_1
    .catch Ljava/lang/ClassNotFoundException; {:try_start_1 .. :try_end_1} :catch_1

    goto :goto_1

    :catch_1
    nop

    .line 29
    sget-boolean v0, Ldef/cmq;->DEBUG:Z

    if-eqz v0, :cond_1

    const-string v0, "SkinCompatUtils"

    const-string v1, "hasDrawableWrapper = false"

    .line 30
    invoke-static {v0, v1}, Ldef/cmq;->i(Ljava/lang/String;Ljava/lang/String;)V

    :cond_1
    :goto_1
    return-void
.end method

.method public constructor <init>()V
    .locals 0

    .line 7
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static J(Landroid/graphics/drawable/Drawable;)Z
    .locals 1

    .line 40
    sget-object v0, Ldef/cmm;->ehN:Ljava/lang/Class;

    if-eqz v0, :cond_0

    sget-object v0, Ldef/cmm;->ehN:Ljava/lang/Class;

    .line 41
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/lang/Class;->isAssignableFrom(Ljava/lang/Class;)Z

    move-result p0

    if-eqz p0, :cond_0

    const/4 p0, 0x1

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return p0
.end method

.method public static K(Landroid/graphics/drawable/Drawable;)Landroid/graphics/drawable/Drawable;
    .locals 4

    .line 45
    sget-object v0, Ldef/cmm;->ehN:Ljava/lang/Class;

    if-eqz v0, :cond_1

    .line 46
    sget-object v0, Ldef/cmm;->ehO:Ljava/lang/reflect/Method;

    const/4 v1, 0x0

    if-nez v0, :cond_0

    .line 48
    :try_start_0
    sget-object v0, Ldef/cmm;->ehN:Ljava/lang/Class;

    const-string v2, "getWrappedDrawable"

    new-array v3, v1, [Ljava/lang/Class;

    invoke-virtual {v0, v2, v3}, Ljava/lang/Class;->getDeclaredMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0

    sput-object v0, Ldef/cmm;->ehO:Ljava/lang/reflect/Method;

    .line 49
    sget-object v0, Ldef/cmm;->ehO:Ljava/lang/reflect/Method;

    const/4 v2, 0x1

    invoke-virtual {v0, v2}, Ljava/lang/reflect/Method;->setAccessible(Z)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    nop

    .line 51
    sget-boolean v0, Ldef/cmq;->DEBUG:Z

    if-eqz v0, :cond_0

    const-string v0, "SkinCompatUtils"

    const-string v2, "getV4WrappedDrawableWrappedDrawable No Such Method"

    .line 52
    invoke-static {v0, v2}, Ldef/cmq;->i(Ljava/lang/String;Ljava/lang/String;)V

    .line 56
    :cond_0
    :goto_0
    sget-object v0, Ldef/cmm;->ehO:Ljava/lang/reflect/Method;

    if-eqz v0, :cond_1

    .line 58
    :try_start_1
    sget-object v0, Ldef/cmm;->ehO:Ljava/lang/reflect/Method;

    new-array v1, v1, [Ljava/lang/Object;

    invoke-virtual {v0, p0, v1}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/graphics/drawable/Drawable;
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_1

    return-object v0

    :catch_1
    move-exception v0

    .line 60
    sget-boolean v1, Ldef/cmq;->DEBUG:Z

    if-eqz v1, :cond_1

    const-string v1, "SkinCompatUtils"

    .line 61
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "getV4WrappedDrawableWrappedDrawable invoke error: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Ldef/cmq;->i(Ljava/lang/String;Ljava/lang/String;)V

    :cond_1
    return-object p0
.end method

.method public static L(Landroid/graphics/drawable/Drawable;)Z
    .locals 1

    .line 98
    sget-object v0, Ldef/cmm;->ehK:Ljava/lang/Class;

    if-eqz v0, :cond_0

    sget-object v0, Ldef/cmm;->ehK:Ljava/lang/Class;

    .line 99
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/lang/Class;->isAssignableFrom(Ljava/lang/Class;)Z

    move-result p0

    if-eqz p0, :cond_0

    const/4 p0, 0x1

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return p0
.end method

.method public static M(Landroid/graphics/drawable/Drawable;)Landroid/graphics/drawable/Drawable;
    .locals 4

    .line 103
    sget-object v0, Ldef/cmm;->ehK:Ljava/lang/Class;

    if-eqz v0, :cond_1

    .line 104
    sget-object v0, Ldef/cmm;->ehL:Ljava/lang/reflect/Method;

    const/4 v1, 0x0

    if-nez v0, :cond_0

    .line 106
    :try_start_0
    sget-object v0, Ldef/cmm;->ehK:Ljava/lang/Class;

    const-string v2, "getWrappedDrawable"

    new-array v3, v1, [Ljava/lang/Class;

    invoke-virtual {v0, v2, v3}, Ljava/lang/Class;->getDeclaredMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0

    sput-object v0, Ldef/cmm;->ehL:Ljava/lang/reflect/Method;

    .line 107
    sget-object v0, Ldef/cmm;->ehL:Ljava/lang/reflect/Method;

    const/4 v2, 0x1

    invoke-virtual {v0, v2}, Ljava/lang/reflect/Method;->setAccessible(Z)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    nop

    .line 109
    sget-boolean v0, Ldef/cmq;->DEBUG:Z

    if-eqz v0, :cond_0

    const-string v0, "SkinCompatUtils"

    const-string v2, "getV4DrawableWrapperWrappedDrawable No Such Method"

    .line 110
    invoke-static {v0, v2}, Ldef/cmq;->i(Ljava/lang/String;Ljava/lang/String;)V

    .line 114
    :cond_0
    :goto_0
    sget-object v0, Ldef/cmm;->ehL:Ljava/lang/reflect/Method;

    if-eqz v0, :cond_1

    .line 116
    :try_start_1
    sget-object v0, Ldef/cmm;->ehL:Ljava/lang/reflect/Method;

    new-array v1, v1, [Ljava/lang/Object;

    invoke-virtual {v0, p0, v1}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/graphics/drawable/Drawable;
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_1

    return-object v0

    :catch_1
    move-exception v0

    .line 118
    sget-boolean v1, Ldef/cmq;->DEBUG:Z

    if-eqz v1, :cond_1

    const-string v1, "SkinCompatUtils"

    .line 119
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "getV4DrawableWrapperWrappedDrawable invoke error: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Ldef/cmq;->i(Ljava/lang/String;Ljava/lang/String;)V

    :cond_1
    return-object p0
.end method

.method public static bck()Z
    .locals 1

    .line 36
    sget-object v0, Ldef/cmm;->ehN:Ljava/lang/Class;

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method public static bcl()Z
    .locals 1

    .line 94
    sget-object v0, Ldef/cmm;->ehK:Ljava/lang/Class;

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method public static c(Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;)V
    .locals 6

    .line 70
    sget-object v0, Ldef/cmm;->ehN:Ljava/lang/Class;

    if-eqz v0, :cond_1

    .line 71
    sget-object v0, Ldef/cmm;->ehP:Ljava/lang/reflect/Method;

    const/4 v1, 0x0

    const/4 v2, 0x1

    if-nez v0, :cond_0

    .line 73
    :try_start_0
    sget-object v0, Ldef/cmm;->ehN:Ljava/lang/Class;

    const-string v3, "setWrappedDrawable"

    new-array v4, v2, [Ljava/lang/Class;

    const-class v5, Landroid/graphics/drawable/Drawable;

    aput-object v5, v4, v1

    invoke-virtual {v0, v3, v4}, Ljava/lang/Class;->getDeclaredMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0

    sput-object v0, Ldef/cmm;->ehP:Ljava/lang/reflect/Method;

    .line 74
    sget-object v0, Ldef/cmm;->ehP:Ljava/lang/reflect/Method;

    invoke-virtual {v0, v2}, Ljava/lang/reflect/Method;->setAccessible(Z)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    nop

    .line 76
    sget-boolean v0, Ldef/cmq;->DEBUG:Z

    if-eqz v0, :cond_0

    const-string v0, "SkinCompatUtils"

    const-string v3, "setV4WrappedDrawableWrappedDrawable No Such Method"

    .line 77
    invoke-static {v0, v3}, Ldef/cmq;->i(Ljava/lang/String;Ljava/lang/String;)V

    .line 81
    :cond_0
    :goto_0
    sget-object v0, Ldef/cmm;->ehP:Ljava/lang/reflect/Method;

    if-eqz v0, :cond_1

    .line 83
    :try_start_1
    sget-object v0, Ldef/cmm;->ehP:Ljava/lang/reflect/Method;

    new-array v2, v2, [Ljava/lang/Object;

    aput-object p1, v2, v1

    invoke-virtual {v0, p0, v2}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_1

    goto :goto_1

    :catch_1
    move-exception p0

    .line 85
    sget-boolean p1, Ldef/cmq;->DEBUG:Z

    if-eqz p1, :cond_1

    const-string p1, "SkinCompatUtils"

    .line 86
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "setV4WrappedDrawableWrappedDrawable invoke error: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p1, p0}, Ldef/cmq;->i(Ljava/lang/String;Ljava/lang/String;)V

    :cond_1
    :goto_1
    return-void
.end method

.method public static d(Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;)V
    .locals 6

    .line 128
    sget-object v0, Ldef/cmm;->ehK:Ljava/lang/Class;

    if-eqz v0, :cond_1

    .line 129
    sget-object v0, Ldef/cmm;->ehM:Ljava/lang/reflect/Method;

    const/4 v1, 0x0

    const/4 v2, 0x1

    if-nez v0, :cond_0

    .line 131
    :try_start_0
    sget-object v0, Ldef/cmm;->ehK:Ljava/lang/Class;

    const-string v3, "setWrappedDrawable"

    new-array v4, v2, [Ljava/lang/Class;

    const-class v5, Landroid/graphics/drawable/Drawable;

    aput-object v5, v4, v1

    invoke-virtual {v0, v3, v4}, Ljava/lang/Class;->getDeclaredMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0

    sput-object v0, Ldef/cmm;->ehM:Ljava/lang/reflect/Method;

    .line 132
    sget-object v0, Ldef/cmm;->ehM:Ljava/lang/reflect/Method;

    invoke-virtual {v0, v2}, Ljava/lang/reflect/Method;->setAccessible(Z)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    nop

    .line 134
    sget-boolean v0, Ldef/cmq;->DEBUG:Z

    if-eqz v0, :cond_0

    const-string v0, "SkinCompatUtils"

    const-string v3, "setV4DrawableWrapperWrappedDrawable No Such Method"

    .line 135
    invoke-static {v0, v3}, Ldef/cmq;->i(Ljava/lang/String;Ljava/lang/String;)V

    .line 139
    :cond_0
    :goto_0
    sget-object v0, Ldef/cmm;->ehM:Ljava/lang/reflect/Method;

    if-eqz v0, :cond_1

    .line 141
    :try_start_1
    sget-object v0, Ldef/cmm;->ehM:Ljava/lang/reflect/Method;

    new-array v2, v2, [Ljava/lang/Object;

    aput-object p1, v2, v1

    invoke-virtual {v0, p0, v2}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_1

    goto :goto_1

    :catch_1
    move-exception p0

    .line 143
    sget-boolean p1, Ldef/cmq;->DEBUG:Z

    if-eqz p1, :cond_1

    const-string p1, "SkinCompatUtils"

    .line 144
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "setV4DrawableWrapperWrappedDrawable invoke error: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p1, p0}, Ldef/cmq;->i(Ljava/lang/String;Ljava/lang/String;)V

    :cond_1
    :goto_1
    return-void
.end method
