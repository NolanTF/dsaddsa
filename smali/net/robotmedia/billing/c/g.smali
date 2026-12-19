.class public Lnet/robotmedia/billing/c/g;
.super Ljava/lang/Object;


# static fields
.field private static a:Ljava/util/HashSet;

.field private static final b:Ljava/security/SecureRandom;

.field private static final c:Ljava/lang/String;

.field private static d:Lnet/robotmedia/billing/c/a;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    new-instance v0, Ljava/util/HashSet;

    invoke-direct {v0}, Ljava/util/HashSet;-><init>()V

    sput-object v0, Lnet/robotmedia/billing/c/g;->a:Ljava/util/HashSet;

    new-instance v0, Ljava/security/SecureRandom;

    invoke-direct {v0}, Ljava/security/SecureRandom;-><init>()V

    sput-object v0, Lnet/robotmedia/billing/c/g;->b:Ljava/security/SecureRandom;

    const-class v0, Lnet/robotmedia/billing/c/g;

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lnet/robotmedia/billing/c/g;->c:Ljava/lang/String;

    const/4 v0, 0x0

    sput-object v0, Lnet/robotmedia/billing/c/g;->d:Lnet/robotmedia/billing/c/a;

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static a()J
    .locals 4

    sget-object v0, Lnet/robotmedia/billing/c/g;->b:Ljava/security/SecureRandom;

    invoke-virtual {v0}, Ljava/security/SecureRandom;->nextLong()J

    move-result-wide v0

    sget-object v2, Lnet/robotmedia/billing/c/g;->a:Ljava/util/HashSet;

    invoke-static {v0, v1}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z

    return-wide v0
.end method

.method public static a(Landroid/content/Context;[BLjava/lang/String;)Ljava/lang/String;
    .locals 1

    invoke-static {p0, p1}, Lnet/robotmedia/billing/c/g;->a(Landroid/content/Context;[B)Lnet/robotmedia/billing/c/a;

    move-result-object v0

    invoke-virtual {v0, p2}, Lnet/robotmedia/billing/c/a;->a(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method private static a(Landroid/content/Context;[B)Lnet/robotmedia/billing/c/a;
    .locals 3

    sget-object v0, Lnet/robotmedia/billing/c/g;->d:Lnet/robotmedia/billing/c/a;

    if-nez v0, :cond_0

    invoke-static {p0}, Lnet/robotmedia/billing/c/f;->a(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v1

    const-string v2, "android_id"

    invoke-static {v1, v2}, Landroid/provider/Settings$Secure;->getString(Landroid/content/ContentResolver;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-static {v0}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    invoke-direct {v2, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {p0}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    new-instance v1, Lnet/robotmedia/billing/c/a;

    invoke-direct {v1, p1, v0}, Lnet/robotmedia/billing/c/a;-><init>([BLjava/lang/String;)V

    sput-object v1, Lnet/robotmedia/billing/c/g;->d:Lnet/robotmedia/billing/c/a;

    :cond_0
    sget-object v0, Lnet/robotmedia/billing/c/g;->d:Lnet/robotmedia/billing/c/a;

    return-object v0
.end method

.method public static a(J)Z
    .locals 2

    sget-object v0, Lnet/robotmedia/billing/c/g;->a:Ljava/util/HashSet;

    invoke-static {p0, p1}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/util/HashSet;->contains(Ljava/lang/Object;)Z

    move-result v0

    return v0
.end method

.method public static b(Landroid/content/Context;[BLjava/lang/String;)Ljava/lang/String;
    .locals 2

    invoke-static {p0, p1}, Lnet/robotmedia/billing/c/g;->a(Landroid/content/Context;[B)Lnet/robotmedia/billing/c/a;

    move-result-object v0

    :try_start_0
    invoke-virtual {v0, p2}, Lnet/robotmedia/billing/c/a;->b(Ljava/lang/String;)Ljava/lang/String;
    :try_end_0
    .catch Lnet/robotmedia/billing/c/b; {:try_start_0 .. :try_end_0} :catch_0

    move-result-object v0

    :goto_0
    return-object v0

    :catch_0
    move-exception v0

    sget-object v0, Lnet/robotmedia/billing/c/g;->c:Ljava/lang/String;

    const-string v1, "Invalid obfuscated data or key"

    invoke-static {v0, v1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    const/4 v0, 0x0

    goto :goto_0
.end method

.method public static b(J)V
    .locals 2

    sget-object v0, Lnet/robotmedia/billing/c/g;->a:Ljava/util/HashSet;

    invoke-static {p0, p1}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/util/HashSet;->remove(Ljava/lang/Object;)Z

    return-void
.end method
