Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796644352;
	b=jUxmIs6uQSypxq0jnvrVz78FqTXVT6IrWsuFfdh8e+snAJRs38KJUXbpl0sFaHWmt1yl
	 Hmgs+O1nkei/BqdZaK4HUiyLmZ8oH2hHgBdOXxJa9VbMLoFA9n9s73wO1m9oIZMlVngkK
	 ux9Vs5+1y0tnnz8lfBBZjusz7ASGuxRMl2YXNSY8xfgtpnIPdL7NiJM3EMYi0yN/O3G+c
	 wqUuuj8CzKyYmdwcBFHyK2841PMET4UQ6HMIMDlI+F0M4aDFb9ar2e3326+I/9ogniK05
	 W2P1DlGyhWszsH+pgRQVJ8sOxDVPj2fxz6e3+fdMJRabd0WGu7IsVBjUvploOwfPiTA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796644352;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=wOQTEIYrLqOuLtozdmMSC+kW9Wdoku7khalP4iW+als=;
	b=SWe9gEOJwA9KsccQqtT0GTOhPA+UDJoZDVg2fUrWbPPT0e3j01XzOrlqnHWCECa9i4oG
	 8rYOONYLypRpaVVlsJqlwkqJAwjFOXMX6ND9VIP/q9Rg2WEdXTl1nfGAXpjRzGiO6zO4t
	 kR6FyOnUNEBgIcA9gpQOTJ88xOc3Foy9khz5OR+lHM3a83YmGUVE3mnjTEqdaZsnM9EiX
	 XOEPckXTn+EHb046E43VG2Zxht5wdu2KvmR/7Of6t8Tu1OMUI0YaPDqzF1U6zkEVGc53r
	 nAmW7NdGW1kGxWoWCsSIfoYjhpu8UCYjFIHLeG558zNmcacCxSpxxaKrRvrmrWnMTvw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MhdBTHhs;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1D108606A31F;
	Mon,  7 Dec 2026 11:52:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MhdBTHhs
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 30E991F0093B;
	Mon,  7 Dec 2026 11:52:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796644352;
	bh=wOQTEIYrLqOuLtozdmMSC+kW9Wdoku7khalP4iW+als=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=MhdBTHhspBsMSHI/VxJWBgWmRK/pTROFFKnWVUqu6kuZb6ZGZczUnzdwU7gtMi0O/
	 /v52xnvnrpyq5jvV16DE2sW4FFnt3yvtzKHiI0pTRUVJoPDTa+VzhzYQU2YjH0N9wS
	 rsKuoiMG9qZvmkxXbGVStI9D5eIxkMny+BTpISjxfOV3z9s1v7f+k1bUzs/Ob6FAIM
	 KpMpBQ5hlfqiakZ1VfpTipAmlA5iKqzAY5EMwXppBUPCZsTvRy21YUTlIGNDNPICJ9
	 41y12N2laSkDQideZadaradcfKLtgXM8mOHrSDQ3YBpYjnh+ieaNQNOXuRFfv3g1iP
	 OelPlA3GD5wAw==
From: Lee Jones <lee@kernel.org>
To: lee@kernel.org,
	Cheng Xu <chengyou@linux.alibaba.com>,
	Kai Shen <kaishen@linux.alibaba.com>,
	Jason Gunthorpe <jgg@ziepe.ca>,
	Leon Romanovsky <leon@kernel.org>,
	Bernard Metzler <bernard.metzler@linux.dev>,
	Wei Yongjun <weiyongjun1@huawei.com>,
	Yang Li <yang.lee@linux.alibaba.com>,
	linux-rdma@vger.kernel.org
Cc: linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH 05/10] RDMA/erdma: Validate user CQ buffer length in erdma_init_user_cq()
Date: Mon,  7 Dec 2026 11:51:03 +0000
Message-ID: <20261207115153.2995616-6-lee@kernel.org>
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

erdma_init_user_cq() pins the user-supplied qbuf_len without verifying
that it is large enough to hold cq->depth completion queue entries.  A
userspace caller specifying an undersized buffer allows hardware DMA to
write completion entries past the end of the pinned memory.

Reject qbuf_len values smaller than (u64)cq->depth << CQE_SHIFT with
-EINVAL.

Fixes: 155055771704 ("RDMA/erdma: Add verbs implementation")
Closes: https://sashiko.dev/#/bug/linux-819a7435-6062-468e-9de1-d5a9e5796ef9
Cc: stable@vger.kernel.org
Signed-off-by: Lee Jones <lee@kernel.org>
---
 drivers/infiniband/hw/erdma/erdma_verbs.c | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/drivers/infiniband/hw/erdma/erdma_verbs.c b/drivers/infiniband/hw/erdma/erdma_verbs.c
index 230a5dd87937..8f2d28422a37 100644
--- a/drivers/infiniband/hw/erdma/erdma_verbs.c
+++ b/drivers/infiniband/hw/erdma/erdma_verbs.c
@@ -2005,6 +2005,9 @@ static int erdma_init_user_cq(struct erdma_ucontext *ctx, struct erdma_cq *cq,
 	};
 	int ret;
 
+	if (ureq->qbuf_len < ((u64)cq->depth << CQE_SHIFT))
+		return -EINVAL;
+
 	attr.start = ureq->qbuf_va;
 	attr.virt = ureq->qbuf_va;
 	attr.len = ureq->qbuf_len;
-- 
2.56.1.915.g69d5ec7298-goog

