Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798119134;
	b=o65wBhHS7vodf2OYnkspXoq4++mJVNbYBm+KjGgpsUSSBrDAUzGfT+tIMDkQT9P+0Lkx
	 V4Efp+Y7Uf7pBBDzPa4WLV8IoFYOLUPyiCYnUwpR46ry0BflwyP8Sf17K9Fh7vsbMQ8YP
	 UkFo1JNjX5hGSzNqOx4fWW8cUIPmKwvZHAdY/DNX3ly+EwChIeVm3Pm2AKzPX/Iu0wY3M
	 FURo+aORNnHdXJbQucdRVqA3joBk5WMkCvhqLSdd98EH5aI3Cqp5zCUZN5ea4ShKPEbqU
	 Js7EF8aiHnOosl310hEW5vHL/Q2g6JIPHPpmiiHStbi3LTpAVWkVTtyeKRFStRrfdUQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798119134;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=+Yh6hFxAsoTgxxfUr2+h4F2AEiah1QT3xUyer6oJruI=;
	b=gasx/NOcvuumwE5A2kY/iFoz9UgFFGBT50WleagNYk1Z/8C0/PSHQ4cu1VvzbBWoevnh
	 4fGXr8jxllrsyeDCrxROjuPhWstXT1UQoevd+lnP9vSgEDXtqNSlhyKVgtFDWb8aq6Aa8
	 1mO6dCVMdRCz5FK+ckulGc41DYbftJM2GZz8wIXO8aNCvNcAF0mo/D8NK8Sh+zC5LAMXQ
	 3iffJKEk+u16BRFEbKmYPZU9v8rb9edNSr/RNPXx5Kj+Y0WJ779gFS7VmhckiB9uhl1kK
	 9lSFksIjg3WUP/Q/8Xnfg7pxsczU7eadqrXpihlcyYfmlAeeGMF3TxfiEnrJdMgno5w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=a8gGcZAq;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A4D2E606A334;
	Thu, 24 Dec 2026 13:32:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=a8gGcZAq
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798119134;
	b=lMK9LVmQjlMJ4R883sgTcW83jdiCJj2dozYFeZ2eekdnM/kn+ZxyFZA4C6xh3OYO2RRe
	 M5UeuJWgQCyW0rdNIDk3zd6ZwJolLeLCOWaVujLAJwgR6VfzyR+PWtmrR9XV4XVUPfnuo
	 /Qz9GXdKThzSpWjCTukzqNQfonAKEKl1aryj9YB5D2ekgO6erKW7xpoqkMjsitMVtNc6w
	 l8MKfon/QiFHvAHsY78MA5oIiKPSbqxUMg009MmbpjP7zQvmH6lu6GjyB1c/xts7TGlbs
	 H3y1NhgQY3dx9dPt/yN5cJ8SntzXxCJSEJqqyHGDZbaDpbudiXsCIoHxgO9D5Ip9ggg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798119134;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=+Yh6hFxAsoTgxxfUr2+h4F2AEiah1QT3xUyer6oJruI=;
	b=Bs/qA5vU6WCLa9n2HT9djvGqWK7Ab8J7ROsOfS+9ckq+8LVxCX+0UfcdQ3JgEqi6sUAT
	 hGJKZ0KTwx/P0x63AVZN1uYFk+kPMOJH+VQ8aIq5BugGH5/ZBXW+8DhSHEiQpWIy3mErN
	 S557XwHyU8l0O3WMSCQOVpFFJHFkujovGTYbdtSzwCGSYkeUDkdgyeU78HdJqYonSYFVe
	 sa0I4yPaEhYpbrSv5v5UVqeLT7dP6VKFrhe2CU98j2tB8tm4LOFkVw81jcywuM27Lr1Ao
	 5QBa+qIhLx6Puc8eYowT+MxDbsSe2w/4VZUHpKTR7XnDwrvv6je2//AQX7+4JoKimOA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 109501F000DC;
	Thu, 24 Dec 2026 13:32:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798119134;
	bh=+Yh6hFxAsoTgxxfUr2+h4F2AEiah1QT3xUyer6oJruI=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=a8gGcZAqKZFntBQmBINkexTo9s7e2rNwNiw1dIoTTfoiMfp788uT2jD9bsHN2/TuI
	 6w7Fbw4sMp3FALAZRbxHITZG5Z1BU8Acwpkn0x5QG6PUOD5Zkg5vg78isBDCzckmL3
	 J9ojhzcwayiqCPGraMWVqfcPG1Wfmq2mgMmcsmDb0vwFCrgdtCDMvi0I57QwW+tTJx
	 bdPuEcikm/rF8gmgs7LggKR9bTXUlbjDj7RYlKTooSwRtWEqjJDrUxIwaOo5U8N3RG
	 iuAfjKJocmJZ3j3SYiPkVIXXqrRo3NXhP3SOwoLYU3tD5aO0tfuyeOkdbJp+nnjPGv
	 izDO4TZ3vzc1g==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 90F145757D;
	Thu, 24 Dec 2026 13:32:13 +0000 (UTC)
From: James Sawyer via B4 Relay <devnull+james.jamessawyer.co.uk@kernel.org>
Date: Thu, 24 Dec 2026 13:32:11 +0000
Subject: [PATCH rdma-next 2/2] RDMA/siw: Flush outstanding work when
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
Message-Id: <20261224-siw-flush-reads-v1-2-b850c41c4194@jamessawyer.co.uk>
References: <20261224-siw-flush-reads-v1-0-b850c41c4194@jamessawyer.co.uk>
In-Reply-To: <20261224-siw-flush-reads-v1-0-b850c41c4194@jamessawyer.co.uk>
To: Bernard Metzler <bernard.metzler@linux.dev>, 
 Jason Gunthorpe <jgg@ziepe.ca>, Leon Romanovsky <leon@kernel.org>
Cc: linux-rdma@vger.kernel.org, linux-kernel@vger.kernel.org, 
 stable@vger.kernel.org, James Sawyer <james@jamessawyer.co.uk>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798119132; l=1702;
 i=james@jamessawyer.co.uk; s=20261203; h=from:subject:message-id;
 bh=lvRw0m2U5wGyde/yK3KFQb21Yp7NvpRf2R52U5ntR6U=;
 b=1FO7XeBlA6HX3yHEKfGv6EsA5wZ8JUvWurNn1EAuQ/k5lm3oUNpm52iigt9hpzjXeh8KsyLE5
 9vZQQ92eGQ8DRIYj3BqnGsqfY+8TbBg4MATH9Dvgj5+bLmXUi+ptjgZ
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

With a peer that fails one READ while a second one is outstanding, 8 of
20 connections left a stuck worker with only the previous patch, and
none of 20 with both.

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


