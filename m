Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=115.124.30.118
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797920128;
	b=Epy0pdUUEiGtetB/XgttThKXaIQ6MRlCXuWsPsrfuuc9MERLSRY/2WzFWQerR7z5tg2W
	 gDJdvMzrXdCWDwyPt6zgT+XeS+hTbf2Zi+L2c8SA3g/V4kyt/QvzoQN2SfCOYmsdflpFn
	 gOXd9DriI4z3qvh8/Mt0Dc/ZxrVW3DQrOWA1k2G29L1IDiOxOWg0Z+LYnxNtOvZR0i7UL
	 gZ9Tk1XG06i5K3NGUuEu27NHjERaseEeaAeHifs4fd0WRxe+asHxrCA7PpntROldNkwpK
	 rza35eD8W+Iw6pAJEUZ+r+5nrqPt2QGND73smx/8aLUf35TLPZ0DLq36Ou3MIW2ehhQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797920128;
	h=DMARC-Filter:DKIM-Signature:X-Alimail-AntiSpam:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=kNwEwULRZzTFAOyGBT7HOeTxMdd5BZ0giiAqi8LwXv0=;
	b=IrtIlLg1Y9bKbk5XgR1FfkOAhf70NKgHHiEziQAllRxFjD87p5jpe6kLGC0gNfcQ02Np
	 215LP4srZcNFpPg41eoo6FuhBJTs1TZIoabIkLkmeeASifb8o2yb2RpVplMWoUy5l2r7X
	 9lrVykML6mM4LjDluyB6/WaQe554pMOlPIYEee1e6ySilceQqQD3xsvvLlKPBbxDyg1bZ
	 vcXC6DQuStiiHlYYynllmetLgiB5PV6TLqGShM22eIhL9Ttzba0HQvuBgNKJ5gAzkwUlj
	 qIWeDu6KvFF+A5uNZEHiqyqFt0bnlsmd0xnO8Ss9cw69Sa9TUHBpmLvGQUvxsDSrzKg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.alibaba.com;
	spf=pass smtp.mailfrom=linux.alibaba.com;
	dkim=pass header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=k+ncofi0;
	arc=none smtp.remote-ip=115.124.30.118
Received: from out30-118.freemail.mail.aliyun.com (out30-118.freemail.mail.aliyun.com [115.124.30.118])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2A971606A31A
	for <linux-rdma@vger.kernel.org>; Tue, 22 Dec 2026 06:15:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2A971606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.alibaba.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.alibaba.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=k+ncofi0
DKIM-Signature:v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux.alibaba.com; s=default;
	t=1797920118; h=From:To:Subject:Date:Message-ID:MIME-Version;
	bh=kNwEwULRZzTFAOyGBT7HOeTxMdd5BZ0giiAqi8LwXv0=;
	b=k+ncofi0HOalGyVFWdSqSB1+LbASLquurqNZuYJkzbZ5aGpcNj1l5JMVMTx0dOIzKpYKi7lZ7HyDGpJbJjSgLiv2N6Z0rvUWNMIWYQKoEj9pyZ1KQ9tgWraRfed7QCKtu09eSxckadPoKAXG5QnvT/siCTXIE/vFR5/O6zwJ9r4=
X-Alimail-AntiSpam:AC=PASS;BC=-1|-1;BR=01201311R111e4;CH=green;DM=||false|;DS=||;FP=0|-1|-1|-1|0|-1|-1|-1;HT=maildocker-contentspam033065140142;MF=chengyou@linux.alibaba.com;NM=1;PH=DS;RN=5;SR=0;TI=SMTPD_---0XI2UPdF_1797920117;
Received: from localhost(mailfrom:chengyou@linux.alibaba.com fp:SMTPD_---0XI2UPdF_1797920117 cluster:ay36)
          by smtp.aliyun-inc.com;
          Tue, 22 Dec 2026 14:15:18 +0800
From: Cheng Xu <chengyou@linux.alibaba.com>
To: leon@kernel.org,
	jgg@ziepe.ca
Cc: davemadmaxxx@gmail.com,
	kaishen@linux.alibaba.com,
	linux-rdma@vger.kernel.org
Subject: [PATCH for-next] RDMA/erdma: Request only the used PCI BARs
Date: Tue, 22 Dec 2026 14:15:17 +0800
Message-ID: <20261222061517.8246-1-chengyou@linux.alibaba.com>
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

The driver uses only BAR0 and BAR2. Request just these regions instead
of every memory BAR exposed by the device.

The exact BAR-mask check is unnecessary for supported devices. It can
leave regions reserved when a request succeeds but the check fails.
Remove the check to eliminate that error path.

Fixes: d55e6fb4803c ("RDMA/erdma: Add the erdma module")
Reported-by: David Maximiliano Hermitte <davemadmaxxx@gmail.com>
Link: https://lore.kernel.org/r/20261220122132.4030-1-davemadmaxxx@gmail.com
Signed-off-by: Cheng Xu <chengyou@linux.alibaba.com>
---
Note for reviewers:
A local Sashiko review pointed out that this patch could skip a required
BAR if it were an I/O BAR. The required BARs are always memory BARs on
supported eRDMA devices, so this case cannot occur in practice. I am
therefore submitting the patch without an additional check.

 drivers/infiniband/hw/erdma/erdma_main.c | 6 ++----
 1 file changed, 2 insertions(+), 4 deletions(-)

diff --git a/drivers/infiniband/hw/erdma/erdma_main.c b/drivers/infiniband/hw/erdma/erdma_main.c
index 49dd79e7fe51..c5dfb8109067 100644
--- a/drivers/infiniband/hw/erdma/erdma_main.c
+++ b/drivers/infiniband/hw/erdma/erdma_main.c
@@ -262,12 +262,10 @@ static int erdma_probe_dev(struct pci_dev *pdev)
 	pci_set_drvdata(pdev, dev);
 	dev->pdev = pdev;
 
-	bars = pci_select_bars(pdev, IORESOURCE_MEM);
+	bars = pci_select_bars(pdev, IORESOURCE_MEM) & ERDMA_BAR_MASK;
 	err = pci_request_selected_regions(pdev, bars, DRV_MODULE_NAME);
-	if (bars != ERDMA_BAR_MASK || err) {
-		err = err ? err : -EINVAL;
+	if (err)
 		goto err_ib_device_release;
-	}
 
 	dev->func_bar_addr = pci_resource_start(pdev, ERDMA_FUNC_BAR);
 	dev->func_bar_len = pci_resource_len(pdev, ERDMA_FUNC_BAR);
-- 
2.31.1

