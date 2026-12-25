Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798220101;
	b=KnbkMmrDpIJIcD3f+2Or4nm2+8xryo0w1c6l3gXusQqxZNoyh1kUjlSQ6pkvFyAKXywU
	 72z9AYMsegnCDD26lEKAmjiJdprQnkiWxD/wWUPU0uVB3Hj0GuDjs39XPRY6PbyTa9hcH
	 c+YZtBLW7OQL8fnzT6+i4xptkTQzV4cEY4+MwJN8Hemj0cfppgvGVeFMEJBcca8ZCkIVn
	 TqVZxnHhgx+E6kpRcJmsrYjFC6IFSHq2hUc8Sjgu6K9Oc5aKwC2ZjtnZXRKuzdfvmVDMv
	 Na7CCHw/I4vQjJejw4hvjKRhfd1O9C4UrHg2DoKjJ9MyxIFUTiN6sGl7SGBbnRP5hlw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798220101;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=GhztGYbLd9XuRoTtKDtDENlofIUbvkWsK3AnOLBjGac=;
	b=QWE7dd4ejopldr2TNvQfqn+iyr4XoJ8zjN7CVJ7H3Ict8ZecIADFxK8GHhDXQdZOIfSF
	 s0yrZYMnivyLlb77ItX1++fEPrd9adnUHnHmMApFGvEHqVCWnTHAJYPaa55+Hq7pKI+qx
	 u1+iVQxIY8GcBRyd69fA5LNT/FllIuXk8ycw6/w4uzUuYXXdK2a5RAkpzXfOGF4StigPS
	 iTmBlIXjEpZlF7z+un7UPXEklxREq4UAAPZjlYKf0P8fJ3kfK0qq1skr5xlm9Ec+JVQSh
	 fUNNcUbPGhdsydwNI4/vBGxk/QvepSUQZIdbjl1r3/b/dJw1Fl7YWqc3qzqPVTnCvdQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bd9n24oT;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F34C7606A31F;
	Fri, 25 Dec 2026 17:35:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bd9n24oT
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798220100;
	b=Uko1pYGr50SVKEL6hX3qijvT8jOTJDM5HpIeF6jOYquz/Ca/JLDvZf7yE+d+lO5y2h/A
	 3iIepwr4uWVB0o4fHBfPB9nQFY3nBEasL9SqQZyMbCF5OdaVX9+St91GlynAS+/4nIDLn
	 ztQG1WdWrwxss8v/6X7hjH4Cuz5n+ZpZtZT0hiu+Jlq0qPjGpUAI/sJyejS2qcizmYIwz
	 Ii5e9I4cwgOtvJwra4//t29lxqz50UU6NMXcyEZ6dMeP+R3sFVTR/eM8voOvrVjtnSEe8
	 k0GimGVEHl+JKIm1FF8CUDE7smXJ/tZYi6qppMuYU03ETtPdTnaavLL4OJ+KodHKJew==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798220100;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=GhztGYbLd9XuRoTtKDtDENlofIUbvkWsK3AnOLBjGac=;
	b=s3UX3Ppws7gwU/6fkdUAEwCQpyblO3F+H2MZV11fpkwxmnri3SuRqmZvqdBVd7Ww97qN
	 ISuUH9s0AFzUDE/qor28wHNiX8Vwd3mMs554VcFpHy8gBswpr0RxUkL2h2OefebHcgB3G
	 4suJ1NI/GTT9yIs8GHhAyAJt1GflpfMfN3yxLslrpiu33UH5W7AW/xlAepVt7mhDQXWZ3
	 U64vT712qmu3d8jGgYZU1qwN0KJ/I180N2rEEmb2GJQ8cfQfXRCxP5O5E3/Sc/RL9ErMH
	 +McH2Bo/lcGMPdW5aG0CWpsFf0Md0+fw9YxGOd5FwqkE206SW2Vel44M7Otakzl5JpQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id DE0241F000DA;
	Fri, 25 Dec 2026 17:34:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798220100;
	bh=GhztGYbLd9XuRoTtKDtDENlofIUbvkWsK3AnOLBjGac=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=bd9n24oT04An6v3LFDAPiftK0v7wsSh6QIE2h/u7BIyDYEn13k+BorLGLSOkzcazq
	 7cyU5rrax7ZJkvzFc0Wksav6y5BqzrfaQF4SdjZX/psoTFy8op2tgGWRFtfTjk9HP5
	 9v10SSZmrgkj7hNObZt8e9YmWrrFApXzQYIHHhmN0CPSrZHA0lwOWQY/y8WMS0Hdnl
	 Z8d7MGoyi7XkDcplmKaZj0sLqgNlAtlI4rQCyuVKwFvinRPMZW9qTcm5/hzMzhYfTq
	 gYHnLmGfMqccBTUPdCU44cWYT7ij7FlKpsfRWyC0Y6oyM+aLjB0zeOJpIoQsPrSa6w
	 iVSkWob0aAo8A==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 694E9579D8;
	Fri, 25 Dec 2026 17:34:59 +0000 (UTC)
From: James Sawyer via B4 Relay <devnull+james.jamessawyer.co.uk@kernel.org>
Date: Fri, 25 Dec 2026 17:34:56 +0000
Subject: [PATCH rdma-next v2 1/4] RDMA/siw: Complete the interrupted
 message, not the rejected header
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
Message-Id: <20261225-siw-reject-hdr-v2-1-f1aee2357498@jamessawyer.co.uk>
References: <20261225-siw-reject-hdr-v2-0-f1aee2357498@jamessawyer.co.uk>
In-Reply-To: <20261225-siw-reject-hdr-v2-0-f1aee2357498@jamessawyer.co.uk>
To: Bernard Metzler <bernard.metzler@linux.dev>, 
 Jason Gunthorpe <jgg@ziepe.ca>, Leon Romanovsky <leon@kernel.org>
Cc: Michael Bommarito <michael.bommarito@gmail.com>, 
 linux-rdma@vger.kernel.org, linux-kernel@vger.kernel.org, 
 stable@vger.kernel.org, James Sawyer <james@jamessawyer.co.uk>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798220098; l=2797;
 i=james@jamessawyer.co.uk; s=20261203; h=from:subject:message-id;
 bh=5BZcWFPxHzE+D6x/a7l54wzu/sJnPoT15pgvTaImyl8=;
 b=0YDbe2EfAKVSiie6i+6TkjmsLUpCN8Ijxkmso55z9AE63FNmKAMN39TbaM3wsPZJwyoPMEbG5
 Wo3pNv52ksZBdzOnw5TnpnNcgD3vSfmAKvDqPzUsH/I/bvJn7RqHOlX
X-Developer-Key: i=james@jamessawyer.co.uk; a=ed25519;
 pk=97d0xHacZOmlJXs5Pj8Vv8mVWW2CBNhqBLMVT3VQjis=
X-Endpoint-Received: by B4 Relay for james@jamessawyer.co.uk/20261203 with
 auth_id=1733
X-Original-From: James Sawyer <james@jamessawyer.co.uk>
Reply-To: james@jamessawyer.co.uk
Content-Transfer-Encoding: 7bit

From: James Sawyer <james@jamessawyer.co.uk>

When siw_get_hdr() rejects a header while a message with more DDP
segments is unfinished, siw_tcp_rx_data() calls siw_rdmap_complete() to
complete that message in error. siw_rdmap_complete() takes the WQE from
qp->rx_fpdu, which still belongs to the unfinished message, but the
opcode from srx->hdr, which already holds the rejected header.

A peer can answer an RDMA READ with a first segment without the LAST
flag, then send a header with opcode SEND and a bad DDP version. The
READ is then completed through siw_rqe_complete() and its ORQ entry
stays valid, so siw_sq_flush() completes the same READ again.

With nvmet-rdma, nvmet_rdma_read_data_done() then runs twice for one
request. The Connect command data is fetched with a READ, so the peer
does not need to be an allowed host:

  WARNING: drivers/nvme/target/rdma.c:766 at nvmet_rdma_read_data_done+0xc3/0x2a0
  BUG: KASAN: slab-use-after-free in rdma_rw_ctx_destroy+0x93/0x160
  BUG: KASAN: double-free in rdma_rw_ctx_destroy+0xf5/0x160

Use srx->rdmap_op, which is only set together with qp->rx_fpdu.

The READ is now left to the ORQ flush if the header is rejected after
its first segment. Drop the reference to the sink memory in that case,
since nothing else does.

Tested with a raw iWARP peer and nvmet-rdma under KASAN: the reports are
gone and complete READs still work.

This issue was found and the fix written with AI assistance (Claude).

Fixes: 8b6a361b8c48 ("rdma/siw: receive path")
Cc: stable@vger.kernel.org
Signed-off-by: James Sawyer <james@jamessawyer.co.uk>
---
 drivers/infiniband/sw/siw/siw_qp_rx.c | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/drivers/infiniband/sw/siw/siw_qp_rx.c b/drivers/infiniband/sw/siw/siw_qp_rx.c
index 92110132ee56..d4a680322471 100644
--- a/drivers/infiniband/sw/siw/siw_qp_rx.c
+++ b/drivers/infiniband/sw/siw/siw_qp_rx.c
@@ -1233,7 +1233,8 @@ static int siw_rdmap_complete(struct siw_qp *qp, int error)
 	struct siw_rx_stream *srx = &qp->rx_stream;
 	struct siw_wqe *wqe = rx_wqe(qp->rx_fpdu);
 	enum siw_wc_status wc_status = wqe->wc_status;
-	u8 opcode = __rdmap_get_opcode(&srx->hdr.ctrl);
+	/* srx->hdr may already hold a rejected header of the next message */
+	u8 opcode = srx->rdmap_op;
 	int rv = 0;
 
 	switch (opcode) {
@@ -1284,9 +1285,11 @@ static int siw_rdmap_complete(struct siw_qp *qp, int error)
 
 		if (error != 0) {
 			if ((srx->state == SIW_GET_HDR &&
-			     qp->rx_fpdu->first_ddp_seg) || error == -ENODATA)
+			     qp->rx_fpdu->first_ddp_seg) || error == -ENODATA) {
 				/* possible RREQ in ORQ left untouched */
+				siw_wqe_put_mem(wqe, SIW_OP_READ);
 				break;
+			}
 
 			if (wc_status == SIW_WC_SUCCESS)
 				wc_status = SIW_WC_GENERAL_ERR;

-- 
2.98.0


