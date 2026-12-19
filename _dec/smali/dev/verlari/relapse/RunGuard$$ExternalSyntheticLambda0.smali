.class public final synthetic Ldev/verlari/relapse/RunGuard$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Ldev/verlari/relapse/RunGuard;


# direct methods
.method public synthetic constructor <init>(Ldev/verlari/relapse/RunGuard;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Ldev/verlari/relapse/RunGuard$$ExternalSyntheticLambda0;->f$0:Ldev/verlari/relapse/RunGuard;

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 1

    iget-object v0, p0, Ldev/verlari/relapse/RunGuard$$ExternalSyntheticLambda0;->f$0:Ldev/verlari/relapse/RunGuard;

    invoke-virtual {v0}, Landroid/app/Service;->stopSelf()V

    return-void
.end method
