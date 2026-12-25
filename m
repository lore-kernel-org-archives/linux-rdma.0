Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798228213;
	b=xAnF3KwRjVHl0a2LWxmw5VVDH1kb+zj92nHKfaR2GqAd9ZlbGwXE2ADgFjY6mXijPDc0
	 hSCCzieZe8Z7zUWzc+ppvkrpEvKP6z5u/2Pau2AKRE5qQCfZFfVzRBuvsftK5r01GvyOx
	 G7nhZMoUWvh8/yAJvA+pRxcsTa2a+UgvQhJrZpgN5xRtEz8pvpFUFTLYJ1AYeuV9CRhjq
	 FtYZ1jqrd2zXX62uhbGQ0b3FWKcNBcjJ39+I2rknVU/ARC6ZQpUK64r7d1yMeionSd4f8
	 WwXuuuLbdXPi5UYkDDkqaDsl0f5u1taqFE2ttE8oWb8WcpZHwpqJM7eO0wkzkkT4oaw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798228213;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=v6xYpc/hKTM6o0CoIbhHZKKGejNCCNXVVDOhYTXtU28=;
	b=zbBqCL12hLXI67vMoMeerjGhzYDChsagggBtDIUfxdn4kyEOrALDscB6zQab0Q15Bg//
	 c+ae7gOE5SikMy7OfupIPmHAu4TS6LzlrVL8p1e6w+d/zLBBI4BraloAcE/yvGeMyGt7k
	 koXgn/Iqaw9ByAhtqGsB9njJJ/FtpC4VChFL2uRzITCcS5DpheYNG1QUR7F0LnMcg5k29
	 naGGGJJmVj9iVFpH7p/amyp74ru+98sx9YwFD4uTtuoYQ6KANpWXl1YaJtNEtHG64eMfq
	 qNFUeF78BSbLdTVoxdJ4GrnVTOh/+E9RwBDP4/boY015AGw8cDbHR3HgnFowqum5TKQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Ved+eQF0;
	arc=none smtp.remote-ip=74.125.82.169
Received: from mail-dy1-f169.google.com (mail-dy1-f169.google.com [74.125.82.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D59FF606A333
	for <linux-rdma@vger.kernel.org>; Fri, 25 Dec 2026 19:50:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D59FF606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Ved+eQF0
Received: by mail-dy1-f169.google.com with SMTP id 5a478bee46e88-38ab8092b33so5842898eec.1
        for <linux-rdma@vger.kernel.org>; Fri, 25 Dec 2026 11:50:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798228212; x=1798833012; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=v6xYpc/hKTM6o0CoIbhHZKKGejNCCNXVVDOhYTXtU28=;
        b=Ved+eQF0FWijG29N4pFjMFW7sWd0jSGHR4h5uvf4CS4mWdqfcKd4IRn8uNH620HquJ
         1SqWXC2pFocObTPOVGJKjhyP0+n2pyaFBxCGr29NmfZBHwAKffcOOApb5bpf2yl7f+S3
         TLcnI9uhdTfxsWQ9X73agO2UVx2YtEeGAH8fu/bgVY908eL7Eucg2230KEkwRBuCaIc9
         /pneaVrKw6xW8GdMQXESyNCQFX1nV7UrCXqwYtji019zVSmuiD1DUhlt82YTr1Nk+O61
         8/isMqswlhG7w5gAgWetIiF8mVZHxJUOr9qqFKcDREI/cvSktiXKTvWPjklamQnC6JIO
         iTMg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798228212; x=1798833012;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=v6xYpc/hKTM6o0CoIbhHZKKGejNCCNXVVDOhYTXtU28=;
        b=mZvib27IOwWonift11ItsuSKacn2rUXudfP94WjHVHa0Nth80XpobXag5H+InlhxRy
         MpTlGoBI5v/BWwIfgwjmi6rxqwMSgKg2+a6fsJgD0bszNVuzzKAU9PDXcVnoi1somRDV
         wPqv+i9n91xPuhrdUHHWOltM8xXLaa1vI9resDqZmFkjZRU5zw8M14qs65yQjcqqADrl
         H6RPcB5ZNJFJ7TPDCFHixTdTh7kU4FbVLKW52JkJHvIUJ550D5GKkkD0yYJEv/2VBqdM
         3i7PdSeVpN3RXO1/KODyWscmfpzIlzJC6NNdwbbX0U5ZEzV7agO1/XPce9l3QhQyU02E
         a+ww==
X-Forwarded-Encrypted: i=1; AL+hErEBXN8rwCmIhHujaPem5RSMd9JGOavY62cLNKncfeBPr5t6E/QvG2ifAyCcduHWgl8kKDTKtz8mVps/@vger.kernel.org
X-Gm-Message-State: AB4q+uHDiXiszN3g4tcdc1TIQkmk6NeN8vq/igJ4I4RTNF6sw2+bDiHd
	c3sIHdVjc3I2Vm5231Watgv/1cp3ndj6etaAxoN3oNcqngJgSiwXIssm
X-Gm-Gg: AZFdTZfLlJ7jsIYhtyboZI6PKQK+CxljWX0dgemlPrWRLn1oLsCTaDNz0jJOGmLfaOQ
	KBZkaBCLPofN3MO0kceyF8CjEqQQPcyHFnpcXJjq4K/E7k1IbwOa0hdl8vzZwRqJNbAaYzdb/Xm
	0R1nWlTsrZUDaX3hM3We3UDFAH7c3s6W2yFEbIyVvILfOVsPHzKxh5FD/Ubrm51MiwpZLBdoUuE
	vhpZ2XdNhUwRckxxAY0TAYH5T1hcfu9XHfxskpUI3DFQvQST5bkJvmisjffLpzXNYuMK4Htr2KD
	yMrw89k6yhiMG8aPE5RX+qFumPmRFFwHJ7xoNW/3nDJ/ISK/qqrsIhilUnvrvTJuVRib7m39UCx
	Y3BUEHQ9hFGV+4Wr1ZyUDCuHML4Zmbj2SI1ev9CrD93NUEp9bhvYeSnW0hSASAbs1xwtKkHOkqq
	Ipp8/XFBbsR9lZ7oZqJZ4ESP7AQIKQjBrpu4vRF06lj/BDQThtVPaluQslhOOCHTHgEq3eVBrnV
	8qaXFz+iYEZrlrZxFyKMf6Nn0g09ms0/Ke0HzrvPzSHaBltXVTsi6K9SKo35DMVVfQutstqGQaT
	W7OgvwL7AyTz2HybD4obufng0QukGPG091dFsCq30DznL+zg0j1IKdUigfArynxyiWzGLVyZreg
	ZrmpVcuWIYdENn0ejGBqn9CbY4kKX5/6RwOjdu11dbyzheCS7lfvQppJ9zavJ1zk/OCwAbAFho0
	LnGubS6kKjGOwD0bjHB9QbFOus
X-Received: by 2002:a05:7300:d70b:b0:38a:a854:b707 with SMTP id 5a478bee46e88-38b2787b7edmr17052958eec.9.1798228211970;
        Fri, 25 Dec 2026 11:50:11 -0800 (PST)
Received: from localhost.localdomain (c-107-3-155-154.hsd1.ca.comcast.net. [107.3.155.154])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d10adacf8sm24729877eec.8.2026.12.25.11.50.10
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Fri, 25 Dec 2026 11:50:11 -0800 (PST)
From: Yifan Feng <evanfengff@gmail.com>
To: Zhu Yanjun <zyjzyj2000@gmail.com>,
	Jason Gunthorpe <jgg@ziepe.ca>,
	Leon Romanovsky <leon@kernel.org>
Cc: Bob Pearson <rpearsonhpe@gmail.com>,
	Bart Van Assche <bvanassche@acm.org>,
	Vangelis Tasoulas <vangelis@tasoulas.net>,
	linux-rdma@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Yifan Feng <yifan.feng@bytedance.com>
Subject: [PATCH rdma-next RESEND 1/3] RDMA/rxe: Restart a read response whose first packet was not sent
Date: Fri, 25 Dec 2026 11:50:06 -0800
Message-Id: <20261225195008.54115-2-evanfengff@gmail.com>
X-Mailer: git-send-email 2.39.3 (Apple Git-146)
In-Reply-To: <20261225195008.54115-1-evanfengff@gmail.com>
References: <20261225195008.54115-1-evanfengff@gmail.com>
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

From: Yifan Feng <yifan.feng@bytedance.com>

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


Signed-off-by: Yifan Feng <yifan.feng@bytedance.com>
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

