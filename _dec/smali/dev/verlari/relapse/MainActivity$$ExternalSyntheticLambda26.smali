.class public final synthetic Ldev/verlari/relapse/MainActivity$$ExternalSyntheticLambda26;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Ldev/verlari/relapse/MainActivity;

.field public final synthetic f$1:Ljava/lang/String;

.field public final synthetic f$2:Ljava/lang/String;

.field public final synthetic f$3:Z


# direct methods
.method public synthetic constructor <init>(Ldev/verlari/relapse/MainActivity;Ljava/lang/String;Ljava/lang/String;Z)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Ldev/verlari/relapse/MainActivity$$ExternalSyntheticLambda26;->f$0:Ldev/verlari/relapse/MainActivity;

    iput-object p2, p0, Ldev/verlari/relapse/MainActivity$$ExternalSyntheticLambda26;->f$1:Ljava/lang/String;

    iput-object p3, p0, Ldev/verlari/relapse/MainActivity$$ExternalSyntheticLambda26;->f$2:Ljava/lang/String;

    iput-boolean p4, p0, Ldev/verlari/relapse/MainActivity$$ExternalSyntheticLambda26;->f$3:Z

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 4

    iget-object v0, p0, Ldev/verlari/relapse/MainActivity$$ExternalSyntheticLambda26;->f$0:Ldev/verlari/relapse/MainActivity;

    iget-object v1, p0, Ldev/verlari/relapse/MainActivity$$ExternalSyntheticLambda26;->f$1:Ljava/lang/String;

    iget-object v2, p0, Ldev/verlari/relapse/MainActivity$$ExternalSyntheticLambda26;->f$2:Ljava/lang/String;

    iget-boolean v3, p0, Ldev/verlari/relapse/MainActivity$$ExternalSyntheticLambda26;->f$3:Z

    invoke-virtual {v0, v1, v2, v3}, Ldev/verlari/relapse/MainActivity;->lambda$termRunCommand$250$dev-verlari-relapse-MainActivity(Ljava/lang/String;Ljava/lang/String;Z)V

    return-void
.end method
