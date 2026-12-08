Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.219.70
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796695008;
	b=vLU9FKovyebXkzRjWW54mW8mVNj4boTiqLOUxjY+3Hc8w3fzu1N24m5vi8608sPxLnG8
	 aehhI6O5v/eoMVlCDKIHPGOlrrjZbtTzP4DxcGIqIlYN3xOVqFowo6Q8XDFq3bvSQo7RQ
	 r+prss7U4/sRXcvmP/JNO1QT1JIvQetC+E5GlwTWbsmf2qU/6HXyP8En4cA3b6O3S79Ue
	 iBSdjfGzp0UQIB/ekQHjaUdid4TAUgNSPn72ziR/zp4QIK9RqnYh5dZPLQLi1Kb6hrtY0
	 sVnmiVfdFPkZ9k4ZdFMY0ci2rvraJxHQOBX9qHsOEgyMC7CF8oxSTqrQ2v3/N/ITSRw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796695008;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Received:Date:Mime-Version:X-Mailer:Message-ID:
	 Subject:From:To:Cc:Content-Type;
	bh=v4iy7PlNCFIETRV4nQiJwnZLKNFdgeSkHUQSFsptxx8=;
	b=hoYgeBQ7cJ5myE0v+8GHhyNzHDko6hTlsuLqSKEW9aO9TSrG1D/oofk4EO1pqmpOqpAu
	 Oe2BnZO6J3hM/4h43LgrjRWFZJn7+ACs2uJYB0ERoYbMwqAuaX1udUeQQTpHYlvzr2foK
	 vQfCOA2L3jRxSYpKoc7KtCSi7bUgmBE24hSY8fdNZpvT27zhwkRoHNrlK6u3hEVPACEfK
	 lUYfxoC1Di6E8Cdizx/ZNMKNQ3gR+l49F/1dO0wmaKOlENqraKSbDFOUJ7V+Gc5oKoQ9n
	 ToESMtqrhidotkknpHTYBd7KLyTjkIXdr3yFRl69PR3BJX23nidO8EB+jQB5ZjEt74w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--jmoroni.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Kjtv6+bM;
	arc=none smtp.remote-ip=209.85.219.70
Received: from mail-qv1-f70.google.com (mail-qv1-f70.google.com [209.85.219.70])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5E807606A31D
	for <linux-rdma@vger.kernel.org>; Tue,  8 Dec 2026 01:56:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5E807606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--jmoroni.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Kjtv6+bM
Received: by mail-qv1-f70.google.com with SMTP id 6a1803df08f44-9210bbc04abso87468116d6.2
        for <linux-rdma@vger.kernel.org>; Mon, 07 Dec 2026 17:56:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796695007; x=1797299807; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:mime-version:date:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=v4iy7PlNCFIETRV4nQiJwnZLKNFdgeSkHUQSFsptxx8=;
        b=Kjtv6+bMq+Wh595mSyKAZQnBXD660gjFWEHlSPIdxPRkbE/ZrV2FoA4lzDpqHr6m1H
         uYDw5ExLiSeMom57MF8PzYeF7N82BoWMl3GE9Na7j2jG26E1N6ao509GezfQS7tftQNj
         vwcUdVERLOvaYQ2J4PiN8dgBhSfFizD5qfOMbK2udlpT6P/dO1+7rMzI83k4rafox30k
         pKYtAst3bROj00RYKiCvLIr2GRbgIZT91Uy+smeHm1yXRDwC2XD69NaZy4iVbfrG3hYE
         v6MwmLfGPgO3deWFU2wITEtaQ9AwS9+160qxYriImHGE7VCTMTBgvk/mvc1r7sG1t3+J
         xdAA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796695007; x=1797299807;
        h=content-type:cc:to:from:subject:message-id:mime-version:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=v4iy7PlNCFIETRV4nQiJwnZLKNFdgeSkHUQSFsptxx8=;
        b=FyQjdzfcaKD/yU31wkD7T2ad5pA2DdEKoWBF38R5CEfLZOPb2kmqYp2DFAuaIO/9Qu
         TuGrBudedIaR821puq6+doczaBw2XM3bJpVX22mUwpJJLZj/w9D5on4fYnrVARtyQJ2E
         6NiQDcWrq9LSagB4AR47ytDbJ17uoIB/4QveMFfFgvQnK/U6MzCxX8vP7tR5wcJs9+1G
         VPIxJ0qGToBDuwY1gAh7gjdPQpD87aA7Wf2gzVVNKVDPFFP0B+dbCi4DjHG6kgE/x2fK
         tRai9zMEbzQ0Muo7MoWDgelsolIH8NP8q7+KsDoJxT1XJBtl41fQx31aNM1PzVKd+Ye7
         Dl8Q==
X-Gm-Message-State: AB4q+uFnnrY7pSH7CPw8s9yr8joUmfbYz7cPbvvG6ZGn5F5oqbXnea0i
	PieSQ4+7nxLkyQ+xHccBnJNTZPhbuOKXuC1/Ru8uVIdQtxVkgFOpaYCNhGb1E2iTYGAUI38WI6a
	CDVUp7KK2jQ==
X-Received: from qvvv25.prod.google.com ([2002:a05:6214:8099:b0:91e:c1e3:bd2f])
 (user=jmoroni job=prod-delivery.src-stubby-dispatcher) by 2002:a05:6214:458f:b0:921:231f:b614
 with SMTP id 6a1803df08f44-921e247cdecmr166374896d6.39.1796695007144; Mon, 07
 Dec 2026 17:56:47 -0800 (PST)
Date: Tue,  8 Dec 2026 01:55:36 +0000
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
Message-ID: <20261208015538.1050656-1-jmoroni@google.com>
Subject: [PATCH rdma-next 1/2] RDMA/irdma: Do not flush WQEs when a RoCE QP is
 moved to SQD
From: Jacob Moroni <jmoroni@google.com>
To: tatyana.e.nikolova@intel.com, jgg@ziepe.ca, leon@kernel.org
Cc: linux-rdma@vger.kernel.org, Jacob Moroni <jmoroni@google.com>
Content-Type: text/plain; charset="UTF-8"

irdma_modify_qp_roce() flushes the SQ+RQ and sets flush_issued
for every state above RTS, including SQD. However, for SQD, the
SQ should just be drained and suspended (not flushed) and the
receive side should keep working.

However, the current behavior results in all posted receives being
completed with a flush error upon entering SQD, and no WQEs being
flushed when the QP finally does transition into error because
flush_issued is meant to be one-shot and never cleared.

Fix this by only triggering a flush for states above SQD.

Tested on an E830 by:
- Posting receives and then transitioning the QP to SQD to ensure
  they were not flushed.
- Posting additional RQ WQEs on the QP while in SQD and then
  transitioning it into error to ensure they were flushed.

Fixes: b48c24c2d710 ("RDMA/irdma: Implement device supported verb APIs")
Signed-off-by: Jacob Moroni <jmoroni@google.com>
---
 drivers/infiniband/hw/irdma/verbs.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/infiniband/hw/irdma/verbs.c b/drivers/infiniband/hw/irdma/verbs.c
index 3eb0d4c77c87..9266dfc278dd 100644
--- a/drivers/infiniband/hw/irdma/verbs.c
+++ b/drivers/infiniband/hw/irdma/verbs.c
@@ -1725,7 +1725,7 @@ int irdma_modify_qp_roce(struct ib_qp *ibqp, struct ib_qp_attr *attr,
 				iwqp->iwarp_state = info.next_iwarp_state;
 				iwqp->ibqp_state = attr->qp_state;
 			}
-			if (iwqp->ibqp_state > IB_QPS_RTS &&
+			if (iwqp->ibqp_state > IB_QPS_SQD &&
 			    !iwqp->flush_issued) {
 				spin_unlock_irqrestore(&iwqp->lock, flags);
 				irdma_flush_wqes(iwqp, IRDMA_FLUSH_SQ |
-- 
2.56.1.987.g2ec0ab4260-goog

