Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796982526;
	b=3Ty6prUOwuwzBkVD3IABtQvPFEkrHgFEap4zViOiCm828/MMlcOaK8oHoz4HpVnw78/T
	 a8VgxCFTM1Kse4v1o7KjbW8MD/MaKmFT66p3vaXgQ9RlCNGORcmYgBSZSeaKMqtK5/Omz
	 Aq+cPQFLl6FnBnHAY1sXZD3qLDtueNXccPd8aLIjyp0Pqv2OLHHGNOh4qKNo2U6RixJpT
	 HYrsvRJdzLuY75O1n9RdSqiYkDoH31gwsXioAlmTLM/HTxwUxWi1g+UXtQ1HDFGCY2yyg
	 x1Vuh9XCtQbSAOVYb0L4cJcRhQdKW0bJy8H1mFcQa/a9tWSlXgG0pmhch/MwyQyBfhg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796982526;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=XfURXzvYLdW0Bf+3sGjPegASSGkh97AXUkPCr81oMA0=;
	b=GvbcilI2Jz9mtLS3We9kYxfh/hjm0nM5mCPuWV8f8/z5fU/CBj7J4QVEAVinpGv24D4R
	 Co3yOv5WjnTULWB7Vjuat+i0XOycFUjJwBsoHFkR2yADPvJoLoS5xflWifsuvlLjlH/Oa
	 6ycdFtqxa02xNZ5Fpi6NWDjF5hlUPO1s0qMI8AhR7VlFOGqEKfb8W+AvQdc1sH7Qfo8b6
	 6bE8S9zqRRLqxPDetJDRrLJToqGJj8Yrz7TQiQsI6hAQ3RNAzCks0xh+WUeQ3tWicL4bO
	 rmd4sYjH/I//OREESiXHf8O0qZNb/QPsi63UhcvtZBtLTAkpeucpAq3X+/wy30XZeVA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wjcOSczr;
	arc=none smtp.remote-ip=209.85.128.49
Received: from mail-wm1-f49.google.com (mail-wm1-f49.google.com [209.85.128.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D7DFE606A6A9
	for <linux-rdma@vger.kernel.org>; Fri, 11 Dec 2026 09:48:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D7DFE606A6A9
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wjcOSczr
Received: by mail-wm1-f49.google.com with SMTP id 5b1f17b1804b1-4bc2ca0f5e4so217265e9.0
        for <linux-rdma@vger.kernel.org>; Fri, 11 Dec 2026 01:48:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796982520; x=1797587320; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=XfURXzvYLdW0Bf+3sGjPegASSGkh97AXUkPCr81oMA0=;
        b=wjcOSczrrpb93bvF8KcO6PdYjIBqB7kUvnq3xPzPQNB33ciet28fN4d1ZJ7buhlsw+
         ty1L0Om1Menjr72HduIzk9ZnaoMJ9o9L8KrgoE9G12IAiR/Ft9ZZyDOIBPKkSGKcviSa
         YUkILW20BZT4Kq7CGJ+96swsD+MEEIxRIG6p8IaogvDiS8ZhoYRU9P38JnpXzFIsXy+R
         kla1jahC/3hfgmZQf/FxYF/DT8n4xJEw9MBgSAHS9Y13gDm+YHetDsuDLLxcHprm/1uq
         JZSbx3y15nY3yYdwdvcCoyxoq+YGNn+EduKX4olMEgiIXwAzgNYy3997wnT+zY2c5RoC
         qULA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796982520; x=1797587320;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=XfURXzvYLdW0Bf+3sGjPegASSGkh97AXUkPCr81oMA0=;
        b=detEB2Et0fV6cSPpxRBXMLDc+164RPKM0TiQs7J7bLqz0GEd1Km2Cmdhb+Ct/oV2pS
         mLGDESipJez3Jl/HRjfgz6mTU1gBdpiOR/zH9HA0BgeL1QIXwhkM68dI+MFSChQ6X0wh
         xfNh+22FQuhdDcDY1V48WjuJ6mXEjqsgQA0tP18j8nHVK8tiGN8RZ9YNqNFPalIuTAvv
         ouVxxv3cIFA0OXRCPcTK+qzCxjKc34dbOsnqMThqfSvXbJsd9KRjULumsGLmzngGSby/
         hAfGH4c8280jiIqEKavlSJjHscU2GVJgDgG090CkzfDmvg7VjwQCJZ9VXGbvRNq8/N3K
         4Qsg==
X-Forwarded-Encrypted: i=1; AL+hErE7cm+MqO6wb22D2KJK+h2XfgxApnwmwb5WFI4vGNx0Rznw7vXMwIkU4T/tis5vu1GxJJ5y1oHcNhzb@vger.kernel.org
X-Gm-Message-State: APuU4Z8BMVGwoLN+1M7t9ln4VK1FDFptOsK6VfB6OyXBh6iI7GXP4nLS
	51ZYx/X5wZ7ySYg2kDiFea9WmnNOHcyjV0OWXrbHDi134OKT7STUKk9c
X-Gm-Gg: AZFdTZc0kWsGnD2o/8/0X2goVhCbgt7BPeqTST63CUpaEio+Wv0qbrKkkQ/WQ9LqvbO
	rHMjSOlNHQBwATCL1LOqs9UfxCJitfAl9dj815DOZilg5jwzDkSH6OUp+aNomVnumI/gkTHhXMG
	xITsNx1N6RW4gSnrnGD4qKdfb+FbT8849Y+iThPzDmb2nJmxE3MCWGctvUM+HX9hzjzxDUqVuYe
	An0TaPJSWGR1xVNvwwncnu9hAkr12iggmuxizK3js3R2yBCi9e/0X1g0Nrt9BmumodLamO3kQJx
	k+MadOG7JRIXwyp57h89+ZCStfIvQb6qrYmo6ivOU3jk4v+d/yjOThbSyRrAFUZBTDUG/1x/UOA
	Z4dPlXzgpkzeGOMTagdrgHHyLkS6H3N34VfHkhxbaaLS+2WBHaL1+jnS3bGRfPD0mmJLTFZg36C
	xnZ2VpfS2gloo5CGR3UFIsAgdLkAhPLa3NlSgi/llnXmmZ8WO5v+ImzAa+WROGwuLlB2cpRBFg2
	XfT/pLuuFhlya7N+A7zXYDYAq9NcyWG0HsVQLFuIsOszOgB3r9NxnVd/tkxkTsoEisxoZ53HNIc
	mf3GLmzicvdpAa/KrVAXy9yU765MohZcJMkoS2zMhokoLxSCBiy8/Ygrm2uvcQAaal1zJbUahQr
	W2fgN655Cvq5ZBSs8wuk=
X-Received: by 2002:a05:600c:55d0:b0:4bb:6c01:de9c with SMTP id 5b1f17b1804b1-4bc27a0548bmr24086265e9.2.1796982520028;
        Fri, 11 Dec 2026 01:48:40 -0800 (PST)
Received: from thomas-precision3591.paris.inria.fr (wifi-pro-83-006.paris.inria.fr. [128.93.83.6])
        by smtp.googlemail.com with ESMTPSA id 5b1f17b1804b1-4bc2a781f4asm36491055e9.6.2026.12.11.01.48.39
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 01:48:39 -0800 (PST)
From: Thomas Fourier <fourier.thomas@gmail.com>
To: 
Cc: Thomas Fourier <fourier.thomas@gmail.com>,
	Abhijit Gangurde <abhijit.gangurde@amd.com>,
	Allen Hubbe <allen.hubbe@amd.com>,
	Jason Gunthorpe <jgg@ziepe.ca>,
	Leon Romanovsky <leon@kernel.org>,
	Andrew Boyer <andrew.boyer@amd.com>,
	linux-rdma@vger.kernel.org (open list:AMD PENSANDO RDMA DRIVER)
Subject: [PATCH net,v2] RDMA/ionic: sync the query QP buffers before reading them
Date: Fri, 11 Dec 2026 10:48:09 +0100
Message-ID: <20261211094810.26587-2-fourier.thomas@gmail.com>
X-Mailer: git-send-email 2.53.0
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

ionic_query_qp_cmd() reads the query_sqbuf and query_rqbuf answers
written by the device right after ionic_admin_wait(), while both
buffers are still DMA mapped (DMA_FROM_DEVICE); they are only unmapped
at the end of the function. The driver may read stale QP attributes
returned by ionic_query_qp_cmd().

If dma_map_single() fails to map hdr_buf, it jumps to err_hdrdma which
unmaps hdr_buf which is not mapped.

Unmap the buffers in the normal path to synchronyze before reading the
buffers and separate the error path.

Fixes: e8521822c733 ("RDMA/ionic: Register device ops for control path")
Signed-off-by: Thomas Fourier <fourier.thomas@gmail.com>
---
v1->v2:
  - Remove use of DMA_MAPPIN_ERROR.
  - Separate error return and normal return path.

 .../infiniband/hw/ionic/ionic_controlpath.c   | 24 ++++++++++++++-----
 1 file changed, 18 insertions(+), 6 deletions(-)

diff --git a/drivers/infiniband/hw/ionic/ionic_controlpath.c b/drivers/infiniband/hw/ionic/ionic_controlpath.c
index a6f8699f8d2c..a7dc5bc689bb 100644
--- a/drivers/infiniband/hw/ionic/ionic_controlpath.c
+++ b/drivers/infiniband/hw/ionic/ionic_controlpath.c
@@ -1753,8 +1753,19 @@ static int ionic_query_qp_cmd(struct ionic_ibdev *dev,
 
 	rc = ionic_admin_wait(dev, &wr, 0);
 
+	/* Unmap before the CPU reads the device-written buffers */
+	if (mask & IB_QP_AV) {
+		dma_unmap_single(dev->lif_cfg.hwdev, hdr_dma,
+				 PAGE_SIZE, DMA_FROM_DEVICE);
+		kfree(hdr_buf);
+	}
+	dma_unmap_single(dev->lif_cfg.hwdev, query_rqdma, PAGE_SIZE,
+			 DMA_FROM_DEVICE);
+	dma_unmap_single(dev->lif_cfg.hwdev, query_sqdma, PAGE_SIZE,
+			 DMA_FROM_DEVICE);
+
 	if (rc)
-		goto err_hdrdma;
+		goto err_sqdma;
 
 	flags = be16_to_cpu(query_sqbuf->access_perms_flags |
 			    query_rqbuf->access_perms_flags);
@@ -1794,12 +1805,13 @@ static int ionic_query_qp_cmd(struct ionic_ibdev *dev,
 		ionic_set_ah_attr(dev, &attr->ah_attr,
 				  qp->hdr, qp->sgid_index);
 
+	kfree(query_rqbuf);
+	kfree(query_sqbuf);
+
+	return 0;
+
 err_hdrdma:
-	if (mask & IB_QP_AV) {
-		dma_unmap_single(dev->lif_cfg.hwdev, hdr_dma,
-				 PAGE_SIZE, DMA_FROM_DEVICE);
-		kfree(hdr_buf);
-	}
+	kfree(hdr_buf);
 err_hdrbuf:
 	dma_unmap_single(dev->lif_cfg.hwdev, query_rqdma, PAGE_SIZE,
 			 DMA_FROM_DEVICE);
-- 
2.53.0

