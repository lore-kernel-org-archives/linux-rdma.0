Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797044308;
	b=1FbYq3dg858QDVS6kUv6wnexSpEvdbYrJTaDpMvJXc+ev4/V4BToRF5o/MJppBbZVbcx
	 lEXJpnFe+PJ7O80JFryWhESP9arG5EK8whA9rAVW2KpV3ypV3P3KzOiVdMKqUD6VQ0kwd
	 4FEDcXOY+OPofMXVXM3Uwli14BPzFbRnhBMnroUyuRLx8zvHzExRUm57bW42ZRD8Auwoc
	 6ntIYNJflcHy+y4vgc6DE13tGG4EluZgCExT9OAmRoQSW1ndt53zl+h/+2X7NqqNTRCnS
	 1YZ2CTHZ/GNw5gzcc8S/60zXvVNMWz28eE1opjiEtKJZwRuMtXFbxvDjxojPsqBMCfg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797044308;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=aOTjK2By+Lph/6tuVXkGeCM+mGGN8+x7cr0oSoLFUtc=;
	b=3Tgs20lUqSBlbQPQqx5AHZ0x7Zi38lhf1UCwoBEwkY7PrhOqQAraF9QXf00WfbTB6xTy
	 890UYMplDZkd4kuohCdxiKfvRSMonVFL0jcWwd25rb33fHFbnF575L2vdA6J7yjqY0ETd
	 qw1GRuc0LqMc2zdR26aMJJ7OrKErrBe05XK9v+Dq6OJ6WxREoXIuVClxjv9gxHydpw9DF
	 1yBoWjVhWj1qDBrsGOVf4OGhh59nLOFwGJ4Ejq09aC4rGjuXOzVarNaXOJUpl4/NNMVGi
	 aH5KYbOd9hIDsOFYd6/9M5YkE50jpUDrojsRVOxAQ0gP/IM4UAxDg7/ZYTMOB+wLtpQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Z8gZiBHI;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 76CED606A31D;
	Sat, 12 Dec 2026 02:58:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Z8gZiBHI
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797044308;
	b=qRTRYQd4Dt1WZvREgttyJIfB7Wy/GSXyLVrwAJ7kfdm6NVIuD8L5XFBY3ryL6PTe1Q1z
	 /cGzQLYi50FOU8n8LsW4gAtl7SiXBP4hvQkZ43Z8rbW0Ny+WA7PiNRkChEbWj1GK9c8fr
	 /0ho2ENuLN1JzyymtEZYgmGM46GjxSafkwgbVqSLG6YVt/BdALshgYihvj94BPB4oEDuu
	 LHV82Ud6J+RWBNT/HzGzxuF0puOhu269y5PDRLWd/ON4QSwnBRlvfwQSVcK7DZb1EsWUX
	 igXeCZLhrVJQNRF0jLFRvcRSrGYDFMsrM37S1BQADENkGBE1pc6rCvTInNrkwGxP08Q==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797044308;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=aOTjK2By+Lph/6tuVXkGeCM+mGGN8+x7cr0oSoLFUtc=;
	b=hAcHxpDjxT1eeSS02AoMetpmzGmAYkoIZJ4S6PkEWOK4/f4Feyr0y/uRQZ0B+RvLqc8h
	 ev1CGTjHNgT9YMf/oozUymdlBigOFXOu3A8O/8XeDW1g3KJySlMzVsCiQ2nMKf3EZeB11
	 owrRNsdI/mQ73MrORLhs3DVhyF5hIsc7zPQAwwOhyFuQ475DFPVQ4ocKS6+ayPN+JyugY
	 a3DJEJG1hs3DtD4sUc0HIdznZiX1Tif0/53g/6O3d3RC26j4ysqy5WsnB1tSHl2fGAFm+
	 CRi3lUUnaEaORVrpc/uWS3jIiZrwf0jhPI+yHoWXnDj0g75jkkgngloUwDpORkGQ6Jg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 9606C1F00936;
	Sat, 12 Dec 2026 02:58:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797044308;
	bh=aOTjK2By+Lph/6tuVXkGeCM+mGGN8+x7cr0oSoLFUtc=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=Z8gZiBHIYf66RTtoXvtJdhX8Xt4DlfqNEkaAqifw2wAGu9ZaqwxNBZ6HSc8+4YpSc
	 ngJuZUqa4gIdxNxkTcPTYNaE64KBrnKAhOmRLTf3ySjJr0U2rZIROoy7XcjhO28xf1
	 MLXPwS/DpqVo1B0951u1ocFmNIcZnLwQJY/kJ0gkUSWciahXxIDb+6ipYDSLDsMsXR
	 BDSklaU+dXZpD56248XaA3WKG9OtstsRUg0pwKv+VWX/7VhEUbcmvGV1WygvjMV7pM
	 Eyti+zKdQ2XutjXc1oBk6ogF5yC+9Umn4JIc03xgrIFOS2y9qOZugmzYKfFLGok21L
	 yNtto/JAzRppQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id E831552C0F;
	Sat, 12 Dec 2026 02:58:26 +0000 (UTC)
From: Weidong Wang via B4 Relay <devnull+weidongw.illinois.edu@kernel.org>
Date: Fri, 11 Dec 2026 20:58:27 -0600
Subject: [PATCH rdma-next] RDMA/core: Use the checked ndev in
 rdma_read_gid_l2_fields()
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
Message-Id: <20261211-kbug-l2629-v1-1-4db4ef27a31c@illinois.edu>
X-B4-Tracking: v=1; b=H4sIAFK4HGsC/yWMyw6CMBAAf4Xs2U3alTSUXzEe+lhxUappwZAQ/
 p2qx8lkZoPCWbhA32yQ+SNFXqmCPjUQ7i4NjBIrAykymrTCh18GfJIhi+FsLXfOR9MqqME7803
 W3+wCOU4OE68zXP+qLH7kMH9nsO8HOXnub3kAAAA=
X-Change-ID: 20261210-kbug-l2629-c399e8abd640
To: Jason Gunthorpe <jgg@ziepe.ca>, Leon Romanovsky <leon@kernel.org>
Cc: linux-rdma@vger.kernel.org, linux-kernel@vger.kernel.org, 
 Weidong Wang <weidongw@illinois.edu>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797044306; l=1716;
 i=weidongw@illinois.edu; s=20261108; h=from:subject:message-id;
 bh=bwclRSDr7MDzLYZZ1ix9NuXpdhpKOPO1BB5Trq9wdf0=;
 b=msBuPmiAU1qGdBlV3CWInspdm6QPnq1WAPRnOSlXUVtt2qhq8ILEZDvKZUjSx5Q4rEcUaf2x0
 QZOj7M6nbrpDoSOH2tzJUF7TTobVPaISk6rjcZ/oOY/h9RQTWqsTGfl
X-Developer-Key: i=weidongw@illinois.edu; a=ed25519;
 pk=DR2S1xPEa5sELrWPfOpvUphJQ2VHC+MDc/wJavE/ifg=
X-Endpoint-Received: by B4 Relay for weidongw@illinois.edu/20261108 with
 auth_id=1449
X-Original-From: Weidong Wang <weidongw@illinois.edu>
Reply-To: weidongw@illinois.edu
Content-Transfer-Encoding: 7bit

From: Weidong Wang <weidongw@illinois.edu>

rdma_read_gid_l2_fields() checks the result of
rcu_dereference(attr->ndev) for NULL, but then reads attr->ndev a second
time for netdev_walk_all_lower_dev_rcu(). del_gid() clears attr->ndev
while the GID attribute is still referenced, so the second read can
return NULL and the lower device walk oopses on dev->adj_list.

Pass the already checked ndev instead.

Found by a static analysis tool.

Fixes: 943bd984b108 ("RDMA/core: Allow detaching gid attribute netdevice for RoCE")
Signed-off-by: Weidong Wang <weidongw@illinois.edu>
---
The fix and the changelog were drafted with AI assistance (Claude Code,
with a second review by OpenAI Codex), then reviewed by the submitter.

Testing:
- Compile-tested on x86_64 (allmodconfig, W=1):
  drivers/infiniband/core/cache.o; no new warnings.
- checkpatch.pl --strict: no errors or warnings.
---
 drivers/infiniband/core/cache.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/drivers/infiniband/core/cache.c b/drivers/infiniband/core/cache.c
index 4e376a866715..972553ef5554 100644
--- a/drivers/infiniband/core/cache.c
+++ b/drivers/infiniband/core/cache.c
@@ -1382,8 +1382,8 @@ int rdma_read_gid_l2_fields(const struct ib_gid_attr *attr,
 			 * device is vlan device, consider vlan id of
 			 * the lower vlan device for this gid entry.
 			 */
-			netdev_walk_all_lower_dev_rcu(attr->ndev,
-					get_lower_dev_vlan, &priv);
+			netdev_walk_all_lower_dev_rcu(ndev, get_lower_dev_vlan,
+						      &priv);
 		}
 	}
 	rcu_read_unlock();

---
base-commit: 2813277c2da4f8fd3d25520aa4d6191512b21f72
change-id: 20261210-kbug-l2629-c399e8abd640

Best regards,
--  
Weidong Wang <weidongw@illinois.edu>


