Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=220.197.31.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797148021;
	b=hP0MEhXOXmbgnljo82A/7zQkWbQ5Vkp22O42WMr6DrEjghaYZQwtgM6FyA1nnqTaAuxH
	 uxnoHANx2k8DHfHDOAAOzagmTAqbtWH4BZLgAbigsFxwd+JDP28sLIPQNOqhn/2NpJVX2
	 UeLt+U9gwqB+4bm+DL+TZ9PD8zCdf51qxXrvnmG1urh4E4BVUr6jGKV12GdO07zRciKrD
	 DbqIlpYzektQBQsMYO6KqAVewID/+7gKqIb2aDOvtshRGdMbAEG0ODJn/zBTR/EwV6kxu
	 62thl4NFCYufCHUTCDxQCeeY/laoiLhiYw2uzJO+XupXFMUHBVbCjqkgUn89MJKQLxQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797148021;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-CM-TRANSID:X-Coremail-Antispam:X-CM-SenderInfo;
	bh=HLC0FJD+9yly9nEudoCk7XZ3v1xcnONBOsJyYW2Tk+Y=;
	b=qalV6ZFTzqmtXr7RmAjDnxSm2BT5sB6OSovESgz1cS5ct7l1CthCGpwzvkXK8RLtlb95
	 eBmvXef9LsWPMbHLGZtg4xJDg7uz7V7zw+Ukzot3vvq80x66+7eHRIAmDxhR2nzdp7WpP
	 S6JTh02mmgC13/sJa9lukqQDYU48ZTWXb9dT25CuP4WlFHhV/w2/0iV0UVjrdFl/JvroC
	 KowgjzLo0xaOvw07Q0C2Forlk6Qgc6ZZiw0hdDYmezBRpi99mG9pBftZ1mJOfdnTucvND
	 uTLRos0610jUCYy7JTtCX328U0txq1jxjc2F2bTBt4Xl1fg9XDQs0tgnRao3jOe4iZQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=hbVu6gvs;
	arc=none smtp.remote-ip=220.197.31.4
Received: from m16.mail.163.com (m16.mail.163.com [220.197.31.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B0172606A31D;
	Sun, 13 Dec 2026 07:46:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B0172606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=hbVu6gvs
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version; bh=HL
	C0FJD+9yly9nEudoCk7XZ3v1xcnONBOsJyYW2Tk+Y=; b=hbVu6gvs0zxEC6BUjw
	4FjRl/FQRCnOqCdZ2vXsCypK2FpJCctlx9lD6tzmAHvCcGjV2vpvZiqoU9oLmo2L
	3EtHQLx/Q3kzAnH+JM36q/NTI19wTBk7896H0cqx8lF+gOqbcNdkMU27f5UQuE8x
	LuUopBNLtNAMIh1MbzIrkMDIc=
Received: from DESKTOP-8BCJEBG.localdomain (unknown [])
	by gzga-smtp-mtada-g0-2 (Coremail) with SMTP id _____wBHJSJjTR5ruam3OQ--.29397S2;
	Sun, 13 Dec 2026 15:46:43 +0800 (CST)
From: Yi Lu <cod2643377464@163.com>
To: Jason Gunthorpe <jgg@ziepe.ca>,
	Leon Romanovsky <leon@kernel.org>
Cc: Yi Lu <amatri@whu.edu.cn>,
	Jing Chen <chenjing@whu.edu.cn>,
	Cong Wu <cnacwu@whu.edu.cn>,
	Ruichao Liang <ruichao.liang@ntu.edu.sg>,
	linux-rdma@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH] RDMA/mthca: Release AV entry when host memory allocation fails
Date: Sun, 13 Dec 2026 15:46:43 +0800
Message-ID: <20261213074643.395-1-cod2643377464@163.com>
X-Mailer: git-send-email 2.43.0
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
X-CM-TRANSID:_____wBHJSJjTR5ruam3OQ--.29397S2
X-Coremail-Antispam: 1Uf129KBjvJXoW7Aw4fGr4ktry8Kr1kGFyUKFg_yoW8Cr4fpa
	97GayYy3s5J3W7Cw4DA3Wj9FWUAa95JryUGr90vw1DuryrtrykAF9Y9rWIqFZ7Ar98Cw4U
	Zrnrtr1kKr4j9wUanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x07jxo7tUUUUU=
X-CM-SenderInfo: hfrgjlyuttllquwuqiywtou0bp/xtbC0gPNu2seTWM+xgAA3E

From: Yi Lu <amatri@whu.edu.cn>

On non-memfree HCAs with visible DDR, mthca_create_ah() allocates an
on-HCA address vector slot (index) from dev->av_table.alloc via
mthca_alloc() and then allocates a temporary host buffer via
kmalloc_obj(*av, GFP_ATOMIC).

If kmalloc_obj() fails, execution jumps to on_hca_fail to fall back to
dev->av_table.pool (MTHCA_AH_PCI_POOL) without returning index to
dev->av_table.alloc. Because ah->type remains MTHCA_AH_PCI_POOL,
mthca_destroy_ah() only frees from the DMA pool, permanently leaking the
on-HCA AV table entry until the table is exhausted.

Free index with mthca_free() before jumping to on_hca_fail, matching
mthca_destroy_ah(). mthca_free() acquires its own irqsave spinlock and
is safe in atomic context.

Found by static analysis and compile-tested on x86_64 with
CONFIG_INFINIBAND=m and CONFIG_INFINIBAND_MTHCA=m.

Fixes: 1da177e4c3f4 ("Linux-2.6.12-rc2")
Cc: stable@vger.kernel.org
Reported-by: Jing Chen <chenjing@whu.edu.cn>
Reported-by: Cong Wu <cnacwu@whu.edu.cn>
Reported-by: Ruichao Liang <ruichao.liang@ntu.edu.sg>
Signed-off-by: Yi Lu <amatri@whu.edu.cn>
---
 drivers/infiniband/hw/mthca/mthca_av.c | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/drivers/infiniband/hw/mthca/mthca_av.c b/drivers/infiniband/hw/mthca/mthca_av.c
index 83a7ba4..a90b3e7 100644
--- a/drivers/infiniband/hw/mthca/mthca_av.c
+++ b/drivers/infiniband/hw/mthca/mthca_av.c
@@ -176,8 +176,10 @@ int mthca_create_ah(struct mthca_dev *dev,
 			goto on_hca_fail;
 
 		av = kmalloc_obj(*av, GFP_ATOMIC);
-		if (!av)
+		if (!av) {
+			mthca_free(&dev->av_table.alloc, index);
 			goto on_hca_fail;
+		}
 
 		ah->type = MTHCA_AH_ON_HCA;
 		ah->avdma  = dev->av_table.ddr_av_base +
-- 
2.43.0

