Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=207.46.229.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798576362;
	b=KcLBITIBclnYWV0CkAVajQpLpB70JV+cNbrUgWDXQZRoNpd08kZw1WfznyRC7g5n+fhK
	 w5d7b/rjbJew0PuUor3pT43MtD54tMJYcL8wSlrAc8tJL7/xpnSXQ9rPylV4QPn/lO6mN
	 nGqoN8GvUHkvB/sIgq38R4hRZhhOzggSu2GFE2s8cKK4szQOgoLszfNwFoJCiZleEee9N
	 2cfWbaNXdsAmcfpl70Yiruw7qxX3yzLHxjQ/msjW3U2kO4r7mlh5pdiAv6tFWKaOkymhq
	 9H7DtfHoCueSRs/sev++BNROTpAYr5c4IF5OYSllmfe2o66RiNY4b166jO0V/DfkU8g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798576362;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-CM-TRANSID:X-Coremail-Antispam:X-CM-SenderInfo;
	bh=mj4T3m9N+w+eylbajq4wxU9XOF+fSjm3TA09w21Vk8Y=;
	b=C7SBt/TB0v2YVMNS6kch4AYZnHqHLgV+eoc1NSGXcLNTmPng2zlmBtcwWrH8p77M5h4g
	 zcdcg3HAt1Td6Qvh5pvYHsS78XMq8t6iTOUKpiYSFXovmJibabOSEr2S7bBu7hq3BUoio
	 CtJA4xI/JFJBSt3zlYK48bKHQT+jfC0mJp/TpwLyDy+uXA/j23TxVcUXc2DYA6400ckzI
	 R8O8xv7RyL72E2sCnN3M67uuu3c+fBJQtevMCQiwxj3xXgzJhxU/p0OeFl9zBSMxl7T2P
	 jpRCiIBkCelpNZec83jO90MMBuNqJotfy3keAAn52yM8L83iv4sGq7o/iN2Q5nvOgLg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mails.tsinghua.edu.cn;
	spf=pass smtp.mailfrom=mails.tsinghua.edu.cn;
	dkim=pass header.d=mails.tsinghua.edu.cn header.i=@mails.tsinghua.edu.cn header.a=rsa-sha256 header.s=dkim header.b="U/inTfgS";
	arc=none smtp.remote-ip=207.46.229.174
Received: from azure-sdnproxy.icoremail.net (azure-sdnproxy.icoremail.net [207.46.229.174])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 7B2DC606A31F;
	Tue, 29 Dec 2026 20:32:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7B2DC606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=mails.tsinghua.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mails.tsinghua.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=mails.tsinghua.edu.cn header.i=@mails.tsinghua.edu.cn header.a=rsa-sha256 header.s=dkim header.b=U/inTfgS
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=mails.tsinghua.edu.cn; s=dkim; h=Received:From:To:Cc:Subject:
	Date:Message-ID:MIME-Version:Content-Transfer-Encoding; bh=mj4T3
	m9N+w+eylbajq4wxU9XOF+fSjm3TA09w21Vk8Y=; b=U/inTfgS44mXn+4/LVN4p
	B+zEnPlLcq9nFSvlsSdtdaJ78LOd2dYOeI1YeXwnbXT/kiH/CRUErdeCIALKI2GS
	CN4jrHUkWUJtcB//Jyv19ON2siAy2mNamiuvNR4IeCjDlrBdS6qBJjizmbzvPCz4
	gNauGowroPTptzbFcjEH3g=
Received: from localhost.localdomain (unknown [59.66.217.214])
	by web1 (Coremail) with UTF8SMTPA id yAQGZQAXnLfeGDRrwzdYAA--.44809S2;
	Wed, 30 Dec 2026 04:32:31 +0800 (CST)
From: Pei Wang <wang-p23@mails.tsinghua.edu.cn>
To: Michael Chan <michael.chan@broadcom.com>,
	Pavan Chebbi <pavan.chebbi@broadcom.com>,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S . Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>
Cc: Kalesh AP <kalesh-anakkur.purayil@broadcom.com>,
	Selvin Thyparampil Xavier <selvin.xavier@broadcom.com>,
	Vikas Gupta <vikas.gupta@broadcom.com>,
	Simon Horman <horms@kernel.org>,
	netdev@vger.kernel.org,
	linux-rdma@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH net] bnxt_en: avoid en_dev_lock and bnxt_re_mutex deadlock in ULP stop/start
Date: Wed, 30 Dec 2026 04:32:29 +0800
Message-ID: <20261229203229.96133-1-wang-p23@mails.tsinghua.edu.cn>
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
X-CM-TRANSID:yAQGZQAXnLfeGDRrwzdYAA--.44809S2
X-Coremail-Antispam: 1UD129KBjvJXoW3Xr48WFyUKFW3XrykWFWUtwb_yoW7ZFW8pa
	yaqFW5KrW3tr4UXw4Dtr1xuF15Ww109w48Cr93JF98uay5ZryIvrykta9rGrWktr97AFWD
	Kr4jqFW8CFyUWF7anT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDU0xBIdaVrnRJUUUBCb7Iv0xC_Kw4lb4IE77IF4wAFF20E14v26r4j6ryUM7CY07I2
	0VC2zVCF04k26cxKx2IYs7xG6rWj6s0DM7CIcVAFz4kK6r1j6r18M28lY4IEw2IIxxk0rw
	A2F7IY1VAKz4vEj48ve4kI8wA2z4x0Y4vE2Ix0cI8IcVAFwI0_JFI_Gr1l84ACjcxK6xII
	jxv20xvEc7CjxVAFwI0_Gr0_Cr1l84ACjcxK6I8E87Iv67AKxVW8Jr0_Cr1UM28EF7xvwV
	C2z280aVCY1x0267AKxVW8Jr0_Cr1UM2vYz4IE04k24VAvwVAKI4IrM2AIxVAIcxkEcVAq
	07x20xvEncxIr21l5I8CrVACY4xI64kE6c02F40Ex7xfMcIj6xIIjxv20xvE14v26r1Y6r
	17McIj6I8E87Iv67AKxVWUJVW8JwAm72CE4IkC6x0Yz7v_Jr0_Gr1lF7xvr2IYc2Ij64vI
	r41lFIxGxcIEc7CjxVA2Y2ka0xkIwI1lc7CjxVAaw2AFwI0_Jw0_GFylc2xSY4AK67AK6F
	1l42xK82IYc2Ij64vIr41l4I8I3I0E4IkC6x0Yz7v_Jr0_Gr1lx2IqxVAqx4xG67AKxVWU
	JVWUGwC20s026x8GjcxK67AKxVWUGVWUWwC2zVAF1VAY17CE14v26r1q6r43MIIYrxkI7V
	AKI48JMIIF0xvE2Ix0cI8IcVAFwI0_Jr0_JF4lIxAIcVC0I7IYx2IY6xkF7I0E14v26r4j
	6F4UMIIF0xvE42xK8VAvwI8IcIk0rVWUJVWUCwCI42IY6I8E87Iv67AKxVWUJVW8JwCI42
	IY6I8E87Iv6xkF7I0E14v26r4j6r4UJbIYCTnIWIevJa73UjIFyTuYvjxUyKFCUUUUU
X-CM-SenderInfo: 5zdqwgrsstqzpdlo2hxwvl0wxkxdhvlgxou0/1tbiAQYQCWszurdG6gACsl

bnxt_ulp_stop() and bnxt_ulp_start() hold edev->en_dev_lock across the
auxiliary driver's .suspend() and .resume() callbacks (bnxt_re_suspend()
and bnxt_re_resume()), which acquire bnxt_re_mutex and rtnl_lock.

However, bnxt_re_probe() and bnxt_re_remove() run under
device_lock(&adev->dev), acquire bnxt_re_mutex, and call
bnxt_register_dev() / bnxt_unregister_dev(), which acquire
netdev_lock(dev) and edev->en_dev_lock. Likewise, bnxt_aux_devices_del()
establishes the hierarchy:

  bp->auxdev_lock -> device_lock(&adev->dev) -> bnxt_re_mutex ->
  netdev_lock(dev) -> edev->en_dev_lock

Holding edev->en_dev_lock while calling adrv->suspend() or
adrv->resume() inverts edev->en_dev_lock against bnxt_re_mutex (and
rtnl_lock / netdev_lock), causing an AB-BA deadlock when firmware reset,
PM suspend/resume, or devlink reload races with bnxt_re probe or
removal. Reading adev->dev.driver without device_lock(&adev->dev) also
races with driver unbind.

Acquire device_lock(&adev->dev) under bp->auxdev_lock, update edev state
under edev->en_dev_lock, release edev->en_dev_lock before invoking
adrv->suspend() or adrv->resume(), and clear BNXT_EN_FLAG_ULP_STOPPED
under edev->en_dev_lock after adrv->resume() completes.

A static concurrency/deadlock analysis tool flagged the lock order
inversion between edev->en_dev_lock and bnxt_re_mutex, and we manually
reviewed drivers/net/ethernet/broadcom/bnxt/bnxt_ulp.c and
drivers/infiniband/hw/bnxt_re/main.c. This issue has not been observed
organically on physical Broadcom NIC hardware or production workloads;
it was reproduced in a 5-vCPU SMP QEMU VM (CONFIG_PROVE_LOCKING=y) using
an out-of-tree kernel test module with a kprobe delay on
bnxt_re_suspend() concurrently with bnxt_re_probe(), triggering a
lockdep circular locking dependency warning between &edev->en_dev_lock
and &bnxt_re_mutex and blocking both tasks.

Not tested on real Broadcom bnxt hardware (and hardware kselftests or
full hardware RoCE MSI-X registration were not run without physical
NIC/RoCE hardware); tested with W=1 and sparse (C=1) builds,
checkpatch.pl --strict, and 5-vCPU SMP QEMU (CONFIG_PROVE_LOCKING=y)
concurrency regression runs exercising bnxt_ulp_stop() vs bnxt_re_probe()
and bnxt_ulp_start() state transitions with a mock auxiliary resume
callback without deadlock or lockdep warnings.

Fixes: de21ec442d41 ("bnxt_en: Add a mutex to synchronize ULP operations")
Signed-off-by: Pei Wang <wang-p23@mails.tsinghua.edu.cn>
---
 drivers/net/ethernet/broadcom/bnxt/bnxt_ulp.c | 39 ++++++++++++++-----
 1 file changed, 30 insertions(+), 9 deletions(-)

diff --git a/drivers/net/ethernet/broadcom/bnxt/bnxt_ulp.c b/drivers/net/ethernet/broadcom/bnxt/bnxt_ulp.c
index 735dafbd4a0c..cefbca06264c 100644
--- a/drivers/net/ethernet/broadcom/bnxt/bnxt_ulp.c
+++ b/drivers/net/ethernet/broadcom/bnxt/bnxt_ulp.c
@@ -294,30 +294,35 @@ void bnxt_ulp_stop(struct bnxt *bp)
 
 		aux_priv = bp->aux_priv[i];
 		edev = bp->edev[i];
-		mutex_lock(&edev->en_dev_lock);
 		if (i == BNXT_AUXDEV_FWCTL) {
+			mutex_lock(&edev->en_dev_lock);
 			edev->flags |= BNXT_EN_FLAG_ULP_STOPPED;
 			mutex_unlock(&edev->en_dev_lock);
 			continue;
 		}
+
+		adev = &aux_priv->aux_dev;
+		device_lock(&adev->dev);
+		mutex_lock(&edev->en_dev_lock);
 		if (!bnxt_ulp_registered(edev) ||
 		    (edev->flags & BNXT_EN_FLAG_ULP_STOPPED)) {
 			mutex_unlock(&edev->en_dev_lock);
+			device_unlock(&adev->dev);
 			continue;
 		}
 
 		edev->flags |= BNXT_EN_FLAG_ULP_STOPPED;
+		edev->en_state = bp->state;
+		mutex_unlock(&edev->en_dev_lock);
 
-		adev = &aux_priv->aux_dev;
 		if (adev->dev.driver) {
 			const struct auxiliary_driver *adrv;
 			pm_message_t pm = {};
 
 			adrv = to_auxiliary_drv(adev->dev.driver);
-			edev->en_state = bp->state;
 			adrv->suspend(adev, pm);
 		}
-		mutex_unlock(&edev->en_dev_lock);
+		device_unlock(&adev->dev);
 	}
 	mutex_unlock(&bp->auxdev_lock);
 }
@@ -337,33 +342,49 @@ void bnxt_ulp_start(struct bnxt *bp)
 
 		aux_priv = bp->aux_priv[i];
 		edev = bp->edev[i];
+		if (i == BNXT_AUXDEV_FWCTL) {
+			mutex_lock(&edev->en_dev_lock);
+			edev->flags &= ~BNXT_EN_FLAG_ULP_STOPPED;
+			mutex_unlock(&edev->en_dev_lock);
+			continue;
+		}
+
+		adev = &aux_priv->aux_dev;
+		device_lock(&adev->dev);
 		mutex_lock(&edev->en_dev_lock);
-		if (i == BNXT_AUXDEV_FWCTL || !bnxt_ulp_registered(edev) ||
+		if (!bnxt_ulp_registered(edev) ||
 		    !(edev->flags & BNXT_EN_FLAG_ULP_STOPPED)) {
-			goto clear_flag_continue;
+			edev->flags &= ~BNXT_EN_FLAG_ULP_STOPPED;
+			mutex_unlock(&edev->en_dev_lock);
+			device_unlock(&adev->dev);
+			continue;
 		}
 
 		if (edev->ulp_tbl->msix_requested &&
 		    bnxt_fill_msix_vecs(bp, edev->msix_entries)) {
 			/* Stay stopped if there are no vectors */
 			mutex_unlock(&edev->en_dev_lock);
+			device_unlock(&adev->dev);
 			netdev_warn(bp->dev,
 				    "No IRQ vectors available for auxiliary device type %d during ULP start.\n",
 				    i);
 			continue;
 		}
 
-		adev = &aux_priv->aux_dev;
+		edev->en_state = bp->state;
+		mutex_unlock(&edev->en_dev_lock);
+
 		if (adev->dev.driver) {
 			const struct auxiliary_driver *adrv;
 
 			adrv = to_auxiliary_drv(adev->dev.driver);
-			edev->en_state = bp->state;
 			adrv->resume(adev);
 		}
-clear_flag_continue:
+
+		mutex_lock(&edev->en_dev_lock);
 		edev->flags &= ~BNXT_EN_FLAG_ULP_STOPPED;
 		mutex_unlock(&edev->en_dev_lock);
+		device_unlock(&adev->dev);
 	}
 	mutex_unlock(&bp->auxdev_lock);
 }
-- 
2.25.1

