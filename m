Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796644364;
	b=RpYUycTQYMSK4luOq/7zpSzRV65uCSPwAvoifx1CZV9ozJ+vF2wVPj6R7tODZuFBQkmm
	 t6odu1BKUqr2D0ZPHvaXrcUD25hJj7SFI50xWmqHD4wl0htMC5imfTZbgSBAqEKNDIX2Z
	 0w/tlGzIidK6p5m2HxZGR7xk8PXHZme0LXCU6IEwHXESZQDwhTsbHw11sFRDr3OG6F1uI
	 jmi9ALLwO5KlS+QEO4hzzlvMUaFo/wEKGx3Q0C2CzrrIIks1W+qizo1qvDfRs3VLeiF7U
	 QzxDmpkoMP2KiJmESfY5r6geYtHcTGftBLKBI0gMYLf6wPZz8hyizNlOTBG5oxJG60A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796644364;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=R+cNt0eD6oELt9C6VACUbP7KiVK4s6YnkP7duAx17LA=;
	b=3YKvTjf92mn8QpRYWcgcDzymE4XZxBu+Tiz4OQ8PNVByxa9xcKDqPpjXdjNPmVsNR31K
	 HfvHtQvaXoatitQGgssAaBIcRVibittJ7XiTo0XuiOh1rHS25SVK4r/4y3Lc/s6jfVvPY
	 z1aDzXha6dC3+hycSXYfPRa4naZpGwvBmZGrUL79opLrNSMzYFLNdoLmaR/sBPN4cGo+x
	 wdjvunxZI/W1iJJwxpYyKnfj/0WEI0aDR2cJUbM25mszG+dXstQzygkjrii0SbexBPmLo
	 w7EcVnKS5ZPQtOrxUBSBjZ1Bpsuvig2tL6zdEqsKi5qwq6ydQEqLbBWTbNgCEQNuftg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Nmn9MswK;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C8F48606A337;
	Mon,  7 Dec 2026 11:52:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Nmn9MswK
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 062E61F0093B;
	Mon,  7 Dec 2026 11:52:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796644364;
	bh=R+cNt0eD6oELt9C6VACUbP7KiVK4s6YnkP7duAx17LA=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Nmn9MswK0IKov4N1F2dpohrcf4YzgxFogO+oQJ9Jsz6Qm0y6YBu0w0osFiSy4GxbC
	 pzHtWKGrsyXT2gWDxprr9UbWZstiSd0uEab/fPgIy83y/9HzoQ3l0eZV+x/4LYeRB9
	 AhUgs9qo+UtU6jZw6aSDJvhatRZd6dg0kmloT4r40tLpDEKeghfJaikWAWWuiyPLNT
	 X6ap4s3OOYxApiC1xNbkQRlVW3HPgOBTPYuTDfhG2CEC5dw062T/DpYHym892vBcXC
	 hoHwB5hCFzXr+x2TzSjWOfz7hBKDMkWJqjqpBsLPtpD1eNMxI5hVnfgHHBrG1gjWkw
	 HNqd5wzDxn8pA==
From: Lee Jones <lee@kernel.org>
To: lee@kernel.org,
	Michal Kalderon <mkalderon@marvell.com>,
	Jason Gunthorpe <jgg@ziepe.ca>,
	Leon Romanovsky <leon@kernel.org>,
	Rajesh Borundia <rajesh.borundia@cavium.com>,
	Ram Amrani <Ram.Amrani@cavium.com>,
	Doug Ledford <dledford@redhat.com>,
	linux-rdma@vger.kernel.org
Cc: linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH 07/10] RDMA/qedr: Fix double dma_free_coherent() in qedr_alloc_pbl_tbl()
Date: Mon,  7 Dec 2026 11:51:05 +0000
Message-ID: <20261207115153.2995616-8-lee@kernel.org>
X-Mailer: git-send-email 2.56.1.915.g69d5ec7298-goog
In-Reply-To: <20261207115153.2995616-1-lee@kernel.org>
References: <20261207115153.2995616-1-lee@kernel.org>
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

On DMA allocation failure in qedr_alloc_pbl_tbl(), the error path frees
each already-allocated PBL page without clearing pbl_table[i].va and
then calls qedr_free_pbl(), which frees every non-NULL pbl_table[i].va
entry a second time.

Remove the redundant unwind loop and let qedr_free_pbl() handle partial
allocation cleanup.

Fixes: a7efd7773e31 ("qedr: Add support for PD,PKEY and CQ verbs")
Closes: https://sashiko.dev/#/bug/linux-a8594891-0fb5-4f85-b152-7796d372690b
Cc: stable@vger.kernel.org
Signed-off-by: Lee Jones <lee@kernel.org>
---
 drivers/infiniband/hw/qedr/verbs.c | 4 ----
 1 file changed, 4 deletions(-)

diff --git a/drivers/infiniband/hw/qedr/verbs.c b/drivers/infiniband/hw/qedr/verbs.c
index acab3cb98caa..d6077605741e 100644
--- a/drivers/infiniband/hw/qedr/verbs.c
+++ b/drivers/infiniband/hw/qedr/verbs.c
@@ -552,10 +552,6 @@ static struct qedr_pbl *qedr_alloc_pbl_tbl(struct qedr_dev *dev,
 	return pbl_table;
 
 err:
-	for (i--; i >= 0; i--)
-		dma_free_coherent(&pdev->dev, pbl_info->pbl_size,
-				  pbl_table[i].va, pbl_table[i].pa);
-
 	qedr_free_pbl(dev, pbl_info, pbl_table);
 
 	return ERR_PTR(-ENOMEM);
-- 
2.56.1.915.g69d5ec7298-goog

