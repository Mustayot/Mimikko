.class public Lcom/android/launcher3/f;
.super Ljava/lang/Object;
.source "AutoInstallsLayout.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/android/launcher3/f$d;,
        Lcom/android/launcher3/f$c;,
        Lcom/android/launcher3/f$e;,
        Lcom/android/launcher3/f$f;,
        Lcom/android/launcher3/f$b;,
        Lcom/android/launcher3/f$a;,
        Lcom/android/launcher3/f$g;
    }
.end annotation


# static fields
.field private static final LOGD:Z = false

.field private static final TAG:Ljava/lang/String; = "AutoInstalls"

.field private static final qA:Ljava/lang/String; = "appwidget"

.field private static final qB:Ljava/lang/String; = "shortcut"

.field private static final qC:Ljava/lang/String; = "extra"

.field private static final qD:Ljava/lang/String; = "container"

.field private static final qE:Ljava/lang/String; = "rank"

.field private static final qF:Ljava/lang/String; = "packageName"

.field private static final qG:Ljava/lang/String; = "className"

.field private static final qH:Ljava/lang/String; = "title"

.field private static final qI:Ljava/lang/String; = "screen"

.field protected static final qJ:Ljava/lang/String; = "x"

.field protected static final qK:Ljava/lang/String; = "y"

.field private static final qL:Ljava/lang/String; = "spanX"

.field private static final qM:Ljava/lang/String; = "spanY"

.field private static final qN:Ljava/lang/String; = "icon"

.field private static final qO:Ljava/lang/String; = "url"

.field private static final qP:Ljava/lang/String; = "workspace"

.field private static final qQ:Ljava/lang/String; = "key"

.field private static final qR:Ljava/lang/String; = "value"

.field private static final qS:Ljava/lang/String;

.field private static final qT:Ljava/lang/String; = "com.android.launcher.action.APPWIDGET_DEFAULT_WORKSPACE_CONFIGURE"

.field static final qp:Ljava/lang/String; = "android.autoinstalls.config.action.PLAY_AUTO_INSTALL"

.field private static final qr:Ljava/lang/String; = "default_layout_%dx%d_h%s"

.field private static final qt:Ljava/lang/String; = "default_layout_%dx%d"

.field private static final qu:Ljava/lang/String; = "default_layout"

.field private static final qv:Ljava/lang/String; = "include"

.field private static final qw:Ljava/lang/String; = "workspace"

.field private static final qx:Ljava/lang/String; = "appicon"

.field private static final qy:Ljava/lang/String; = "autoinstall"

.field private static final qz:Ljava/lang/String; = "folder"


# instance fields
.field final mContext:Landroid/content/Context;

.field protected final mLayoutId:I

.field protected final mSourceRes:Landroid/content/res/Resources;

.field final qU:Landroid/appwidget/AppWidgetHost;

.field protected final qV:Lcom/android/launcher3/f$d;

.field protected final qW:Landroid/content/pm/PackageManager;

.field private final qX:Lcom/android/launcher3/y;

.field protected final qY:I

.field protected final qZ:I

.field private final ra:[J

.field protected rb:Landroid/content/ContentValues;

.field protected final rc:Ljava/lang/String;

.field protected rd:Landroid/database/sqlite/SQLiteDatabase;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    const/16 v0, -0x65

    .line 145
    invoke-static {v0}, Lcom/android/launcher3/al$d;->af(I)Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/android/launcher3/f;->qS:Ljava/lang/String;

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/appwidget/AppWidgetHost;Lcom/android/launcher3/f$d;Landroid/content/res/Resources;ILjava/lang/String;)V
    .locals 1

    .line 170
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x2

    .line 162
    new-array v0, v0, [J

    iput-object v0, p0, Lcom/android/launcher3/f;->ra:[J

    .line 171
    iput-object p1, p0, Lcom/android/launcher3/f;->mContext:Landroid/content/Context;

    .line 172
    iput-object p2, p0, Lcom/android/launcher3/f;->qU:Landroid/appwidget/AppWidgetHost;

    .line 173
    iput-object p3, p0, Lcom/android/launcher3/f;->qV:Lcom/android/launcher3/f$d;

    .line 175
    invoke-virtual {p1}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object p2

    iput-object p2, p0, Lcom/android/launcher3/f;->qW:Landroid/content/pm/PackageManager;

    .line 176
    new-instance p2, Landroid/content/ContentValues;

    invoke-direct {p2}, Landroid/content/ContentValues;-><init>()V

    iput-object p2, p0, Lcom/android/launcher3/f;->rb:Landroid/content/ContentValues;

    .line 177
    iput-object p6, p0, Lcom/android/launcher3/f;->rc:Ljava/lang/String;

    .line 179
    iput-object p4, p0, Lcom/android/launcher3/f;->mSourceRes:Landroid/content/res/Resources;

    .line 180
    iput p5, p0, Lcom/android/launcher3/f;->mLayoutId:I

    .line 182
    invoke-static {p1}, Lcom/android/launcher3/ad;->U(Landroid/content/Context;)Lcom/android/launcher3/y;

    move-result-object p1

    iput-object p1, p0, Lcom/android/launcher3/f;->qX:Lcom/android/launcher3/y;

    .line 183
    iget-object p1, p0, Lcom/android/launcher3/f;->qX:Lcom/android/launcher3/y;

    iget p1, p1, Lcom/android/launcher3/y;->numRows:I

    iput p1, p0, Lcom/android/launcher3/f;->qY:I

    .line 184
    iget-object p1, p0, Lcom/android/launcher3/f;->qX:Lcom/android/launcher3/y;

    iget p1, p1, Lcom/android/launcher3/y;->numColumns:I

    iput p1, p0, Lcom/android/launcher3/f;->qZ:I

    return-void
.end method

.method protected static a(Landroid/content/res/XmlResourceParser;Ljava/lang/String;I)I
    .locals 1

    const-string v0, "http://schemas.android.com/apk/res-auto/com.android.launcher3"

    .line 662
    invoke-interface {p0, v0, p1, p2}, Landroid/content/res/XmlResourceParser;->getAttributeResourceValue(Ljava/lang/String;Ljava/lang/String;I)I

    move-result v0

    if-ne v0, p2, :cond_0

    const/4 v0, 0x0

    .line 666
    invoke-interface {p0, v0, p1, p2}, Landroid/content/res/XmlResourceParser;->getAttributeResourceValue(Ljava/lang/String;Ljava/lang/String;I)I

    move-result v0

    :cond_0
    return v0
.end method

.method static a(Landroid/content/Context;Landroid/appwidget/AppWidgetHost;Lcom/android/launcher3/f$d;)Lcom/android/launcher3/f;
    .locals 2

    const-string v0, "android.autoinstalls.config.action.PLAY_AUTO_INSTALL"

    .line 69
    invoke-virtual {p0}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v1

    .line 68
    invoke-static {v0, v1}, Lcom/android/launcher3/bf;->a(Ljava/lang/String;Landroid/content/pm/PackageManager;)Landroid/util/Pair;

    move-result-object v0

    if-nez v0, :cond_0

    const/4 p0, 0x0

    return-object p0

    .line 73
    :cond_0
    iget-object v1, v0, Landroid/util/Pair;->first:Ljava/lang/Object;

    check-cast v1, Ljava/lang/String;

    iget-object v0, v0, Landroid/util/Pair;->second:Ljava/lang/Object;

    check-cast v0, Landroid/content/res/Resources;

    invoke-static {p0, v1, v0, p1, p2}, Lcom/android/launcher3/f;->a(Landroid/content/Context;Ljava/lang/String;Landroid/content/res/Resources;Landroid/appwidget/AppWidgetHost;Lcom/android/launcher3/f$d;)Lcom/android/launcher3/f;

    move-result-object p0

    return-object p0
.end method

.method static a(Landroid/content/Context;Ljava/lang/String;Landroid/content/res/Resources;Landroid/appwidget/AppWidgetHost;Lcom/android/launcher3/f$d;)Lcom/android/launcher3/f;
    .locals 10

    .line 79
    invoke-static {p0}, Lcom/android/launcher3/ad;->U(Landroid/content/Context;)Lcom/android/launcher3/y;

    move-result-object v0

    .line 82
    sget-object v1, Ljava/util/Locale;->ENGLISH:Ljava/util/Locale;

    const-string v2, "default_layout_%dx%d_h%s"

    const/4 v3, 0x3

    new-array v3, v3, [Ljava/lang/Object;

    iget v4, v0, Lcom/android/launcher3/y;->numColumns:I

    .line 83
    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    const/4 v5, 0x0

    aput-object v4, v3, v5

    iget v4, v0, Lcom/android/launcher3/y;->numRows:I

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    const/4 v6, 0x1

    aput-object v4, v3, v6

    iget v4, v0, Lcom/android/launcher3/y;->numHotseatIcons:I

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    const/4 v7, 0x2

    aput-object v4, v3, v7

    .line 82
    invoke-static {v1, v2, v3}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    const-string v2, "xml"

    .line 84
    invoke-virtual {p2, v1, v2, p1}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result v2

    if-nez v2, :cond_0

    const-string v2, "AutoInstalls"

    .line 88
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "Formatted layout: "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, " not found. Trying layout without hosteat"

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v2, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 90
    sget-object v1, Ljava/util/Locale;->ENGLISH:Ljava/util/Locale;

    const-string v2, "default_layout_%dx%d"

    new-array v3, v7, [Ljava/lang/Object;

    iget v4, v0, Lcom/android/launcher3/y;->numColumns:I

    .line 91
    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    aput-object v4, v3, v5

    iget v0, v0, Lcom/android/launcher3/y;->numRows:I

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    aput-object v0, v3, v6

    .line 90
    invoke-static {v1, v2, v3}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    const-string v0, "xml"

    .line 92
    invoke-virtual {p2, v1, v0, p1}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result v2

    :cond_0
    if-nez v2, :cond_1

    const-string v0, "AutoInstalls"

    .line 97
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Formatted layout: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, " not found. Trying the default layout"

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    const-string v0, "default_layout"

    const-string v1, "xml"

    .line 98
    invoke-virtual {p2, v0, v1, p1}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result v2

    :cond_1
    move v8, v2

    if-nez v8, :cond_2

    const-string p0, "AutoInstalls"

    .line 102
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    const-string p3, "Layout definition not found in package: "

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    const/4 p0, 0x0

    return-object p0

    .line 105
    :cond_2
    new-instance p1, Lcom/android/launcher3/f;

    const-string v9, "workspace"

    move-object v3, p1

    move-object v4, p0

    move-object v5, p3

    move-object v6, p4

    move-object v7, p2

    invoke-direct/range {v3 .. v9}, Lcom/android/launcher3/f;-><init>(Landroid/content/Context;Landroid/appwidget/AppWidgetHost;Lcom/android/launcher3/f$d;Landroid/content/res/Resources;ILjava/lang/String;)V

    return-object p1
.end method

.method protected static a(Landroid/content/res/XmlResourceParser;Ljava/lang/String;)Ljava/lang/String;
    .locals 1

    const-string v0, "http://schemas.android.com/apk/res-auto/com.android.launcher3"

    .line 648
    invoke-interface {p0, v0, p1}, Landroid/content/res/XmlResourceParser;->getAttributeValue(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    if-nez v0, :cond_0

    const/4 v0, 0x0

    .line 651
    invoke-interface {p0, v0, p1}, Landroid/content/res/XmlResourceParser;->getAttributeValue(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    :cond_0
    return-object v0
.end method

.method static a(Landroid/content/ContentValues;Landroid/content/ContentValues;Ljava/lang/String;)V
    .locals 0

    .line 678
    invoke-virtual {p0, p2}, Landroid/content/ContentValues;->getAsInteger(Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object p0

    invoke-virtual {p1, p2, p0}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    return-void
.end method

.method protected static a(Lorg/xmlpull/v1/XmlPullParser;Ljava/lang/String;)V
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/xmlpull/v1/XmlPullParserException;,
            Ljava/io/IOException;
        }
    .end annotation

    .line 620
    :goto_0
    invoke-interface {p0}, Lorg/xmlpull/v1/XmlPullParser;->next()I

    move-result v0

    const/4 v1, 0x2

    if-eq v0, v1, :cond_0

    const/4 v2, 0x1

    if-eq v0, v2, :cond_0

    goto :goto_0

    :cond_0
    if-ne v0, v1, :cond_2

    .line 627
    invoke-interface {p0}, Lorg/xmlpull/v1/XmlPullParser;->getName()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    return-void

    .line 628
    :cond_1
    new-instance v0, Lorg/xmlpull/v1/XmlPullParserException;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Unexpected start tag: found "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-interface {p0}, Lorg/xmlpull/v1/XmlPullParser;->getName()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p0, ", expected "

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-direct {v0, p0}, Lorg/xmlpull/v1/XmlPullParserException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 624
    :cond_2
    new-instance p0, Lorg/xmlpull/v1/XmlPullParserException;

    const-string p1, "No start tag found"

    invoke-direct {p0, p1}, Lorg/xmlpull/v1/XmlPullParserException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method protected static j(Ljava/lang/String;I)Ljava/lang/String;
    .locals 1

    .line 634
    invoke-static {p0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_0

    .line 635
    invoke-static {p0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v0

    if-gez v0, :cond_0

    add-int/2addr p1, v0

    .line 637
    invoke-static {p1}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_0
    return-object p0
.end method


# virtual methods
.method protected a(ILjava/util/ArrayList;)I
    .locals 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I",
            "Ljava/util/ArrayList<",
            "Ljava/lang/Long;",
            ">;)I"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/xmlpull/v1/XmlPullParserException;,
            Ljava/io/IOException;
        }
    .end annotation

    .line 205
    iget-object v0, p0, Lcom/android/launcher3/f;->mSourceRes:Landroid/content/res/Resources;

    invoke-virtual {v0, p1}, Landroid/content/res/Resources;->getXml(I)Landroid/content/res/XmlResourceParser;

    move-result-object p1

    .line 206
    iget-object v0, p0, Lcom/android/launcher3/f;->rc:Ljava/lang/String;

    invoke-static {p1, v0}, Lcom/android/launcher3/f;->a(Lorg/xmlpull/v1/XmlPullParser;Ljava/lang/String;)V

    .line 207
    invoke-interface {p1}, Landroid/content/res/XmlResourceParser;->getDepth()I

    move-result v0

    .line 209
    invoke-virtual {p0}, Lcom/android/launcher3/f;->gR()Landroid/util/ArrayMap;

    move-result-object v1

    const/4 v2, 0x0

    .line 212
    :goto_0
    invoke-interface {p1}, Landroid/content/res/XmlResourceParser;->next()I

    move-result v3

    const/4 v4, 0x3

    if-ne v3, v4, :cond_0

    .line 213
    invoke-interface {p1}, Landroid/content/res/XmlResourceParser;->getDepth()I

    move-result v4

    if-le v4, v0, :cond_2

    :cond_0
    const/4 v4, 0x1

    if-eq v3, v4, :cond_2

    const/4 v4, 0x2

    if-eq v3, v4, :cond_1

    goto :goto_0

    .line 217
    :cond_1
    invoke-virtual {p0, p1, v1, p2}, Lcom/android/launcher3/f;->a(Landroid/content/res/XmlResourceParser;Landroid/util/ArrayMap;Ljava/util/ArrayList;)I

    move-result v3

    add-int/2addr v2, v3

    goto :goto_0

    :cond_2
    return v2
.end method

.method protected a(Landroid/content/res/XmlResourceParser;Landroid/util/ArrayMap;Ljava/util/ArrayList;)I
    .locals 10
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/res/XmlResourceParser;",
            "Landroid/util/ArrayMap<",
            "Ljava/lang/String;",
            "Lcom/android/launcher3/f$g;",
            ">;",
            "Ljava/util/ArrayList<",
            "Ljava/lang/Long;",
            ">;)I"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/xmlpull/v1/XmlPullParserException;,
            Ljava/io/IOException;
        }
    .end annotation

    const-string v0, "include"

    .line 248
    invoke-interface {p1}, Landroid/content/res/XmlResourceParser;->getName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_1

    const-string p2, "workspace"

    .line 249
    invoke-static {p1, p2, v1}, Lcom/android/launcher3/f;->a(Landroid/content/res/XmlResourceParser;Ljava/lang/String;I)I

    move-result p1

    if-eqz p1, :cond_0

    .line 252
    invoke-virtual {p0, p1, p3}, Lcom/android/launcher3/f;->a(ILjava/util/ArrayList;)I

    move-result p1

    return p1

    :cond_0
    return v1

    .line 258
    :cond_1
    iget-object v0, p0, Lcom/android/launcher3/f;->rb:Landroid/content/ContentValues;

    invoke-virtual {v0}, Landroid/content/ContentValues;->clear()V

    .line 259
    iget-object v0, p0, Lcom/android/launcher3/f;->ra:[J

    invoke-virtual {p0, p1, v0}, Lcom/android/launcher3/f;->a(Landroid/content/res/XmlResourceParser;[J)V

    .line 260
    iget-object v0, p0, Lcom/android/launcher3/f;->ra:[J

    aget-wide v2, v0, v1

    .line 261
    iget-object v0, p0, Lcom/android/launcher3/f;->ra:[J

    const/4 v4, 0x1

    aget-wide v5, v0, v4

    .line 263
    iget-object v0, p0, Lcom/android/launcher3/f;->rb:Landroid/content/ContentValues;

    const-string v7, "container"

    invoke-static {v2, v3}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v8

    invoke-virtual {v0, v7, v8}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Long;)V

    .line 264
    iget-object v0, p0, Lcom/android/launcher3/f;->rb:Landroid/content/ContentValues;

    const-string v7, "screen"

    invoke-static {v5, v6}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v8

    invoke-virtual {v0, v7, v8}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Long;)V

    .line 266
    iget-object v0, p0, Lcom/android/launcher3/f;->rb:Landroid/content/ContentValues;

    const-string v7, "cellX"

    const-string v8, "x"

    .line 267
    invoke-static {p1, v8}, Lcom/android/launcher3/f;->a(Landroid/content/res/XmlResourceParser;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    iget v9, p0, Lcom/android/launcher3/f;->qZ:I

    invoke-static {v8, v9}, Lcom/android/launcher3/f;->j(Ljava/lang/String;I)Ljava/lang/String;

    move-result-object v8

    .line 266
    invoke-virtual {v0, v7, v8}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 268
    iget-object v0, p0, Lcom/android/launcher3/f;->rb:Landroid/content/ContentValues;

    const-string v7, "cellY"

    const-string v8, "y"

    .line 269
    invoke-static {p1, v8}, Lcom/android/launcher3/f;->a(Landroid/content/res/XmlResourceParser;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    iget v9, p0, Lcom/android/launcher3/f;->qY:I

    invoke-static {v8, v9}, Lcom/android/launcher3/f;->j(Ljava/lang/String;I)Ljava/lang/String;

    move-result-object v8

    .line 268
    invoke-virtual {v0, v7, v8}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 271
    invoke-interface {p1}, Landroid/content/res/XmlResourceParser;->getName()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p2, v0}, Landroid/util/ArrayMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Lcom/android/launcher3/f$g;

    if-nez p2, :cond_2

    return v1

    .line 276
    :cond_2
    invoke-interface {p2, p1}, Lcom/android/launcher3/f$g;->a(Landroid/content/res/XmlResourceParser;)J

    move-result-wide p1

    const-wide/16 v7, 0x0

    cmp-long v0, p1, v7

    if-ltz v0, :cond_4

    .line 279
    invoke-static {v5, v6}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p1

    invoke-virtual {p3, p1}, Ljava/util/ArrayList;->contains(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_3

    const-wide/16 p1, -0x64

    cmp-long v0, v2, p1

    if-nez v0, :cond_3

    .line 281
    invoke-static {v5, v6}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p1

    invoke-virtual {p3, p1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :cond_3
    return v4

    :cond_4
    return v1
.end method

.method public a(Landroid/database/sqlite/SQLiteDatabase;Ljava/util/ArrayList;)I
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/database/sqlite/SQLiteDatabase;",
            "Ljava/util/ArrayList<",
            "Ljava/lang/Long;",
            ">;)I"
        }
    .end annotation

    .line 191
    iput-object p1, p0, Lcom/android/launcher3/f;->rd:Landroid/database/sqlite/SQLiteDatabase;

    .line 193
    :try_start_0
    iget p1, p0, Lcom/android/launcher3/f;->mLayoutId:I

    invoke-virtual {p0, p1, p2}, Lcom/android/launcher3/f;->a(ILjava/util/ArrayList;)I

    move-result p1
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return p1

    :catch_0
    move-exception p1

    const-string p2, "AutoInstalls"

    .line 195
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "Error parsing layout: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p2, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    const/4 p1, -0x1

    return p1
.end method

.method protected a(Ljava/lang/String;Landroid/content/Intent;I)J
    .locals 5

    .line 289
    iget-object v0, p0, Lcom/android/launcher3/f;->qV:Lcom/android/launcher3/f$d;

    invoke-interface {v0}, Lcom/android/launcher3/f$d;->gS()J

    move-result-wide v0

    .line 290
    iget-object v2, p0, Lcom/android/launcher3/f;->rb:Landroid/content/ContentValues;

    const-string v3, "intent"

    const/4 v4, 0x0

    invoke-virtual {p2, v4}, Landroid/content/Intent;->toUri(I)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {v2, v3, p2}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 291
    iget-object p2, p0, Lcom/android/launcher3/f;->rb:Landroid/content/ContentValues;

    const-string v2, "title"

    invoke-virtual {p2, v2, p1}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 292
    iget-object p1, p0, Lcom/android/launcher3/f;->rb:Landroid/content/ContentValues;

    const-string p2, "itemType"

    invoke-static {p3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p3

    invoke-virtual {p1, p2, p3}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    .line 293
    iget-object p1, p0, Lcom/android/launcher3/f;->rb:Landroid/content/ContentValues;

    const-string p2, "spanX"

    const/4 p3, 0x1

    invoke-static {p3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-virtual {p1, p2, v2}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    .line 294
    iget-object p1, p0, Lcom/android/launcher3/f;->rb:Landroid/content/ContentValues;

    const-string p2, "spanY"

    invoke-static {p3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p3

    invoke-virtual {p1, p2, p3}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    .line 295
    iget-object p1, p0, Lcom/android/launcher3/f;->rb:Landroid/content/ContentValues;

    const-string p2, "_id"

    invoke-static {v0, v1}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p3

    invoke-virtual {p1, p2, p3}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Long;)V

    .line 296
    iget-object p1, p0, Lcom/android/launcher3/f;->qV:Lcom/android/launcher3/f$d;

    iget-object p2, p0, Lcom/android/launcher3/f;->rd:Landroid/database/sqlite/SQLiteDatabase;

    iget-object p3, p0, Lcom/android/launcher3/f;->rb:Landroid/content/ContentValues;

    invoke-interface {p1, p2, p3}, Lcom/android/launcher3/f$d;->a(Landroid/database/sqlite/SQLiteDatabase;Landroid/content/ContentValues;)J

    move-result-wide p1

    const-wide/16 v2, 0x0

    cmp-long p3, p1, v2

    if-gez p3, :cond_0

    const-wide/16 p1, -0x1

    return-wide p1

    :cond_0
    return-wide v0
.end method

.method protected a(Landroid/content/res/XmlResourceParser;[J)V
    .locals 6

    .line 227
    sget-object v0, Lcom/android/launcher3/f;->qS:Ljava/lang/String;

    const-string v1, "container"

    invoke-static {p1, v1}, Lcom/android/launcher3/f;->a(Landroid/content/res/XmlResourceParser;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    const/4 v1, 0x1

    const/4 v2, 0x0

    if-eqz v0, :cond_1

    const-wide/16 v3, -0x65

    .line 228
    aput-wide v3, p2, v2

    const-string v0, "rank"

    .line 230
    invoke-static {p1, v0}, Lcom/android/launcher3/f;->a(Landroid/content/res/XmlResourceParser;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Ljava/lang/Long;->parseLong(Ljava/lang/String;)J

    move-result-wide v2

    .line 231
    iget-object p1, p0, Lcom/android/launcher3/f;->qX:Lcom/android/launcher3/y;

    invoke-virtual {p1}, Lcom/android/launcher3/y;->iP()I

    move-result p1

    int-to-long v4, p1

    cmp-long p1, v2, v4

    if-gez p1, :cond_0

    goto :goto_0

    :cond_0
    const-wide/16 v4, 0x1

    add-long/2addr v2, v4

    :goto_0
    aput-wide v2, p2, v1

    goto :goto_1

    :cond_1
    const-wide/16 v3, -0x64

    .line 234
    aput-wide v3, p2, v2

    const-string v0, "screen"

    .line 235
    invoke-static {p1, v0}, Lcom/android/launcher3/f;->a(Landroid/content/res/XmlResourceParser;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Ljava/lang/Long;->parseLong(Ljava/lang/String;)J

    move-result-wide v2

    aput-wide v2, p2, v1

    :goto_1
    return-void
.end method

.method protected gQ()Landroid/util/ArrayMap;
    .locals 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Landroid/util/ArrayMap<",
            "Ljava/lang/String;",
            "Lcom/android/launcher3/f$g;",
            ">;"
        }
    .end annotation

    .line 304
    new-instance v0, Landroid/util/ArrayMap;

    invoke-direct {v0}, Landroid/util/ArrayMap;-><init>()V

    const-string v1, "appicon"

    .line 305
    new-instance v2, Lcom/android/launcher3/f$a;

    invoke-direct {v2, p0}, Lcom/android/launcher3/f$a;-><init>(Lcom/android/launcher3/f;)V

    invoke-virtual {v0, v1, v2}, Landroid/util/ArrayMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string v1, "autoinstall"

    .line 306
    new-instance v2, Lcom/android/launcher3/f$b;

    invoke-direct {v2, p0}, Lcom/android/launcher3/f$b;-><init>(Lcom/android/launcher3/f;)V

    invoke-virtual {v0, v1, v2}, Landroid/util/ArrayMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string v1, "shortcut"

    .line 307
    new-instance v2, Lcom/android/launcher3/f$f;

    iget-object v3, p0, Lcom/android/launcher3/f;->mSourceRes:Landroid/content/res/Resources;

    invoke-direct {v2, p0, v3}, Lcom/android/launcher3/f$f;-><init>(Lcom/android/launcher3/f;Landroid/content/res/Resources;)V

    invoke-virtual {v0, v1, v2}, Landroid/util/ArrayMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-object v0
.end method

.method protected gR()Landroid/util/ArrayMap;
    .locals 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Landroid/util/ArrayMap<",
            "Ljava/lang/String;",
            "Lcom/android/launcher3/f$g;",
            ">;"
        }
    .end annotation

    .line 312
    new-instance v0, Landroid/util/ArrayMap;

    invoke-direct {v0}, Landroid/util/ArrayMap;-><init>()V

    const-string v1, "appicon"

    .line 313
    new-instance v2, Lcom/android/launcher3/f$a;

    invoke-direct {v2, p0}, Lcom/android/launcher3/f$a;-><init>(Lcom/android/launcher3/f;)V

    invoke-virtual {v0, v1, v2}, Landroid/util/ArrayMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string v1, "autoinstall"

    .line 314
    new-instance v2, Lcom/android/launcher3/f$b;

    invoke-direct {v2, p0}, Lcom/android/launcher3/f$b;-><init>(Lcom/android/launcher3/f;)V

    invoke-virtual {v0, v1, v2}, Landroid/util/ArrayMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string v1, "folder"

    .line 315
    new-instance v2, Lcom/android/launcher3/f$c;

    invoke-direct {v2, p0}, Lcom/android/launcher3/f$c;-><init>(Lcom/android/launcher3/f;)V

    invoke-virtual {v0, v1, v2}, Landroid/util/ArrayMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string v1, "appwidget"

    .line 316
    new-instance v2, Lcom/android/launcher3/f$e;

    invoke-direct {v2, p0}, Lcom/android/launcher3/f$e;-><init>(Lcom/android/launcher3/f;)V

    invoke-virtual {v0, v1, v2}, Landroid/util/ArrayMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string v1, "shortcut"

    .line 317
    new-instance v2, Lcom/android/launcher3/f$f;

    iget-object v3, p0, Lcom/android/launcher3/f;->mSourceRes:Landroid/content/res/Resources;

    invoke-direct {v2, p0, v3}, Lcom/android/launcher3/f$f;-><init>(Lcom/android/launcher3/f;Landroid/content/res/Resources;)V

    invoke-virtual {v0, v1, v2}, Landroid/util/ArrayMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-object v0
.end method
