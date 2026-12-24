Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798116638;
	b=r4cBpVamcnEbV+NVKINgx1qB77TcnGAVsg7HrXU016pmQvJ4yyVdzSKXb8QAwN+FfSG4
	 zE48LD6o6qVQAklp2+omqjG8wdf7wHLmrTgUbYF/Qj8Azq/0AGYjF9taZk7OtBN0Pcss0
	 h1mvv1MoDLhXg+agc0KWMbWwvWisv2MkoqR8FCCCUqMjyO2Wy3id9TtOqf/Ota5Q+1itl
	 JXnjbKI69IFCnI5/HRjZsjL3I96wGwIJSxBg4OKPsccH98gRXp3EZhze7lu6Nt0Viw4eb
	 97zSZoXF3vzSHnuL0TtecHJ9te3DzC1NJ65H8ft0lzSSc11kSIes0cFXTZg4yx3GsXA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798116638;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=GhztGYbLd9XuRoTtKDtDENlofIUbvkWsK3AnOLBjGac=;
	b=UkDSyxYUjYlg7kwJIszy0cLBpaAPZs8xkIInhdXPZ4dIk3dIfkq3oC58UA3CJCdh+pAI
	 SBD20dUmcZSxfCdLwCfDN08qZb5GmfhPK4UNoyoSJpjHO1UBYgQTvfEkXNLd6dTdmhiqY
	 7DeQVbImsygNHdj8jvtE1Vp0IWalO1gc+5ClZSUAV9oD6QrQ3xVMrcJMi007jjCZdhZXK
	 jM9GBx6e84sERsAzva+whI2Nx39RLOVpGTIMzK0GSYy23qFhFnPQ2v+byN/0Vv4CuLim5
	 81D9rAY37o9zl2hRzHL7qL+m1g3PyxU9L0gsdmj5MQGDFtFASO4cILWrhfm61PS3HHQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=V6k11mN8;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1E614606A32A;
	Thu, 24 Dec 2026 12:50:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=V6k11mN8
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798116637;
	b=2g9CJOry/br84rfKoZEXJXkHhD1pdFDVUFuIY7zw5cqP3VXjfJUD7V8WTVkQ7ThadsZ0
	 ZaHCrk5LwwZs7ifaanCsb+PTFZ75GL++UlQD45Vns6JaCI89FO5HbB8Q86+X8OBHp8X5e
	 UTzKSS48hMaCBFvW6OjXzt98/J3ub7YN4dJbu66dZpaRGO3tXf7QXT8MidI/PvkgetXfN
	 CXg3pc/rc49xLuXJQVoRl7v8eybCheA2bCpbZ2u28NtXl8KP/Z67ywwUVHlXmjV/2Ivk7
	 cwRqzfUqA6of60hl9V2V32IBUV7yX207i/SVajlJ3glvWw6Qgd1JnuL6CnPQaHoAJWw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798116637;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=GhztGYbLd9XuRoTtKDtDENlofIUbvkWsK3AnOLBjGac=;
	b=ekvSGlu8jOqLJNM00NEErb4zgHyhZbKYV3GRdf1mxNd5jrdkjFCMHeIbOuPOqD0kvW4P
	 cfXPK9S8aCKVFnyMSzV2gUVnevZUsHKRFC3xOhu4BQhjenflpdgQhyqSLwND2fRjC+lcL
	 ioVcLvaozrPAIqtOPnOkJvnFaa775K8RKgf8+YHzZULgijJA7Rviz5OXddfMUSBs/O4XZ
	 STUu6Y9YBSbrylw4+etqr0S0SCBTqZmqR/XqJSUUkpwdQe5W038oGIsVd0uCGy83hCfau
	 EvEPwj+eshrvWQdj2ir4EITyf2jFlgoP+zFCg6mg29ngiXVSol3y90eUktd/roCPqWg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 250941F000DA;
	Thu, 24 Dec 2026 12:50:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798116637;
	bh=GhztGYbLd9XuRoTtKDtDENlofIUbvkWsK3AnOLBjGac=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=V6k11mN8oGE94yI3EzlyLHE0SXWlwHz6L4G0X0rV+SAKF31YRRrHTjUW8oaB+vlwL
	 fQStsViXsjTTbgKpI8wnpgcJHDEn0+BheHmtaHHVJcsxfXJvAkmSE/1Gb6QMVIIL8J
	 c3tGM8RecQPlu/HCAVuUhOwL/R8crPbUpIQgpoX7XmkDQmhQ3cFyPyeg2s9pN3CiVU
	 muyQDfP+tmhJ9T9wObqdco/7Mj+7fIFupUurdwt6psv+gSt0FXsa0D2MjCmC6X0yDw
	 htnLRXYv81T1O+EVqe3S20LHpji6VW0TXXLwv/40Zvz7GQMpIVDCZUbNyGlQmDpfOj
	 sp6WPfRgxABDg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id A064857531;
	Thu, 24 Dec 2026 12:50:36 +0000 (UTC)
From: James Sawyer via B4 Relay <devnull+james.jamessawyer.co.uk@kernel.org>
Date: Thu, 24 Dec 2026 12:50:31 +0000
Subject: [PATCH rdma-next 1/2] RDMA/siw: Complete the interrupted message,
 not the rejected header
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
Message-Id: <20261224-siw-reject-hdr-v1-1-98df58bda6af@jamessawyer.co.uk>
References: <20261224-siw-reject-hdr-v1-0-98df58bda6af@jamessawyer.co.uk>
In-Reply-To: <20261224-siw-reject-hdr-v1-0-98df58bda6af@jamessawyer.co.uk>
To: Bernard Metzler <bernard.metzler@linux.dev>, 
 Jason Gunthorpe <jgg@ziepe.ca>, Leon Romanovsky <leon@kernel.org>
Cc: Michael Bommarito <michael.bommarito@gmail.com>, 
 linux-rdma@vger.kernel.org, linux-kernel@vger.kernel.org, 
 stable@vger.kernel.org, James Sawyer <james@jamessawyer.co.uk>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798116635; l=2797;
 i=james@jamessawyer.co.uk; s=20261203; h=from:subject:message-id;
 bh=5BZcWFPxHzE+D6x/a7l54wzu/sJnPoT15pgvTaImyl8=;
 b=DNr/YkBsowjK6Vsa0O44p4/nFwBHW5CGCCLujwfNcpSsXsRu33ix4ubQgtlqQZ1gIA4FaDPHY
 FYmwP73jsOPBaiCDEDFR+PQCFfOEcZ4LVIRlL0/0WqoAQAvtIQPS7h2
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


