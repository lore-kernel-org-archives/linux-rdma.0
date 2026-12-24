Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798135418;
	b=bbR+/aews12Udbx2FFcT5J68PXbwVnQJlRJvNazPcICyHQ9k1xUeoq5utszUlqcOvpKN
	 UVGTWUjjl4iqNtAJXQlB5LP9WAusqhFAOKY8R222HQtyEdGtDNOUl+LIM/GvoaamNblVc
	 XRxh5K7YfQU9P0kNEPVz3mZvo6i3pdkK/tykVNIfHaLN67CXrCQb7yoXQ89qcDRk5GPJh
	 gIS6uQNun422kCVRCp7ABQN17jrqaA4WPRPEvLu6ALtXqmXatTdMSMau/XsRCkCp7QQcT
	 z9kodTKCFUkECP9cAy58MEusGB2Pa0sXDnxt5Fyrbe2Elbx+RGjPw0qI+uN3EL/FsLw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798135418;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=kxm1vMfkmd4Ihk+IQaXtG01b+wKVZEJ5CWXzUBJRgW0=;
	b=Kpmjkt4caKTfdZwDBwU+8+WlXKXkSX1Xc0fZLN+CTcokRlOSpLMdHrnFv8V3l2tUh5nB
	 HJ0E2VQwJ29aIe4aI7/4KE33nIm4QifZEvAvvEPawrUzbZWnRanM4RqiLjG9kNA2nzwyj
	 G9wm8w6mqaa4MKBzybqLN5qAK8IKIx11En/fMjJ73AcpmNzi1T5LINXTPy5Sa6fRxiNjb
	 9yK97m/sTJb9ttsqWd6r1Sp03FiWp5FEXw5gJy1Qu+5aMkjni22PXwwpyH8AV95X8ws38
	 nj18zCThFbJMgJJcvVBjNeMjx6peLFIJrYsz6g8vSJDDWDUSRDilRcztQGZCJwgLMPA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HnRdthZR;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C0B48606A337
	for <linux-rdma@vger.kernel.org>; Thu, 24 Dec 2026 18:03:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HnRdthZR
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798135418;
	b=bcAiBhAbaerGBkSYl/lNXyirum5Awgky6wkX8EnTatzLzXgbMvC72uSVpcGeru4f98ui
	 A+obYb+qhd58YqEK6JDuB6jwmfX8OgpVKsscgOFoKQUi3Fj9xYuYkyt55FVUVUqgfh/zh
	 7Wv5Chdl8aNqpCvEzMNnUsWIF8WOUWeuXgyQsqG6O+oQshd3BAID2QfIEIj6GlnP/P+pM
	 kMRD2Fdm1/wJP8ALfe227x54/Wi3Pu5Es34o5G+bGx77EAVsFBuODB1Y6QE1PYgNKc8Ig
	 0KfWwQSjFBJ/A34KrKB9hd0dYk5mnOnwuThUT4ASef6AObc7w1f0S2ObpinV4j6HfmA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798135418;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=kxm1vMfkmd4Ihk+IQaXtG01b+wKVZEJ5CWXzUBJRgW0=;
	b=ul9or17en/LUt1+YRkrDVSQjk9cZUcwkQf4GEV1obKMgFaOM+mmu6VLaKnML9zw3j2qy
	 YeatAitzN4wZx/dA7oMBzY1Tu43kNGoINmAz9oJ6cXDcQ4vFT/cTSdU7qpaN3609Ims5f
	 YGrf0VzRY4oMrH9885deoga3U0IF5rX7Vd3u+OSAe7we7L3rti4j1yydeRdxZ540HvfDI
	 U0pNdoj4+uLXsgLDMJwkVoiE0lroTUezqO2S3Qfdl6tRC0/SaKhG5Iku70Xj+DB8/G7Yi
	 YD7nR4NJYR/R+p40OTW5rhiZfT1rkmrwmpnV7c9i2qgbS2YYM6cny5OxuKDiLz4iJOA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 02CE71F000DC;
	Thu, 24 Dec 2026 18:03:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798135418;
	bh=kxm1vMfkmd4Ihk+IQaXtG01b+wKVZEJ5CWXzUBJRgW0=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=HnRdthZRAy+8ewsgZeLgDuIADAF1doAZb6ozt/fRGayFgJhvsvfauH2Ccfhcju9vf
	 b/qKl7+9GOz3s9zDrZKuwJ4Dgy313rz81SmBbQruUcb9NdWfAnmTh76aUJmFFtNH5B
	 nsgOLPhui4a1B3NC2wkdA075TtY8YQuDt1E0hLUKkyStdePY3C3AQ29ega/y0Anq2v
	 i1HK4PI2V94ohSj09Z9Zv72HcR/Z6ASLW08OVQaKuL6YTLWgpdhCt9fFiRDXp3zwIT
	 6stoiNDTUJUKbhQVuXlm7VoXjdcKaIUxPp/5cBxQRp23T4sLc8RcYi6yfcuO/XT3Sn
	 ivkKBfxr94I0A==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 8261057665;
	Thu, 24 Dec 2026 18:03:37 +0000 (UTC)
From: Vangelis Tasoulas via B4 Relay <devnull+vangelis.tasoulas.net@kernel.org>
Date: Thu, 24 Dec 2026 20:03:16 +0200
Subject: [PATCH v2 3/3] RDMA/rxe: Complete over-length SENDs with
 IB_WC_LOC_LEN_ERR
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
Message-Id: <20261224-b4-rxe-send-queue-errors-v2-3-1f7e227d54ba@tasoulas.net>
References: <20261224-b4-rxe-send-queue-errors-v2-0-1f7e227d54ba@tasoulas.net>
In-Reply-To: <20261224-b4-rxe-send-queue-errors-v2-0-1f7e227d54ba@tasoulas.net>
To: Zhu Yanjun <zyjzyj2000@gmail.com>, Jason Gunthorpe <jgg@ziepe.ca>, 
 Leon Romanovsky <leon@kernel.org>, Bob Pearson <rpearsonhpe@gmail.com>
Cc: linux-rdma@vger.kernel.org, Vangelis Tasoulas <vangelis@meta.com>, 
 Wei Lin Guay <wguay@meta.com>, Dag Moxnes <dagmoxnes@meta.com>, 
 Vangelis Tasoulas <vangelis@tasoulas.net>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=3101;
 i=vangelis@tasoulas.net; s=DFD13EC46ADDA93B67251F7316E6E1DB52D8B4AF;
 h=from:subject:message-id;
 bh=gvit/cR4ngKRRnrV8kgtuot8UGVoZhZo0PkM/UYRqG8=;
 b=owGbwMvMwMUo6mQVvnLGrUTG02pJDNm6ceU1/ILOf1WeHJR8VM3UIrBZtGXZm8W/XNaLnL7+S
 vCoTsTvTkZjFgZGLgZZMUWWmsZXO2cn2jGcePnjNswgViaQKQxcnAIwka8+7H9F8mUSNLvn2G+N
 sAs0FZfPWaLN2+L1UeSVKru5y1KO+Gv+8/qndC9cwKkU92yfVNzawkWtF5XTVYR2NN1u2b4uJ/b
 v72+pPdETJjk6bzf+ZmSu/POeoP2Vdj4mk/f1J65saNiXOinpR7/j2jTeXx7L5TuydQ1+aESZHu
 HkbvdaUn3lFb+hhrGTyb9FrucbT0h45Wsw7jWRfSS4Z8sXswBFbZO6QplqPen4XYaRZy2qso+0P
 u9ROjxLb2aJa/umgO3r0v+dsUzNSgtwnlT16ntN78yujcsnumcYCx6zX5LMualPaecD4x0/apW6
 Ahq/t13bGJa/Zr3w9DXpGy2b2q7fK3sqL8Dcs3LeuSABAA==
X-Developer-Key: i=vangelis@tasoulas.net; a=openpgp;
 fpr=DFD13EC46ADDA93B67251F7316E6E1DB52D8B4AF
X-Endpoint-Received: by B4 Relay for
 vangelis@tasoulas.net/DFD13EC46ADDA93B67251F7316E6E1DB52D8B4AF with
 auth_id=1991
X-Original-From: Vangelis Tasoulas <vangelis@tasoulas.net>
Reply-To: vangelis@tasoulas.net
Content-Transfer-Encoding: 7bit

From: Vangelis Tasoulas <vangelis@tasoulas.net>

A SEND whose data segments sum past the port's maximum message size
is a Local Length Error (IBTA spec 11.6.2, C10-93), and the work
request is to be completed with IB_WC_LOC_LEN_ERR. rxe_requester()
has no check for it: the WQE instead fails later, in the DMA copy,
when the length runs past the memory region, and the request path
stamps it IB_WC_LOC_QP_OP_ERR.

Check the WQE's length sum in rxe_requester(), after the fence
check, and complete it with IB_WC_LOC_LEN_ERR, placing the QP in
the error state so all other uncompleted WQEs flush. The check
applies to RC and UC QPs only (C10-93); UD messages past the
maximum are not an error (C10-93.1.1). Sum the SGE lengths in
64 bits rather than trusting the 32-bit dma.length of a
user-mapped WQE, and reject a dma.resid past that sum.

Signed-off-by: Vangelis Tasoulas <vangelis@tasoulas.net>

---
Changes in v2:
- Move the length check after rxe_wqe_is_fenced() (IBTA spec 10.8.3.3).
- Gate the length check on RC/UC (C10-93); UD is exempt (C10-93.1.1).
- Recompute the SGE sum in 64 bits instead of trusting dma.length
  (inline WQEs use dma.length; finish_packet() bounds their payload).
- Reject dma.resid past the SGE sum.

v1: https://lore.kernel.org/linux-rdma/20261219190033.1659786-4-vangelis@tasoulas.net/
---
 drivers/infiniband/sw/rxe/rxe_req.c | 31 +++++++++++++++++++++++++++++++
 1 file changed, 31 insertions(+)

diff --git a/drivers/infiniband/sw/rxe/rxe_req.c b/drivers/infiniband/sw/rxe/rxe_req.c
index add15708dc29..692718d590a2 100644
--- a/drivers/infiniband/sw/rxe/rxe_req.c
+++ b/drivers/infiniband/sw/rxe/rxe_req.c
@@ -717,6 +717,8 @@ int rxe_requester(struct rxe_qp *qp)
 	struct rxe_ah *ah;
 	struct rxe_av *av;
 	unsigned long flags;
+	u64 length_sum;
+	unsigned int i;
 
 	spin_lock_irqsave(&qp->state_lock, flags);
 	if (unlikely(!qp->valid)) {
@@ -787,6 +789,35 @@ int rxe_requester(struct rxe_qp *qp)
 		goto exit;
 	}
 
+	/* C10-93: an RC/UC message whose data segment lengths
+	 * sum past the port maximum is a Local Length Error
+	 * (11.6.2). UD is exempt (C10-93.1.1). Sum the SGE
+	 * lengths in 64 bits instead of trusting the derived,
+	 * 32-bit dma.length. Inline WQEs carry no SGEs, so
+	 * dma.length is the only total recorded; finish_packet()
+	 * bounds their payload by max_inline regardless.
+	 */
+	length_sum = 0;
+	if (wqe->wr.send_flags & IB_SEND_INLINE)
+		length_sum = wqe->dma.length;
+	else
+		for (i = 0; i < wqe->dma.num_sge; i++)
+			length_sum += wqe->dma.sge[i].length;
+
+	if (unlikely(wqe->dma.resid > length_sum)) {
+		rxe_dbg_qp(qp, "invalid dma.resid in send wqe\n");
+		wqe->status = IB_WC_LOC_QP_OP_ERR;
+		goto err;
+	}
+
+	if ((qp_type(qp) == IB_QPT_RC || qp_type(qp) == IB_QPT_UC) &&
+	    unlikely(length_sum > RXE_PORT_MAX_MSG_SZ)) {
+		rxe_dbg_qp(qp,
+			   "message length exceeds the port maximum (local length error)\n");
+		wqe->status = IB_WC_LOC_LEN_ERR;
+		goto err;
+	}
+
 	if (wqe->mask & WR_LOCAL_OP_MASK) {
 		err = rxe_do_local_ops(qp, wqe);
 		if (unlikely(err))

-- 
2.43.0


