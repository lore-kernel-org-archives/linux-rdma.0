Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=117.135.210.2
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796022815;
	b=4KUBHtI+07Rf+6j2yd2bKCFNuOWJVV9eIetU3y/faW1TwFqU+dfYiYHVavljMGYtQenM
	 svyF8IlCZlN2zvbVWvB3iu9gFrFlABEzFcsle1iNMgU5288NYW1UNHBkXRf215QiTXRTp
	 FreMGTH8jv6qi2hllITueuNDt7XpcfzT1jZcy5KDWmkmIOXdIvOthwfK1GZTNOhV7vN1v
	 YcCojNigQvYUaVUH13eJk4tsHpQq2v2kefCj+fIb8B1yNk4PaAsYPyu94VCzq9AsTrWHh
	 cfs4ZY4rBozzpF6eLm7ImSWPbs+Wgc3oAKtOZKMzLlqADg1sR0c8XRux2r9shCFOOKw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796022815;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-Id:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-CM-TRANSID:X-Coremail-Antispam:X-Originating-IP:X-CM-SenderInfo;
	bh=KQNEc3SlJiPPUvgZ0eVbzb53/yy97yioPwLKSKTnSAI=;
	b=XcsqFzPsskEr0hWjkKWtd0h3TrGkGp28swXl7dNKY54ccLvq1Q7Bby6GnHGb8xkOh3yJ
	 e/6Z6LjUlODxH84BYF5PcLeRm4Qz1Jv8410rpLc9ZjB8TTeQ1dgMgUHNY9nRnF5v/I083
	 8CI+ip/c6XlEnWRsKb4YoVM9GHB+p75AQ3k+BXANDpOMjuZlsTGn/4Deq9TBrek/DsmC4
	 Eav6PFITf6qHlIdl+ifE0K4GQnQc3LA87EnK3zS9swjbsct0nSDf1A8qNbYQs+PcGfYzd
	 JHXG/QY3WvgZ372KIuaA7ev3ru/Z73aoG9Sd+IS+EmCpYGZBWnzliQAFNfv5ePS5MFw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=Keizd6kL;
	arc=none smtp.remote-ip=117.135.210.2
Received: from m16.mail.163.com (m16.mail.163.com [117.135.210.2])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 778B4606A333
	for <linux-rdma@vger.kernel.org>; Mon, 30 Nov 2026 07:13:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 778B4606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=Keizd6kL
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-Id:MIME-Version; bh=KQ
	NEc3SlJiPPUvgZ0eVbzb53/yy97yioPwLKSKTnSAI=; b=Keizd6kLt3PYuApre7
	KGIrgTP+d1eCVz8bHHNQrwHOv9VoJMA5TowoYKy1aigs/IpwW1ezJOsDnUJA9gLQ
	MwgY/N081M6e1grjdKLXE1+W5NZoEHc//7Rq0dmitXiCsCgR1sU4sKqTlEHTQZ8z
	lWqtGacRfWDuywk9EoTPxbFTQ=
Received: from localhost.localdomain (unknown [])
	by gzsmtp4 (Coremail) with SMTP id PygvCgAnlYKsIQ1rnQknJA--.35156S2;
	Mon, 30 Nov 2026 15:11:42 +0800 (CST)
From: Wanhui Fu <fuwh1120@163.com>
To: selvin.xavier@broadcom.com,
	jgg@ziepe.ca,
	leon@kernel.org,
	parav.pandit@emulex.com,
	roland@purestorage.com
Cc: linux-rdma@vger.kernel.org,
	Wanhui Fu <fuwh1120@163.com>
Subject: [PATCH] RDMA/ocrdma: Free the local key when MR continuation fails
Date: Mon, 30 Nov 2026 15:11:31 +0800
Message-Id: <20261130071131.2304978-1-fuwh1120@163.com>
X-Mailer: git-send-email 2.25.1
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
X-CM-TRANSID:PygvCgAnlYKsIQ1rnQknJA--.35156S2
X-Coremail-Antispam: 1Uf129KBjvdXoWruw18urW5uFy7AFy8Gry5CFg_yoWkJFbEgr
	1Uuryxua1DCFsYyr1vqFyayryDK34vqr1DZwn3KFWfC348GrnrJwn7XF1rWa4UXF1UJr43
	Jr4IkrykCrW5KjkaLaAFLSUrUUUUjb8apTn2vfkv8UJUUUU8Yxn0WfASr-VFAUDa7-sFnT
	9fnUUvcSsGvfC2KfnxnUUI43ZEXa7IUjTmh3UUUUU==
X-CM-SenderInfo: xixzxiqrsqqiywtou0bp/xtbC7g6RMWsNIa5UUwAA3u

ocrdma_mbx_reg_mr() allocates a local key and stores it in
hwmr->lkey. If ocrdma_mbx_reg_mr_cont() fails, this key is
required to be released to prevent a resource leak.

Fix it by calling ocrdma_mbx_dealloc_lkey on error path.

Found it by a self-developed static analysis tool and
compile-test passed.

Fixes: fe2caefcdf58 ("RDMA/ocrdma: Add driver for Emulex OneConnect IBoE RDMA adapter")
Signed-off-by: Wanhui Fu <fuwh1120@163.com>
---
 drivers/infiniband/hw/ocrdma/ocrdma_hw.c | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/drivers/infiniband/hw/ocrdma/ocrdma_hw.c b/drivers/infiniband/hw/ocrdma/ocrdma_hw.c
index 006ef2e6b5f3..09734fa6c017 100644
--- a/drivers/infiniband/hw/ocrdma/ocrdma_hw.c
+++ b/drivers/infiniband/hw/ocrdma/ocrdma_hw.c
@@ -2068,8 +2068,10 @@ int ocrdma_reg_mr(struct ocrdma_dev *dev,
 		if (status)
 			break;
 	}
-	if (status)
+	if (status) {
 		pr_err("%s() err. status=%d\n", __func__, status);
+		ocrdma_mbx_dealloc_lkey(dev, hwmr->fr_mr, hwmr->lkey);
+	}
 
 	return status;
 }
-- 
2.25.1

