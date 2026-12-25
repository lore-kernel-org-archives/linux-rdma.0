Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798220101;
	b=j5IFBGr7tMUJTQWzUi9y2NV/1KmTA6mlD2Y8vOdqf9x8fWOeyohGlHTtiDe5btnCuu0A
	 2DHbdnWZvvWBXvRVZ07CUQ4hFxFu6MJjgF4cdunUVAETnz58OQE+Kpx/7neim3IymyFwD
	 ljupcIjIfdJEfqzvX9T4x2HtfgiZHql5i/RKg5fpBHJXY/A5lV70b2Mhdyv1C8RJwMSmb
	 Jj8OzHLWVLVrblN0NzVVHOa/DUypWYoGmUloz65pIH98STpc8X4LlzsqVHFBxN1CJF1WE
	 VSS6O3h/NLLMuRdQRya31gHJ5O3Rhk5OHH5IvIiV1D1TeuGVXgU6snj0MAtesAtc0DA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798220101;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=i8k9T5cDGEZO9osv7Uesvr019XvidvX7q10Tt47ObVs=;
	b=Y40BQLJWUfMilQzWxSBwA1TkT12rXg3t97C3glBO1Ozs1Amr8ZsrnDSLF2nI1t+RNJzQ
	 Nqt4xS65L3aUkbqE1bmkpA71uFISGK+CrJXWjy8V6k5BALxk1o7/ugnMz29OS/KtyvY2R
	 kGklbElauuVYrJOxFQ+rpFSyQgQedmoD3XEcYFeHQCip5E2CB3/mHTk+jcVy0Fwou2JR1
	 zc6DLVGJP8j4vNTLaooOA38lypHRjzhlyb04nYBxi+HoSzy3oWmuyfmh+z47mkWRSU3uV
	 dscw1eBWjqTTa8neMK5Ku5NnYWQW5ub4UIcJzSp+d1ywsnpwRwUX/u366bNktmDHWMA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OXwDYRMO;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6FA33606A334;
	Fri, 25 Dec 2026 17:35:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OXwDYRMO
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798220101;
	b=0GVX8SLTWWSnPO7mEtvOzH1aITnJBBU6y7dxEHUGTMcfzlwvCcat5l0d3oXyQG1fB1Ju
	 rSYvw3UkTpelSZODjn4Qv8NAWW68I7ZPjCAAIvfRZjAaJBdfLpLrygWj79uZGlofyxXwZ
	 5cDymaePwaCXCBmhkx9NNYTZVQ/+NQzPxomUlAbet+RJkmP++z0/VtQRwjy8wSnJAmAK5
	 HEAqPrTLMhMJ7nGjeQX+Bo1y5c/Xi3bdyPiMNg0xMYisK1lz4Pr7of6f6GWNqQ7k2X4Cm
	 3hQVU2IrjtlcLm6vKF0eBRVNDOiTFP45T5B827lwd24jeAeddU7O32Ca7l45lSav9Pw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798220101;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=i8k9T5cDGEZO9osv7Uesvr019XvidvX7q10Tt47ObVs=;
	b=0baPDopfAnvKp4NUZECn7tLHz2gKtW4ITKV3+Dm9/0pCCSOt4j0n0mmle+Jlo141ptZA
	 ZTSaUTT4r8rgg70s3+5eFnlXJE7HH29OHYwrr+UCR2TJQxP3tmEhmPh+VWqblfxHjXKud
	 na4IZwiF4q2g9ueATX8d8tP4vbQ5dRxqQZzcqPIxr6R3O7NUGPxULvwf1hrvPtKyWZxIc
	 +G8vY/Vt74UaV3D1px6FDcHwC5gIBIeCclyMGcYRdKM/skG7cHkLw+c85urVJyzxK4STV
	 NMRSxOaegh0mcc0xYmNZVIfRYUkxZ4wVu3MQ0XvQxouKMNuzFVZzoWu/Sq/2rYUv2zg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id BC14A1F000DE;
	Fri, 25 Dec 2026 17:35:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798220101;
	bh=i8k9T5cDGEZO9osv7Uesvr019XvidvX7q10Tt47ObVs=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=OXwDYRMOBMnyqFxDtYbK/zbZSO+oA8bkWAD51KLxph4Hi/oWIoTyezTBn51iUAupz
	 gXn9bqqKmvtrOdmRscxp+3c9f0GlabiPGx3KEQ54aW8Ix2htcfM448H6SpZheYCIY7
	 0tWo/ZZ/zJFRHE6EFDyqaiMwH3gH1dTwkzX83e01wk65JtdTRM4RniH6Zui86ZqTSp
	 zX7+iBF2lJ+Yr85dUEYo/bsF/Udp/Rh6PCvdIHFl0xgjOUKLjWZtV2hbEvE3xINxR4
	 Eof7BjVKiffayWkGimtpAYgs6Yvqm/ufEfUYwhFBmlt8hnGdOxBjUdimXCKE2wFsGV
	 8LkZLFgFZA/zA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 44DB557A0F;
	Fri, 25 Dec 2026 17:35:00 +0000 (UTC)
From: James Sawyer via B4 Relay <devnull+james.jamessawyer.co.uk@kernel.org>
Date: Fri, 25 Dec 2026 17:34:59 +0000
Subject: [PATCH rdma-next v2 4/4] RDMA/siw: Flush outstanding work when
 closing the connection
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
Message-Id: <20261225-siw-reject-hdr-v2-4-f1aee2357498@jamessawyer.co.uk>
References: <20261225-siw-reject-hdr-v2-0-f1aee2357498@jamessawyer.co.uk>
In-Reply-To: <20261225-siw-reject-hdr-v2-0-f1aee2357498@jamessawyer.co.uk>
To: Bernard Metzler <bernard.metzler@linux.dev>, 
 Jason Gunthorpe <jgg@ziepe.ca>, Leon Romanovsky <leon@kernel.org>
Cc: Michael Bommarito <michael.bommarito@gmail.com>, 
 linux-rdma@vger.kernel.org, linux-kernel@vger.kernel.org, 
 stable@vger.kernel.org, James Sawyer <james@jamessawyer.co.uk>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798220098; l=1712;
 i=james@jamessawyer.co.uk; s=20261203; h=from:subject:message-id;
 bh=s04CK62N1N6mjuLm475ApgLJnczupqsuCpu89FerS5o=;
 b=k8bYTbZiDhLFoLsh1fLKBnPv0HnoJQQtNCEfRxLYUdUshBK/aQRlNZRCl5IO7hxLisjutpYdX
 68HfEhdh+cpBo8HW+b21s0iM7pCgB+Fy9ybIuPHKZZidomQOWV2CkBn
X-Developer-Key: i=james@jamessawyer.co.uk; a=ed25519;
 pk=97d0xHacZOmlJXs5Pj8Vv8mVWW2CBNhqBLMVT3VQjis=
X-Endpoint-Received: by B4 Relay for james@jamessawyer.co.uk/20261203 with
 auth_id=1733
X-Original-From: James Sawyer <james@jamessawyer.co.uk>
Reply-To: james@jamessawyer.co.uk
Content-Transfer-Encoding: 7bit

From: James Sawyer <james@jamessawyer.co.uk>

On the move from RTS to CLOSING, siw_qp_nextstate_from_rts() should go
to ERROR and flush if the SQ or the ORQ is not empty, as its comment
says. It only checks the current TX WQE. That is idle again once a READ
Request is sent, so READs waiting for a response are not completed until
the consumer moves the QP to ERROR.

nvmet-rdma waits for its READs in nvmet_sq_destroy() before it calls
ib_drain_qp(), so its release worker waits forever if it disconnects
with a READ outstanding.

Check the SQ and the ORQ too.

With a peer that fails one READ while a second one is outstanding, 4 of
18 connections left a stuck worker with only the previous patches, and
none of 19 with this one too.

This issue was found and the fix written with AI assistance (Claude).

Fixes: f29dd55b0236 ("rdma/siw: queue pair methods")
Cc: stable@vger.kernel.org
Signed-off-by: James Sawyer <james@jamessawyer.co.uk>
---
 drivers/infiniband/sw/siw/siw_qp.c | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/drivers/infiniband/sw/siw/siw_qp.c b/drivers/infiniband/sw/siw/siw_qp.c
index 31e7a6b4dd03..65815f8d2942 100644
--- a/drivers/infiniband/sw/siw/siw_qp.c
+++ b/drivers/infiniband/sw/siw/siw_qp.c
@@ -686,7 +686,9 @@ static int siw_qp_nextstate_from_rts(struct siw_qp *qp,
 		 * and wait for the socket state change upcall to
 		 * come back closed.
 		 */
-		if (tx_wqe(qp)->wr_status == SIW_WR_IDLE) {
+		if (tx_wqe(qp)->wr_status == SIW_WR_IDLE &&
+		    (!qp->attrs.sq_size || siw_sq_empty(qp)) &&
+		    (!qp->attrs.orq_size || siw_orq_empty(qp))) {
 			qp->attrs.state = SIW_QP_STATE_CLOSING;
 		} else {
 			qp->attrs.state = SIW_QP_STATE_ERROR;

-- 
2.98.0


