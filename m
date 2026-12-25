Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798220102;
	b=jqa+p/vxWIMqBURzdzB0/5TgDhvnLBgLR0J/Mjc4+J4J721bL6f9lS8rWRy15B2f9hBl
	 a/qkXLNsM5fouv9Ex/8lDScdfYZ3YcvkQxmdgvpPcX7Wvi/w/+nNcRjNgfUz07NgIV15m
	 4C3voGN3v1LJSYKJFRQ4r4KsAuUQUIMJomFVuUqFEqlxSeK0YJd/qrBwevVcx5wPU+RkH
	 S6NufKrLn/ZTyFnIMt37IkrR5zashFnKryk7l6b4Bxaj3sdQjHi1FuQqbj+6KZyT9pWhv
	 ymaCOCgu/FHhXAQl6DxThs7TodGBvOZpEHSQFelUkw6Kl6VUttwO5qRfZONif1h72kg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798220102;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=Rq8inJgJLObBo2kFkpDlrn+JYcoxb+G3RO0r1FcATlE=;
	b=hvqMwpOC51LCfwnkJkrbOiDZBDot6pRrrv8Xiq31IiD+nxaeBhioZkV18fY88bZxPNp4
	 t/wZM5oYi7uBO7xCtevvI+mazepHHCO/VgEdGsfiJ/P9EJICE7JmUJXbIJ6+DmcwbVUk6
	 mT1O8fo4Ou83AJMc+qvFBojfX5fiRpWpK6VjePSbFFhiOjFU00nbQLFR7GLN51FSq6LLn
	 cM4oykDHARVJExV//9c7Yqutg/GSnHXk7nts9Jvf35l4kkW6TwBhMfvvRJQ0UkxOIUHR5
	 SXBPWzm5+yH3I/4I3DXgQi0OrGFm3CHFe6onOgAApO9985c2oOWfVBr3sIVhNP9HbTQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nqDhbiaS;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 439F6606A68E;
	Fri, 25 Dec 2026 17:35:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nqDhbiaS
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798220101;
	b=yNOspvhjKmQj+o9WmDhvh9UBEQEOtCsfokQzcDEGTe9ecGuPiAr8bYWMKpGk3SZceZ2d
	 mZgmkxHBAAf7NBOKoqEEzbuMSWu1cbYLhDdGHZFMERQryHVMRG8NI7YTrcpooKjAb36d+
	 hW2BcWZDiu6iuaHgJE8M8oy5yKyry5u4MZx/FKNnMTD7lX0M7gDWFr0B3cBdDHpB2oOav
	 8KQ+bVndKEdknmtYmLwo5uJkA5dPs5idcVfLtLbaSdxt2k7UAGzPFD1G16HF3mcOkG90C
	 uVgjmVTrgd/ZyP/oFFyOGw0z6mdoaYYtcfOs3O9YMQvdvQV9jnw50eCzQTkfcz5S/Rw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798220101;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=Rq8inJgJLObBo2kFkpDlrn+JYcoxb+G3RO0r1FcATlE=;
	b=B/4wMS48ToC2QIzGsyN4qFWlMhwftw49Ta/PIQG7RHWeBtKC7Ro+agy7B6dP7BRZXBaB
	 pC1XcuWHH+KEB8LAgCmDXEWyVjR+uhm2dnhUuHDPZ2hn1o2Teu8JLrMRCTBcHHndAgRtr
	 dlBSNDYDvtj26KGAthpDe0l38thCCIUBagL56fbkm6KkMR8UZghz2osxfPfY+JdfHXQjZ
	 rQcrySaQsM9RVgti7LJpeBvWKdbpQPNJsJPRSz9agF4X6TXQlcXDp2/KH/Tcpt/CSg7vb
	 F/26eRciJUc2c9VE7eODgB0qtyi99g19EBPS3WLzpVBBiGc9vF1LHOQ5cVNF86a9wqg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 732791F000DD;
	Fri, 25 Dec 2026 17:35:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798220101;
	bh=Rq8inJgJLObBo2kFkpDlrn+JYcoxb+G3RO0r1FcATlE=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=nqDhbiaS3iUOp49y7B6KhrnD3YNXAkU9UjxQ09rqjk0Yx5IRK7eUHbrCEJP84ku+P
	 KgN+oGDoeTXNP5nTkPAlM98pOBwwIIrqtVPg7gkYsYVsZSsXrEB2vKPjEmTiY6mSoG
	 t2VNGpMWsV8Z3n34FblQCmdZerfYVa0vikuXy7xN48wCMSlbbItz89y6KdkrwMZQIj
	 tWuKXFLXM//se5YWSKn8Z4PtC31wSj+2P81xUGzSMNPO4Wrxbg4PTmGEFWTocQj9Nx
	 s0C/cVdlt7xT2OWxxsDvEdBqZ0CnEcBi6oLO8fOUfGzbz6K7JTAk+T1KPjropITtlS
	 ACAw/T4tkirfQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 0170857A0B;
	Fri, 25 Dec 2026 17:35:00 +0000 (UTC)
From: James Sawyer via B4 Relay <devnull+james.jamessawyer.co.uk@kernel.org>
Date: Fri, 25 Dec 2026 17:34:58 +0000
Subject: [PATCH rdma-next v2 3/4] RDMA/siw: Advance the ORQ when a READ
 completes in error
X-Mailing-List: linux-rdma@vger.kernel.org
List-Id: <linux-rdma.vger.kernel.org>
List-Post: <mailto:linux-rdma@vger.kernel.org>
List-Help: <mailto:linux-rdma+help@vger.kernel.org>
List-Subscribe: <mailto:linux-rdma+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-rdma+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-rdma+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261225-siw-reject-hdr-v2-3-f1aee2357498@jamessawyer.co.uk>
References: <20261225-siw-reject-hdr-v2-0-f1aee2357498@jamessawyer.co.uk>
In-Reply-To: <20261225-siw-reject-hdr-v2-0-f1aee2357498@jamessawyer.co.uk>
To: Bernard Metzler <bernard.metzler@linux.dev>, 
 Jason Gunthorpe <jgg@ziepe.ca>, Leon Romanovsky <leon@kernel.org>
Cc: Michael Bommarito <michael.bommarito@gmail.com>, 
 linux-rdma@vger.kernel.org, linux-kernel@vger.kernel.org, 
 stable@vger.kernel.org, James Sawyer <james@jamessawyer.co.uk>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798220098; l=2043;
 i=james@jamessawyer.co.uk; s=20261203; h=from:subject:message-id;
 bh=sMEyU2PeAS1ZFEU6gIKCDv0bBqYfECsyMy/Iwp+ckIE=;
 b=nzPKLrR3OEDA8urQ4O4gyb4qmdbkkclEcXiE/8/RPgjjaEzOr4JPRO0UJMnDbdyJhZ/GrzPBp
 0qJ2Xqx3URkAYosAbBStcITH38w3QIKdjI7h0pazdPLxbjtObv4gTrS
X-Developer-Key: i=james@jamessawyer.co.uk; a=ed25519;
 pk=97d0xHacZOmlJXs5Pj8Vv8mVWW2CBNhqBLMVT3VQjis=
X-Endpoint-Received: by B4 Relay for james@jamessawyer.co.uk/20261203 with
 auth_id=1733
X-Original-From: James Sawyer <james@jamessawyer.co.uk>
Reply-To: james@jamessawyer.co.uk
Content-Transfer-Encoding: 7bit

From: James Sawyer <james@jamessawyer.co.uk>

When an RDMA READ fails after its first response segment,
siw_rdmap_complete() completes it and clears the flags of its ORQ entry,
but does not advance qp->orq_get. siw_sq_flush() stops at the first ORQ
entry without flags, so the READs queued behind the failed one are never
completed.

With nvmet-rdma, a peer can cause this before it is accepted as a host:
send two Connect commands, answer the first READ with two response
segments, then send a header that siw rejects. The second READ keeps a
reference on the queue, and the release worker stays in D state:

  nvmet_sq_destroy_killed+0x24/0xb0
  nvmet_rdma_free_queue+0x77/0x330
  nvmet_rdma_release_queue_work+0x2c/0x40

Advance qp->orq_get as siw_check_tx_fence() does for a READ that
completes without error.

This needs the earlier patch "RDMA/siw: Complete the interrupted
message, not the rejected header". Without it, a rejected header that
says READ RESPONSE can bring an unfinished SEND here, and qp->orq_get
moves although no READ was completed.

This issue was found and the fix written with AI assistance (Claude).

Fixes: 8b6a361b8c48 ("rdma/siw: receive path")
Cc: stable@vger.kernel.org
Signed-off-by: James Sawyer <james@jamessawyer.co.uk>
---
 drivers/infiniband/sw/siw/siw_qp_rx.c | 8 +++++++-
 1 file changed, 7 insertions(+), 1 deletion(-)

diff --git a/drivers/infiniband/sw/siw/siw_qp_rx.c b/drivers/infiniband/sw/siw/siw_qp_rx.c
index 2aba075d70d1..27995eae772a 100644
--- a/drivers/infiniband/sw/siw/siw_qp_rx.c
+++ b/drivers/infiniband/sw/siw/siw_qp_rx.c
@@ -1321,8 +1321,14 @@ static int siw_rdmap_complete(struct siw_qp *qp, int error)
 			rv = siw_check_tx_fence(qp);
 		} else {
 			/* Disable current ORQ element */
-			if (qp->attrs.orq_size)
+			if (qp->attrs.orq_size) {
+				unsigned long flags;
+
+				spin_lock_irqsave(&qp->orq_lock, flags);
 				WRITE_ONCE(orq_get_current(qp)->flags, 0);
+				qp->orq_get++;
+				spin_unlock_irqrestore(&qp->orq_lock, flags);
+			}
 		}
 		break;
 

-- 
2.98.0


