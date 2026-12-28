Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=115.124.30.113
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798421969;
	b=mFJsIcIx92LOc+FTJa9xEQX2QE6lcclUHIF/JwUCvKDYACnhRwOVNQwVw2r58N/9Ghgn
	 XSGURRqe37QhzNsul0qmcuYgyTR7NRTF5R6k2apWhxq2cEZKPpaw+itsTEK3hpfWgdo/e
	 oEl5SmDxl3GV7BBpmr5WDN8r14OkOW16ZjMkNUPx36nPz+h+7mHSVBx8gSD4aT1Bqz8Y6
	 pdF7xAGpLAZN068hfplLqPnqNggNHzHF1M8Xf28mnMP0EoCuiAAdpV5w+ORuZdSfgvZsX
	 hmWXUCjz3mw7L5XUZls+CVBHZiOcu6jST2xsohlb1Dr3bgNeW4LKhHlDWq/4UDqTdLQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798421969;
	h=DMARC-Filter:DKIM-Signature:X-Alimail-AntiSpam:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=hEX965dAH8lMC+iV4CL1xvXYrPReKkGYQmC3uNQbkoo=;
	b=2ELdUh/MroTVrhUHmOVRj0AJfKDnsOJXfQROmukkI97/VJuxRL/Yoq0D9COfGdX2wmYk
	 iAFqwU9IuMZp83xf7Gg6w9xO4OzF+m5fHcrizMRm147M0zZxacdLJb2RJeqJ9OswVK37o
	 41mmMhArI4zEFLPrwldRXE6eLUXvuNFkXNhGztCIYzl2SDLNZQOuRFKaN4YhYBxTb3ok+
	 LVHIAdQ6YbC4dEa4+irJihVCoFCtZJVmTfb/7c8LSiWvLiOlBSzgESYDc5zBFTW8cz5Y4
	 6cuAr3nIDDLNGBCvhP7QFxaevgI7SKVFxPMARg/aUOQdMcxzdnEqfNBbvArvq8zLrYw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.alibaba.com;
	spf=pass smtp.mailfrom=linux.alibaba.com;
	dkim=pass header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=ImdPUABe;
	arc=none smtp.remote-ip=115.124.30.113
Received: from out30-113.freemail.mail.aliyun.com (out30-113.freemail.mail.aliyun.com [115.124.30.113])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9037B606A31F
	for <linux-rdma@vger.kernel.org>; Mon, 28 Dec 2026 01:39:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9037B606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.alibaba.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.alibaba.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=ImdPUABe
DKIM-Signature:v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux.alibaba.com; s=default;
	t=1798421959; h=From:To:Subject:Date:Message-ID:MIME-Version;
	bh=hEX965dAH8lMC+iV4CL1xvXYrPReKkGYQmC3uNQbkoo=;
	b=ImdPUABeADJPUaRXbFaiHNZr8vZpUKJ1FqVfkHGx11kPXiV5gK8zU4r4vf+9IHeGPdpD0KuxQbNzGgQZlj1Oh2KCEF+ekKi3kINaYai6pXnTkmo3pUF9hZaLEjHjz0oZNg0orz0FOtsb67WwtbHgOb6KwSw6r459MhDUWzdcQ6g=
X-Alimail-AntiSpam:AC=PASS;BC=-1|-1;BR=01201311R191e4;CH=green;DM=||false|;DS=||;FP=0|-1|-1|-1|0|-1|-1|-1;HT=maildocker-contentspam033065140142;MF=chengyou@linux.alibaba.com;NM=1;PH=DS;RN=5;SR=0;TI=SMTPD_---0XIo1zWo_1798421958;
Received: from localhost(mailfrom:chengyou@linux.alibaba.com fp:SMTPD_---0XIo1zWo_1798421958 cluster:ay36)
          by smtp.aliyun-inc.com;
          Mon, 28 Dec 2026 09:39:19 +0800
From: Cheng Xu <chengyou@linux.alibaba.com>
To: leon@kernel.org,
	jgg@ziepe.ca
Cc: davemadmaxxx@gmail.com,
	kaishen@linux.alibaba.com,
	linux-rdma@vger.kernel.org
Subject: [PATCH for-next v2] RDMA/erdma: Fix PCI region leak on probe failure
Date: Mon, 28 Dec 2026 09:39:18 +0800
Message-ID: <20261228013918.15473-1-chengyou@linux.alibaba.com>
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

If the memory BAR mask differs from the expected mask after a
successful region request, erdma_probe_dev() returns without releasing
the requested regions.

Drop the redundant mask check and use pci_request_mem_regions() and
pci_release_mem_regions() to request and release the same set of BARs.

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

Changes in v2:
- Drop ERDMA_BAR_MASK and use the PCI memory region helpers in both
  the probe and remove paths.

 drivers/infiniband/hw/erdma/erdma_hw.h   |  3 ---
 drivers/infiniband/hw/erdma/erdma_main.c | 13 +++++--------
 2 files changed, 5 insertions(+), 11 deletions(-)

diff --git a/drivers/infiniband/hw/erdma/erdma_hw.h b/drivers/infiniband/hw/erdma/erdma_hw.h
index ea4db53901a4..fedd96f42238 100644
--- a/drivers/infiniband/hw/erdma/erdma_hw.h
+++ b/drivers/infiniband/hw/erdma/erdma_hw.h
@@ -14,9 +14,6 @@
 /* PCIe device related definition. */
 #define ERDMA_PCI_WIDTH 64
 #define ERDMA_FUNC_BAR 0
-#define ERDMA_MISX_BAR 2
-
-#define ERDMA_BAR_MASK (BIT(ERDMA_FUNC_BAR) | BIT(ERDMA_MISX_BAR))
 
 /* MSI-X related. */
 #define ERDMA_NUM_MSIX_VEC 32U
diff --git a/drivers/infiniband/hw/erdma/erdma_main.c b/drivers/infiniband/hw/erdma/erdma_main.c
index 49dd79e7fe51..18499c11955c 100644
--- a/drivers/infiniband/hw/erdma/erdma_main.c
+++ b/drivers/infiniband/hw/erdma/erdma_main.c
@@ -241,8 +241,8 @@ static const struct pci_device_id erdma_pci_tbl[] = {
 static int erdma_probe_dev(struct pci_dev *pdev)
 {
 	struct erdma_dev *dev;
-	int bars, err;
 	u32 version;
+	int err;
 
 	err = pci_enable_device(pdev);
 	if (err) {
@@ -262,12 +262,9 @@ static int erdma_probe_dev(struct pci_dev *pdev)
 	pci_set_drvdata(pdev, dev);
 	dev->pdev = pdev;
 
-	bars = pci_select_bars(pdev, IORESOURCE_MEM);
-	err = pci_request_selected_regions(pdev, bars, DRV_MODULE_NAME);
-	if (bars != ERDMA_BAR_MASK || err) {
-		err = err ? err : -EINVAL;
+	err = pci_request_mem_regions(pdev, DRV_MODULE_NAME);
+	if (err)
 		goto err_ib_device_release;
-	}
 
 	dev->func_bar_addr = pci_resource_start(pdev, ERDMA_FUNC_BAR);
 	dev->func_bar_len = pci_resource_len(pdev, ERDMA_FUNC_BAR);
@@ -341,7 +338,7 @@ static int erdma_probe_dev(struct pci_dev *pdev)
 	devm_iounmap(&pdev->dev, dev->func_bar);
 
 err_release_bars:
-	pci_release_selected_regions(pdev, bars);
+	pci_release_mem_regions(pdev);
 
 err_ib_device_release:
 	ib_dealloc_device(&dev->ibdev);
@@ -365,7 +362,7 @@ static void erdma_remove_dev(struct pci_dev *pdev)
 	erdma_device_uninit(dev);
 
 	devm_iounmap(&pdev->dev, dev->func_bar);
-	pci_release_selected_regions(pdev, ERDMA_BAR_MASK);
+	pci_release_mem_regions(pdev);
 
 	ib_dealloc_device(&dev->ibdev);
 
-- 
2.31.1

