Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797890556;
	b=PXZn+TjSpUfwSYFIplEXxPAkFWifyQ5W7M5UXds1HQ6QEyZebyF/wZB64RkAMDnw3cG1
	 6aD25mKRPKcFAWFY8jGxTHGjfu4dTX9v29ii9LllEnVMuuLf/WWeLy6zRyNatzK8Et/S4
	 r9I8MdfsK2k+5BuVGlQZ8pM2e5mexzkFK3qW0K/QGepnu3zxW0EbvmAaEZQ/xqfkE2vjR
	 26+vFeaX/fBrUOZP9lmDGauftTgmBGdRUvoz444QD0cobIxMF1drD3VhFGMBRrlVk92cb
	 RU04u1zZTKF77QXNJ3qCSy39DP/ImCbI37Vip2yuXrAkKKoZYAMtGZnehkerUCgb7uQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797890556;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=LwWkQAoU0wKNrUQMPq/CAIJ6h228Jr3HxS+LBz2DJPc=;
	b=oatvOUwO53kEKVdOaHGy+Kf5DFmfpiOMUjb12eQR/7L/IYDuqIqNbv4H21Yimta6ELHN
	 9/kXWeaLQtJBhVptvaSgUwMgifP3z9XQMlHkTUWhoKqKQI0j5sZ6Tnn4Lk/1++3/j7z7S
	 5zIZfsYtpKvSaNTnJhh/3cPmN5A0ic6yXTH2P94AXMrbinIsjgeac6VSsSGBoFOPuti3s
	 IBcWwNALUtn0fo5/M96cQaqwO/2s5BdPYeGdAZzvPfi8ysTuwf8Dr6btKkxxA6hocnzfN
	 3FxqJ3nd/fJWR9IUayS/5/DSXbYwBSaIeFJGx+2ruOpsVYbP8BgpgH2b8+A35r8krJg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=F6lAOMga;
	arc=none smtp.remote-ip=209.85.161.46
Received: from mail-oo1-f46.google.com (mail-oo1-f46.google.com [209.85.161.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1CD7F606A31A
	for <linux-rdma@vger.kernel.org>; Mon, 21 Dec 2026 22:02:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1CD7F606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=F6lAOMga
Received: by mail-oo1-f46.google.com with SMTP id 006d021491bc7-6e560e00a86so135468eaf.1
        for <linux-rdma@vger.kernel.org>; Mon, 21 Dec 2026 14:02:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797890555; x=1798495355; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=LwWkQAoU0wKNrUQMPq/CAIJ6h228Jr3HxS+LBz2DJPc=;
        b=F6lAOMgaqXiIZjEGRBlGjp6FUqGxaCSzmTG2KCNcrr7KlnT39vUqt03VPBFSyS8ezy
         c5A/uvgPI2UvViSlSV9VokC+r48RV7OdEdMFOyoWgJZeo56gmZSUrfjhli4U3/RRig7d
         X3C4aD4gp0S2XqjofBuzffrFRgCxTrx/9HyC+W/OlNWOlbyLGgMJxVVPG2OXHdFWjQxC
         V7eejueKGwLQiN35ydQbTjIc74GNyeIyM5LIqW/XznGygMLQa6d2Gs1jA/OttNbLQY5P
         CfCDRUFdsDW4pb8XZfggGwXSnWkBuA6NJCgKmD3eTSJbAarRTzPhK2fCFYtarbD6jLy7
         XTQg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797890555; x=1798495355;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=LwWkQAoU0wKNrUQMPq/CAIJ6h228Jr3HxS+LBz2DJPc=;
        b=cHl+68JuWXQ4TBIGQvkmAcSFw/GyTx/vIkzzIlxy8h9jMa97XwMymOu9VCflSujV2D
         HhyYRsaqEUjdtOmkpUhFLGCmVwyrCUwy9jpoBJJyfB6Aep1vNFAp2oqp90bYbTlhUqjW
         KB/ronmFgCOKHLRDQTMcdRHsOiASVhiAK3U/RgOX5lolGr6HEY5ohkzEsnAYwXcCs45R
         WVOJcB36VvaPyTxMiIAYOOE3d8+biv9Eg/hxhsNoTNQjucgfSmh5B2T1wfDoNofKuI4r
         l8wEZDunA1oG/uED8xf4Wn+ZwlIZDhlNJuMnzZ26Xq4yVdgTcK5TxsV6KPozRax8UQqX
         dDUg==
X-Forwarded-Encrypted: i=1; AL+hErF2/dSMyU8o466kXSOXNX9OQWHX0I9OE4n9nc1tzfK4lmjOyT4kgOi5/lOcuaYRO0MLLh4d0QvvYALk@vger.kernel.org
X-Gm-Message-State: AB4q+uEqdLyqoVwLFzvghTieWqIJZqwMpKm5HJCzU8lMUP94zAkctJjf
	SAK0jaz12pMl5fkuwAFLdKcIUkFHYtp4zGyTA1wSv/rHN6Va4GWVKe7Z
X-Gm-Gg: AZFdTZe5Nt05tcZjiJSSVrgWXzpoc5klJi9Jf08UmtnP8J4e0qERULJLp/O2zncvpAQ
	c6ooj7ZLhXa/Toq/J0Yup2D6HOsgxbqTH872rIm5rHbSNCl4Tv8jCUr6Pe4XUKtkm88KqMOZP6q
	eS6viPLb2Zr587jQOoPw/c7V8On4p3IyLRZCLwvgy+jLwidokEfBs7i8QaeIPNGrVCtJzGaepHG
	+ZqGQR8fMtUP4pcnvsAcIBP77Y2StmxcZdEZAYxBQfZOydrE/bvNS/iO2g0hb2KfzlI08qrjcOO
	3QzhuDn3jUQnYkDFo+pwWG6R3bRZnncTTUaTnn0nxx9vGEI7Tirh5YcjTpAUaZChK3Jp7K7eDaG
	8SNIXUXCaV28mWUWBI8+oieYpS2VfVA+Kr4qmdnrMA0xJGt3WzSuXuwzbf2u9su4ZYv7W4zZNVM
	MkSYq/7MV6XKnd2To24iHF3288Gp9Iyot53pQ0VluviKmGriUaGJayqZRgm5Hfc9T4RSEdgJqza
	v21giFMm43bSg/OYHGPPV2zDStmTeWvZfcPCV6b0o42edqXgFaJ+qEcqUiZoeY2w3HkpTcR7xvp
	b1ve7gMuk959Fi9dn2eE72aYi2/7V79rmNQc/i53P9f4dCSXI9tJ294zEWqs+GAQ8Mcg6Fy4poi
	CQQHwOxlDdTv80Y/4aNKv3CdlmWjiUZKhOP7EZC+U0sbIAzLYSlTPnf7EHXw=
X-Received: by 2002:a05:6820:a283:10b0:728:b750:7bc7 with SMTP id 006d021491bc7-73ac8921ee5mr33965eaf.82.1797890554937;
        Mon, 21 Dec 2026 14:02:34 -0800 (PST)
Received: from FKXX2DL94F.bytedance.net ([72.29.204.230])
        by smtp.gmail.com with ESMTPSA id 586e51a60fabf-5120a18a2dcsm7486648fac.9.2026.12.21.14.02.32
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Mon, 21 Dec 2026 14:02:34 -0800 (PST)
From: Yifan Feng <evanfengff@gmail.com>
To: Zhu Yanjun <zyjzyj2000@gmail.com>,
	Jason Gunthorpe <jgg@ziepe.ca>,
	Leon Romanovsky <leon@kernel.org>
Cc: Bob Pearson <rpearsonhpe@gmail.com>,
	Bart Van Assche <bvanassche@acm.org>,
	Vangelis Tasoulas <vangelis@tasoulas.net>,
	linux-rdma@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Yifan Feng <evanfengff@gmail.com>
Subject: [PATCH rdma-next 1/3] RDMA/rxe: Restart a read response whose first packet was not sent
Date: Mon, 21 Dec 2026 14:02:29 -0800
Message-Id: <20261221220231.48411-1-evanfengff@gmail.com>
X-Mailer: git-send-email 2.39.3 (Apple Git-146)
In-Reply-To: <20261220234734.16951-1-evanfengff@gmail.com>
References: <20261220234734.16951-1-evanfengff@gmail.com>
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

read_reply() chooses RDMA READ RESPONSE FIRST or ONLY only while the
responder resource is in rdatm_res_state_new, and it leaves that state
before the packet is given to rxe_xmit_packet(). When that send fails,
res->read.resid and res->cur_psn still describe the packet that was not
sent, so the retried read request is answered with a RDMA READ RESPONSE
MIDDLE packet carrying the PSN of the first packet. The requester has no
response sequence to attach that packet to, and the read does not
deliver its data.

Choose the opcode from what was sent instead, and begin a new response
while res->read.resid is still the whole length of the response. The
state keeps its other job, which is to tell the memory region lookup of
a new request from the lookup of a response that is being continued.
For a zero-byte read, do not recheck the invalid rkey when resending the
response, since no memory region was looked up for that read.

Fixes: 8700e3e7c485 ("Soft RoCE driver")
Signed-off-by: Yifan Feng <evanfengff@gmail.com>
---
 drivers/infiniband/sw/rxe/rxe_resp.c | 22 ++++++++++++++--------
 1 file changed, 14 insertions(+), 8 deletions(-)

diff --git a/drivers/infiniband/sw/rxe/rxe_resp.c b/drivers/infiniband/sw/rxe/rxe_resp.c
index 1e6622ce2158..b8abbe4e297d 100644
--- a/drivers/infiniband/sw/rxe/rxe_resp.c
+++ b/drivers/infiniband/sw/rxe/rxe_resp.c
@@ -971,20 +971,26 @@ static enum resp_states read_reply(struct rxe_qp *qp,
 			if (!mr)
 				return RESPST_ERR_RKEY_VIOLATION;
 		}
+	} else {
+		/* re-lookup mr from rkey on later packets of a non-zero read.
+		 * This can fail if someone modifies or destroys the mr
+		 * since the first packet.
+		 */
+		if (res->read.length) {
+			mr = rxe_recheck_mr(qp, res->read.rkey);
+			if (!mr)
+				return RESPST_ERR_RKEY_VIOLATION;
+		} else {
+			mr = NULL;
+		}
+	}
 
+	if (res->read.resid == res->read.length) {
 		if (res->read.resid <= mtu)
 			opcode = IB_OPCODE_RC_RDMA_READ_RESPONSE_ONLY;
 		else
 			opcode = IB_OPCODE_RC_RDMA_READ_RESPONSE_FIRST;
 	} else {
-		/* re-lookup mr from rkey on all later packets.
-		 * length will be non-zero. This can fail if someone
-		 * modifies or destroys the mr since the first packet.
-		 */
-		mr = rxe_recheck_mr(qp, res->read.rkey);
-		if (!mr)
-			return RESPST_ERR_RKEY_VIOLATION;
-
 		if (res->read.resid > mtu)
 			opcode = IB_OPCODE_RC_RDMA_READ_RESPONSE_MIDDLE;
 		else
-- 
2.39.3 (Apple Git-146)

