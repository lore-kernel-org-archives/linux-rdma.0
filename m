Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798119134;
	b=z80vA7U9y7NqU+Y1zZlBCGWyozG/7UF/q0m7UkjAUCTQiLNfwfivTW6xpz32MNp3z2Pz
	 Gw1pihHsVt0ment3UgIm93adV/OcylqFPO45Ncug+q4Vi/W0XsakQzRxIqnOFJ/kIGk0n
	 c2g1KU+ZgedyaHSP2MqA7mI1lCxcf+VB2u0gVhySgie3sVlc+0fdIGjVpABnpGGV2izsj
	 3rJzUmDu6kPIyUAtR0HvCnP3je4ynhZOmRIn1iiyR3jiVlRKjF5ld805R/yBFGtdFsw5w
	 X5uvQfjDsb2UwRhXW289hzIuFT5yR5zZjZtQv99FJ82OrFh3Sl6MOVSHZHZJzosdTHw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798119134;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=5IcpdFVq8TTFr48QzgFVa4T4f0sNPWZRlrbKUrk70wY=;
	b=vs4I2Av5SHM5LAOdL5g8WKiuIpXa0z1IaKrXvo0egdhhSUCb7Y7mZjPiORC3UL4DOLKL
	 I/VylmBRwQfJByx7Qk+gnXyLfmzd5BPGbEec63rZUzF8xcnQDqyr7k0OK/co7laIxQaFN
	 9OjIWQ9fvjCVTal5LsVsEaugiAKzUsmbhjb05bQFEV0641H4Jw8SJzpTZ6wWXXojAo4Nm
	 /TtxejEcQ1VI92tYax5kKa5Z/zap5yA7WksIjDaMn5wd7hKuPT6puUqoYaDP5M9jMei+i
	 DGf1rVVvKDLskHpP78ATGM0zxRl9ewKYzHMOdq9AlOrRMySmuge2oBpfO/r7l0wdPXg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=j5MG43K7;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6B4AE606A324;
	Thu, 24 Dec 2026 13:32:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=j5MG43K7
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798119134;
	b=ZYpmN2IKypYVVcPT4Ie/udzncMVPx04ERv/4Z7EeGrhKXR3gAfPLCkrpGOz2XFjTu0YT
	 YEBjZ6XFWqBNq6tRHG8SfcInnrLUAtma9pGuN+pCo74ClC1khUnvPK+kiRhIU7TT5AR8j
	 EoWtFHnwN3upDwAjLNxJ7zRVnizsrqumvxI00TWk4IYLFRB603jOJytfDXa2TxvJFkcFo
	 qu7TivruJi7eiqe0GX/YCKtCVuBcJayeNh8zkrZAFKVxATjFDilPQc4oRodPYIuwnNCkR
	 LnD+ISIyRanK+8v9anGJgQmuK1L9mRxT/DeooZh8Nj5VKvgJfSs0nfRmJFoVrMODUlA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798119134;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=5IcpdFVq8TTFr48QzgFVa4T4f0sNPWZRlrbKUrk70wY=;
	b=Ll1jQN1Su6ln1MCuhFULsv0y9AUdNdfCcPs323hi4li4T/L5+H/6oPLe2hvKArPu6VuU
	 H+F802HNwv8UAAKKXsdHCk0HqeHGomtBtEBl8u3X45z0Luk1wYo9BihftKUBB9CRVFTN6
	 OCGJnsoHQMnLXZ1K4f2itOKINZVchKeMfXM93OcRYXDxhoi9vChsPCIbqkTaNMtSRNE5P
	 QeoTdueo8ne4Dq5VlroIvFZgAA7sYGp/MdpuFkuxsV9QNhQpVcaaZvO2mA3KPmh/S0ntE
	 Gb1zq1MzF85Vt9Am5gZyjdbhrT7xHmiDZ7dBZnSIZZETOQRIwJJNgaQLKvuZaDedueQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id C74C91F000DA;
	Thu, 24 Dec 2026 13:32:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798119134;
	bh=5IcpdFVq8TTFr48QzgFVa4T4f0sNPWZRlrbKUrk70wY=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=j5MG43K79QJBUXfx+6ytPdzIONsWMeYQVl6SnkWGO+NbQIHIc+RXRMZeAfUWuHqqt
	 UJ+s4P511ajLiDMlHOpclIPqf1j5SYZsG4dfJxCGsBbLKSCrcg8MPo1gTeu+gwVcwp
	 3OWvQSfKdoAQDWvPGWy3pzxyndA6iFYxqrxmK+xc0dbJDGXqzXN4Gmyy9R2LMgYrhr
	 GyL6ApQEV00rpu9U1SLN7fQC4CC5p727laX9jfIa8KVOJeXAcQuu4BRZ14ihdURL6j
	 u87TmbQ9UI43LEUJwnIR0gISX3a3gX+cfkjkKeU1QiUlTHqnT+/XR94G1h2YxXkwz+
	 5uuaxeZWN/fSA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 4FA4A57560;
	Thu, 24 Dec 2026 13:32:13 +0000 (UTC)
From: James Sawyer via B4 Relay <devnull+james.jamessawyer.co.uk@kernel.org>
Date: Thu, 24 Dec 2026 13:32:10 +0000
Subject: [PATCH rdma-next 1/2] RDMA/siw: Advance the ORQ when a READ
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
Message-Id: <20261224-siw-flush-reads-v1-1-b850c41c4194@jamessawyer.co.uk>
References: <20261224-siw-flush-reads-v1-0-b850c41c4194@jamessawyer.co.uk>
In-Reply-To: <20261224-siw-flush-reads-v1-0-b850c41c4194@jamessawyer.co.uk>
To: Bernard Metzler <bernard.metzler@linux.dev>, 
 Jason Gunthorpe <jgg@ziepe.ca>, Leon Romanovsky <leon@kernel.org>
Cc: linux-rdma@vger.kernel.org, linux-kernel@vger.kernel.org, 
 stable@vger.kernel.org, James Sawyer <james@jamessawyer.co.uk>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798119132; l=1794;
 i=james@jamessawyer.co.uk; s=20261203; h=from:subject:message-id;
 bh=hS7K51uhXHkRyOxx8fCCCTTSgB2SoWFypE/EiLi0UAk=;
 b=Ocogx73GANQsTWz0DeS3V6EPdHim/da0ZeSxgESQSNfTNrVae/ACLnPfp+667twBo1+7i0Gw6
 juvXCwVdNWrCtwhN+wOEZRbxSafo3tKoTDpvndp99F6yhnvQj+J/yWS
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

This issue was found and the fix written with AI assistance (Claude).

Fixes: 8b6a361b8c48 ("rdma/siw: receive path")
Cc: stable@vger.kernel.org
Signed-off-by: James Sawyer <james@jamessawyer.co.uk>
---
 drivers/infiniband/sw/siw/siw_qp_rx.c | 8 +++++++-
 1 file changed, 7 insertions(+), 1 deletion(-)

diff --git a/drivers/infiniband/sw/siw/siw_qp_rx.c b/drivers/infiniband/sw/siw/siw_qp_rx.c
index 92110132ee56..2df74be69ddd 100644
--- a/drivers/infiniband/sw/siw/siw_qp_rx.c
+++ b/drivers/infiniband/sw/siw/siw_qp_rx.c
@@ -1319,8 +1319,14 @@ static int siw_rdmap_complete(struct siw_qp *qp, int error)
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


