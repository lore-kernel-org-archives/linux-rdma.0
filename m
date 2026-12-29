Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=52.187.6.220
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798579982;
	b=pOfvdGh3FbjQrNp67NuHaEBFxk0xlxtky/nNkwhqRvjturvAn+MkIf6vXWpDS+C+SFqL
	 qHrtmYFLBRUSQjtZ11kRIBwetNPP4GB3mNPBfE6iR4iOrj3gfaUROMpcnGFOWarojuXFC
	 ODNCTFYV88GdLCq7DcjakKarDVq+/KGC4XmVoqa8bjTkv93HOP+3zYF3Q9ejNUFuWHAxT
	 qzWlK6kOu0mgDMrGXekBPRZqgvexZUyG562e77xf0uIuhvKfQd35+oygTFK4Z4wEzHrli
	 07xIFXwNcguNU58j66YlYsJyP+2f9OLUHuhYcUxhyc+8cxNUPExTbnrjkxFey8dS1aA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798579982;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-CM-TRANSID:X-Coremail-Antispam:X-CM-SenderInfo;
	bh=j10R40K55AcMl0PC906c5UyzVvPO/eCtTiX2mVFL1sY=;
	b=hC8GDt52vdbIxmaexUOXB2gRNNO9JN4OILbNXT2qiySJVhTKEymaDaZnAPDKs7lf3TYJ
	 zJyCuvewUVxtgxuzTeOV0Q1epoW/5sC2tk0JR9aTl8Q29WYI9ShDKwV26+TUASEwNJtFe
	 2rkGY2ZXTW1MFReN127RkjS/zqmdSeAYLa4LpqSLb9xlBF9SmiLlnU6ychRgxEIQjYA8a
	 l3qyP+3MPAGYXTGNR7LwLGTKBgMhSNyx8q/wiwJeq/rNbXUSnwTeb4rD2/JjRy/R0v1/9
	 jJSCocIH9U49KEQT2iGh+HdnJCwjo8D8Qu0AYCFnSACRxWFls8Jc68s1MIWQMlbIMXw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mails.tsinghua.edu.cn;
	spf=pass smtp.mailfrom=mails.tsinghua.edu.cn;
	dkim=pass header.d=mails.tsinghua.edu.cn header.i=@mails.tsinghua.edu.cn header.a=rsa-sha256 header.s=dkim header.b=CQQ1KGbI;
	arc=none smtp.remote-ip=52.187.6.220
Received: from azure-sdnproxy.icoremail.net (azure-sdnproxy.icoremail.net [52.187.6.220])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 20870606A31F;
	Tue, 29 Dec 2026 21:32:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 20870606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=mails.tsinghua.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mails.tsinghua.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=mails.tsinghua.edu.cn header.i=@mails.tsinghua.edu.cn header.a=rsa-sha256 header.s=dkim header.b=CQQ1KGbI
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=mails.tsinghua.edu.cn; s=dkim; h=Received:From:To:Cc:Subject:
	Date:Message-ID:MIME-Version:Content-Transfer-Encoding; bh=j10R4
	0K55AcMl0PC906c5UyzVvPO/eCtTiX2mVFL1sY=; b=CQQ1KGbIotV/9ZOG0PLXS
	CnJYtO9ociqIEz+Eh66T4pJA95NqlhBvhljNfYP0JZdfdBeY5WJcCLPNggTyhqJ8
	c+w7lDCQRvzAjNSHuWcZyYbqDJogkYLBqsGsePuO92bX6GsPCKi8tVoA8VfvGiK2
	zD37+m8wYhnz5nwEpaZZFk=
Received: from localhost.localdomain (unknown [59.66.217.214])
	by web1 (Coremail) with UTF8SMTPA id yAQGZQDnb7v_JjRr1GdYAA--.5689S2;
	Wed, 30 Dec 2026 05:32:47 +0800 (CST)
From: Pei Wang <wang-p23@mails.tsinghua.edu.cn>
To: Tariq Toukan <tariqt@nvidia.com>,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S . Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>
Cc: Moshe Shemesh <moshe@nvidia.com>,
	Jiri Pirko <jiri@resnulli.us>,
	netdev@vger.kernel.org,
	linux-rdma@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH net] net/mlx4: avoid devl_lock deadlock with catastrophic error work on removal
Date: Wed, 30 Dec 2026 05:32:45 +0800
Message-ID: <20261229213245.9845-1-wang-p23@mails.tsinghua.edu.cn>
X-Mailer: git-send-email 2.54.0
X-Mailing-List: linux-rdma@vger.kernel.org
List-Id: <linux-rdma.vger.kernel.org>
List-Post: <mailto:linux-rdma@vger.kernel.org>
List-Help: <mailto:linux-rdma+help@vger.kernel.org>
List-Subscribe: <mailto:linux-rdma+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-rdma+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-rdma+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CM-TRANSID:yAQGZQDnb7v_JjRr1GdYAA--.5689S2
X-Coremail-Antispam: 1UD129KBjvJXoW3Gw1UArWrKw17ur47Aw4DCFg_yoW7urWDp3
	yaqas8GrW8XF1UXwsrZrWrXF1rCa1093y3CryfCr1Sq3W8AF13trn5tFW2k3WYkryDCa1I
	yr4kZ3WDua98tF7anT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDU0xBIdaVrnRJUUUBCb7Iv0xC_Kw4lb4IE77IF4wAFF20E14v26r4j6ryUM7CY07I2
	0VC2zVCF04k26cxKx2IYs7xG6rWj6s0DM7CIcVAFz4kK6r1j6r18M28lY4IEw2IIxxk0rw
	A2F7IY1VAKz4vEj48ve4kI8wA2z4x0Y4vE2Ix0cI8IcVAFwI0_JFI_Gr1l84ACjcxK6xII
	jxv20xvEc7CjxVAFwI0_Gr0_Cr1l84ACjcxK6I8E87Iv67AKxVW8Jr0_Cr1UM28EF7xvwV
	C2z280aVCY1x0267AKxVW8Jr0_Cr1UM2vYz4IE04k24VAvwVAKI4IrM2AIxVAIcxkEcVAq
	07x20xvEncxIr21l5I8CrVACY4xI64kE6c02F40Ex7xfMcIj6xIIjxv20xvE14v26r1j6r
	18McIj6I8E87Iv67AKxVWUJVW8JwAm72CE4IkC6x0Yz7v_Jr0_Gr1lF7xvr2IYc2Ij64vI
	r41lFIxGxcIEc7CjxVA2Y2ka0xkIwI1lc7CjxVAaw2AFwI0_Jw0_GFylc2xSY4AK67AK6F
	4l42xK82IYc2Ij64vIr41l4I8I3I0E4IkC6x0Yz7v_Jr0_Gr1lx2IqxVAqx4xG67AKxVWU
	JVWUGwC20s026x8GjcxK67AKxVWUGVWUWwC2zVAF1VAY17CE14v26r1q6r43MIIYrxkI7V
	AKI48JMIIF0xvE2Ix0cI8IcVAFwI0_Jr0_JF4lIxAIcVC0I7IYx2IY6xkF7I0E14v26r4j
	6F4UMIIF0xvE42xK8VAvwI8IcIk0rVWUJVWUCwCI42IY6I8E87Iv67AKxVWUJVW8JwCI42
	IY6I8E87Iv6xkF7I0E14v26r4j6r4UJbIYCTnIWIevJa73UjIFyTuYvjxUyE4iDUUUU
X-CM-SenderInfo: 5zdqwgrsstqzpdlo2hxwvl0wxkxdhvlgxou0/1tbiAgYQCWszunZJDAABsN

Commit 60d7ceea4b2a ("net/mlx4: Lock mlx4 devlink reload callback")
changed mlx4_handle_error_state() on persist->catas_wq to acquire the
devlink instance lock around mlx4_restart_one(), and also wrapped the
body of mlx4_remove_one() in devl_lock(). While holding devl_lock(),
mlx4_remove_one() flushes persist->catas_wq via mlx4_unload_one() ->
mlx4_unregister_device() -> mlx4_stop_catas_poll() and destroys it in
mlx4_catas_end(). If catas_reset() is already running on catas_wq and
waiting for devl_lock(), both threads deadlock.

After devlink_unregister(), mark interface_state with
MLX4_INTERFACE_STATE_DELETION (and MLX4_INTERFACE_STATE_NOWAIT on a
slave) under persist->interface_state_mutex and call
disable_work_sync(&persist->catas_work) before acquiring devl_lock().
This permanently prevents poll_catas() from queueing new work while
allowing any in-flight catas_reset() to acquire devl_lock(), observe
MLX4_INTERFACE_STATE_DELETION, and finish before teardown proceeds.
Keep persist->catas_wq and dev->persist allocated until after
mlx4_unload_one() disarms priv->catas_err.timer (since poll_catas()
references dev->persist->catas_wq when attempting queue_work() on the
disabled work item) and after devl_unlock(), and drop the now-redundant
deletion flush_workqueue() from mlx4_stop_catas_poll().

This potential deadlock was noted in an earlier public review comment on
netdev and independently confirmed with a static concurrency/deadlock
analysis tool and manual review of
drivers/net/ethernet/mellanox/mlx4/main.c and
drivers/net/ethernet/mellanox/mlx4/catas.c. It has not been observed on
physical ConnectX hardware in production; it was reproduced in a 5-vCPU
SMP QEMU VM (CONFIG_PROVE_LOCKING=y) using an out-of-tree kernel test
module with a kprobe delay on mlx4_enter_error_state() concurrently with
mlx4_remove_one(), triggering a lockdep circular locking dependency
warning and blocking both tasks:

  -> #1 ((wq_completion)mlx4_health){+.+.}-{0:0}:
         destroy_workqueue+0x53/0x2f0
         mlx4_catas_end+0x1c/0x30
         mlx4_remove_one+0x113/0x220

  -> #0 (&devlink->lock_key){+.+.}-{4:4}:
         devl_lock+0x12/0x20
         catas_reset+0x2c/0x90
         process_scheduled_works+0x38b/0x730

Not tested on real Mellanox mlx4 hardware (and hardware kselftests or
full active-interface HCA firmware unload were not run without ConnectX
hardware); tested with W=1 and sparse (C=1) builds, checkpatch.pl
--strict, and 5-vCPU SMP QEMU (CONFIG_PROVE_LOCKING=y) concurrency
regression runs via the test module exercising poll_catas() timer
re-arming and MLX4_DEVICE_STATE_INTERNAL_ERROR triggering on an emulated
slave device, mlx4_stop_catas_poll() timer disarming verified before
removal, disable_work_sync() re-queue rejection on catas_wq, and
down-state mlx4_remove_one() teardown concurrently with an in-flight
catas_reset() work item without deadlock or lockdep warnings.

Link: https://lore.kernel.org/r/179120246587.434549.3026247098770560135@kernel.org
Fixes: 60d7ceea4b2a ("net/mlx4: Lock mlx4 devlink reload callback")
Signed-off-by: Pei Wang <wang-p23@mails.tsinghua.edu.cn>
---
 drivers/net/ethernet/mellanox/mlx4/catas.c |  3 ---
 drivers/net/ethernet/mellanox/mlx4/main.c  | 12 +++++++-----
 2 files changed, 7 insertions(+), 8 deletions(-)

diff --git a/drivers/net/ethernet/mellanox/mlx4/catas.c b/drivers/net/ethernet/mellanox/mlx4/catas.c
index edcc6f662618..cd4165f3a2ed 100644
--- a/drivers/net/ethernet/mellanox/mlx4/catas.c
+++ b/drivers/net/ethernet/mellanox/mlx4/catas.c
@@ -311,9 +311,6 @@ void mlx4_stop_catas_poll(struct mlx4_dev *dev)
 		iounmap(priv->catas_err.map);
 		priv->catas_err.map = NULL;
 	}
-
-	if (dev->persist->interface_state & MLX4_INTERFACE_STATE_DELETION)
-		flush_workqueue(dev->persist->catas_wq);
 }
 
 int  mlx4_catas_init(struct mlx4_dev *dev)
diff --git a/drivers/net/ethernet/mellanox/mlx4/main.c b/drivers/net/ethernet/mellanox/mlx4/main.c
index c608f8b6e277..d5f088ec6484 100644
--- a/drivers/net/ethernet/mellanox/mlx4/main.c
+++ b/drivers/net/ethernet/mellanox/mlx4/main.c
@@ -4167,14 +4167,16 @@ static void mlx4_remove_one(struct pci_dev *pdev)
 
 	devlink_unregister(devlink);
 
-	devl_lock(devlink);
+	mutex_lock(&persist->interface_state_mutex);
 	if (mlx4_is_slave(dev))
 		persist->interface_state |= MLX4_INTERFACE_STATE_NOWAIT;
-
-	mutex_lock(&persist->interface_state_mutex);
 	persist->interface_state |= MLX4_INTERFACE_STATE_DELETION;
 	mutex_unlock(&persist->interface_state_mutex);
 
+	disable_work_sync(&persist->catas_work);
+
+	devl_lock(devlink);
+
 	/* Disabling SR-IOV is not allowed while there are active vf's */
 	if (mlx4_is_master(dev) && dev->flags & MLX4_FLAG_SRIOV) {
 		active_vfs = mlx4_how_many_lives_vf(dev);
@@ -4191,7 +4193,6 @@ static void mlx4_remove_one(struct pci_dev *pdev)
 		mlx4_unload_one(pdev);
 	else
 		mlx4_info(dev, "%s: interface is down\n", __func__);
-	mlx4_catas_end(dev);
 	mlx4_crdump_end(dev);
 	if (dev->flags & MLX4_FLAG_SRIOV && !active_vfs) {
 		mlx4_warn(dev, "Disabling SR-IOV\n");
@@ -4202,8 +4203,9 @@ static void mlx4_remove_one(struct pci_dev *pdev)
 	mlx4_pci_disable_device(dev);
 	devl_params_unregister(devlink, mlx4_devlink_params,
 			       ARRAY_SIZE(mlx4_devlink_params));
-	kfree(dev->persist);
 	devl_unlock(devlink);
+	mlx4_catas_end(dev);
+	kfree(dev->persist);
 	devlink_free(devlink);
 }
 
-- 
2.25.1

