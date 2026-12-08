Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.72
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796751279;
	b=vaU5D6CLsSpQHJUNApJEg77QkZwseNqx5AJVC3OAwWuUqsnuHz+GlT3e4jZSb1kWBvwz
	 +m6apnBR4P8mmHn4PlJE8hpDNZIlOF7XA+fa8/PicNozPNw3M/SQ/csoLby4uqhRzwLFD
	 S26q3wwXO5uP8cYvgdsjQAfq6zIfrJDeZRUqeMOk+i3hvusUkRJqMeDUmEMtxHtxjOsJO
	 ISV/+beO4+INWgDAEjpYXxXWjii/bP9KTxzLjLzKduJZk0QJZNoCO0dfP4jUf0uJx4ssb
	 q7n4pOdsvkr0zpIi6gAXzsmeClg9wHrAfLcVjAk5aybzpbksWNad/8iZW8gdjdc1UCw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796751279;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:Mime-Version:
	 X-Mailer:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=nMy5VRrmExRTFkBa0rCPKFvFIJ91H1p9TK4WDKwslrA=;
	b=H7RmyXb7GPIFZK6+9nxI9cdCrPBMVXxs69ee1rpfjUdaT6FFcxSOr7kiRQzY4EEYJZa7
	 c7fgIduJhrjMyc+7ZoJOSMCt/2G4P+82tgbrtmbIJ0wdMl4wj1hrx2pCp6EneEstmSZXK
	 hGtRZLVb8qupYR+UUYxNwo4hcwtwXV9Ch4k2W/Vt1cT3FOa2ZWZGzJhSXAkfdZNV5rNme
	 guowIC2TEKa61UtHFcgGJzArWIXgxdVG+z5CAwnKfMn8Tdf5zvFmBb8GeFbqDyK2wzwxe
	 lPtBSKL1doCCzQHAlznsfObWBB7qIXeXWh8MHkBmb9lgYh4SepFq5gHL5KSdDZpL/aw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--zhenwenliang.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=p9jZnXwM;
	arc=none smtp.remote-ip=209.85.210.72
Received: from mail-ot1-f72.google.com (mail-ot1-f72.google.com [209.85.210.72])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B13C4606A31D
	for <linux-rdma@vger.kernel.org>; Tue,  8 Dec 2026 17:34:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B13C4606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--zhenwenliang.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=p9jZnXwM
Received: by mail-ot1-f72.google.com with SMTP id 46e09a7af769-8638cec661bso80543a34.3
        for <linux-rdma@vger.kernel.org>; Tue, 08 Dec 2026 09:34:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796751277; x=1797356077; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:mime-version:date:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=nMy5VRrmExRTFkBa0rCPKFvFIJ91H1p9TK4WDKwslrA=;
        b=p9jZnXwMp7zQ0izm3/cfYTQC7C8OcXfaSsiNzThx+jnXEmJow0C4OqwLDC/qREDK6B
         NGroNTvh1NQS7SjPdsfPHO7c7GjxvaaX7//yALOk9z8QwPGMPNrVA1q7somCLMKQoEzF
         0V/ohr+ppdbI9K59yMa0gJwPaurtayV3Pz5YtxtSXB+h6uJeVRPWKJaksoPZp5/eUHbx
         F/R3ygr8LuPxeD+Jh58blw4nI62DN0zJ/86cqY3bB3Vj6CLb4zRX9zSYC9wXl5jHEoPJ
         sILQq/HGGS43OxmXkWpRF5bZ/F6eat8BGbr8aMULGguzqk9zupx1RTmTk+hTbGNhQ3bw
         1E6A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796751277; x=1797356077;
        h=content-type:cc:to:from:subject:message-id:mime-version:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=nMy5VRrmExRTFkBa0rCPKFvFIJ91H1p9TK4WDKwslrA=;
        b=qi5YxCmOFHNDRMhstkrXT010z0GFZQG4AIxFf69rItnw3DNiVv5K51Rd2F8VaQs3EG
         aktZVisEP+ru//Ob9/SU1JM5sDuDGi5/uGoAdQ5FQ89gK2ohkm86jCoXb92q+tZjfnZF
         KrjJJiRHHO6sWV9ilRkE+7/gb/yb5qJjZuBYYFpewia8gOWVgiboJmwPe+k5FVS5TL5O
         6QlEkGzl944eyIM6Hxfvd6z7vNDjN1BnkdF13lFUiLxP6sVkSuH5yq6K7F+O7l1JlIr0
         CP4vojO5y5qoC35mpmQvZCvW285nYssACkLpJaZBxJbJffcY4BEqMX3udXKg393ig0PD
         sNGQ==
X-Forwarded-Encrypted: i=1; AL+hErH2JQPQId6CbAA5aRULJSAmIpvm8Sx9nNuNgqsbMa8/JqXjDLqjCfgrn0bGm8W2WFNvQTGPmKD9wE2M@vger.kernel.org
X-Gm-Message-State: APuU4Z8KwwB+cpj5sqcMlkv2sT9YKrL3sN2vwF4kcRsm2lgnBGsRq078
	j1JfV0fTMsUCBF3KEfel+Z9qZNfjCmx6bEJpwb9mCz6rf5QXQw5v5Fx3ukSCojOrumVllxiMYCg
	iEkXqmNoDsXFtGIM0WBCRJZbvNPmicw==
X-Received: from jaic25-n1.prod.google.com ([2002:a05:6638:e0d9:10b0:622:e2ef:b207])
 (user=zhenwenliang job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6808:4fe4:b0:540:5827:6d96 with SMTP id 5614622812f47-57f93d87dd4mr93103b6e.31.1796751277365;
 Tue, 08 Dec 2026 09:34:37 -0800 (PST)
Date: Tue,  8 Dec 2026 17:34:35 +0000
X-Mailing-List: linux-rdma@vger.kernel.org
List-Id: <linux-rdma.vger.kernel.org>
List-Post: <mailto:linux-rdma@vger.kernel.org>
List-Help: <mailto:linux-rdma+help@vger.kernel.org>
List-Subscribe: <mailto:linux-rdma+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-rdma+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-rdma+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <20261208173435.1606638-1-zhenwenliang@google.com>
Subject: [PATCH] RDMA/siw: Order the RQE flags load before reading the RQE
From: Zhenwen Liang <zhenwenliang@google.com>
To: Bernard Metzler <bernard.metzler@linux.dev>
Cc: Jason Gunthorpe <jgg@ziepe.ca>, Leon Romanovsky <leon@kernel.org>, linux-rdma@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

siw_post_receive() fills a receive queue entry, issues smp_wmb() and
sets rqe->flags to SIW_WQE_VALID, but siw_rqe_get() checks the flags
with a plain load that does not order its later loads of the entry.
On arm64 and POWER it can then accept a newly posted entry but use the
old entry's SGEs: the SEND data lands in a buffer the consumer already
got back, and the new receive completes with its buffer not fully
written. Use smp_load_acquire() for the flags.

Reproduced on an arm64 VM (Google Axion) with Ubuntu's siw module and a
test module: 58 receives used stale SGEs in 1.2 million iterations; 0
with only this change applied to the same source.

The problem was found, and this patch prepared, with the help of a
formal analysis tool we are developing that uses AI assistance; I have
reviewed the analysis and the patch.

Fixes: 8b6a361b8c48 ("rdma/siw: receive path")
Signed-off-by: Zhenwen Liang <zhenwenliang@google.com>
---
The SRQ path is not affected; it holds srq->lock. Tested kernel: Ubuntu
7.0.0-1018-gcp, whose siw_rqe_get() and siw_post_receive() match
mainline.

 drivers/infiniband/sw/siw/siw_qp_rx.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/drivers/infiniband/sw/siw/siw_qp_rx.c b/drivers/infiniband/sw/siw/siw_qp_rx.c
index e5b641c..ebce5fa 100644
--- a/drivers/infiniband/sw/siw/siw_qp_rx.c
+++ b/drivers/infiniband/sw/siw/siw_qp_rx.c
@@ -348,7 +348,8 @@ static struct siw_wqe *siw_rqe_get(struct siw_qp *qp)
 
 		rqe = &qp->recvq[qp->rq_get % qp->attrs.rq_size];
 	}
-	if (likely(rqe->flags == SIW_WQE_VALID)) {
+	/* Pairs with smp_wmb() in siw_post_receive(). */
+	if (likely(smp_load_acquire(&rqe->flags) == SIW_WQE_VALID)) {
 		int num_sge = rqe->num_sge;
 
 		if (likely(num_sge <= SIW_MAX_SGE)) {
