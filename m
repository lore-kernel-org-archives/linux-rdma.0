Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796661446;
	b=m4YQaBKKE4QPQVkoYpRAmHs6SoYu4XmKLQ4LeUeNSyQa059UtAs3RjFKeqR+xfEwnykk
	 Eho6z+CUsS3EZSmF+FlGpc9wSj370Tgprxg2VP7nT6W6BqSYBwh5/y5HhVDwrrcKJaN/4
	 ik2lKe4J1NM3v8pOh7bgDIAQnNp0okERh0dtsWkXWTn1ddcBR3wo234smjCZkLIt5CSwf
	 IKyoP7s+jiWjJpQCvzIwGm82JD1780MNd7VnGRHEx53RZcekWnYXAL+e2SPFLHcYUHw3K
	 utzCs1Q7Bn31s6wT1g4hFASlnR070McFMAa6kRuTxMWLWL99tb3lwthjpCThjSSPrKg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796661446;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=+8BaQsMp1FvhRaKpiYz7tLxqIAdKAAUxYFobgOxFvoU=;
	b=HKPt4GltsHPw6HimOxSSchaGuDlB5WVWglp6pOZFIVVIYbfD6AXHX+BUjtclE0KlRDwu
	 XQhR4OqhhsnJ2e9y2QoFw3uFQtu91ExV5RazpzKCUKZdtZ6Ct5oUPQMZS5IgGw1CZmYqX
	 foHRxTkbxargNDBYFeXAlHZQH66lXWSFu0Taazsx4iQkQDXYBds0Sovy7xzNx5SihwCjZ
	 Q0r5hKPuh9sSNKCTiSomDmIG3PJSiDGVDda1HyTPy3YwTOa/NwkgLeoezo3V4xInOQoNY
	 giEjx1RL/Ean7FaGQ08pHcatpaIj2uWTyWevj6CeWdIISEG7Imwa42FG2CpilB3HbOg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=elqvLoFh;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CE83D606A330;
	Mon,  7 Dec 2026 16:37:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=elqvLoFh
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 487031F0093B;
	Mon,  7 Dec 2026 16:37:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796661446;
	bh=+8BaQsMp1FvhRaKpiYz7tLxqIAdKAAUxYFobgOxFvoU=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=elqvLoFhe4Ed53zoeO6tra3tHi0L2czYnuYph3CBS2ez9EjfaxKIQr9YApQbg8Oab
	 YbI7jgabYzNBUjQNza8xGt5xunZiVRcmq6Is7nS28Hj84t4xkS0doOLdLegJ2sNpPs
	 inZC6Y0v1MmabE0NBhsvFOEN1FE7v3tG+lep9tPQjKZ6rSBhxwjx9wEa4bqrqOMIVO
	 YoEyBoGrkl9MdLpRR3XtQr1uTHkQhGFtyT1SsbKTyqyW8iQPeTTXZSkcAPJ2Lim7Qy
	 0USbqn0RvuXDcUn1BMcsRaBRgC1xg7OCzjXnV+P8RMynJtmQzDPUBzncg32KeG3lmg
	 92gPreTx/r1Fw==
Message-ID: <sashiko-outbox-254491@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH net v2] net/smc: deregister the MR when SG mapping fails
Reply-To: sashiko-reviews@lists.linux.dev
To: "Suyuan Wang" <shyckless@gmail.com>
Cc: linux-s390@vger.kernel.org, linux-rdma@vger.kernel.org, "Heiko Carstens" <hca@linux.ibm.com>, "Vasily
 Gorbik" <gor@linux.ibm.com>, "Alexander Gordeev" <agordeev@linux.ibm.com>, "Christian
 Borntraeger" <borntraeger@linux.ibm.com>
In-Reply-To: <20261207-smc-mr-v2-1-84586876eece@gmail.com>
References: <20261207-smc-mr-v2-1-84586876eece@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Mon, 07 Dec 2026 16:37:25 +0000
X-Mailing-List: linux-rdma@vger.kernel.org
List-Id: <linux-rdma.vger.kernel.org>
List-Post: <mailto:linux-rdma@vger.kernel.org>
List-Help: <mailto:linux-rdma+help@vger.kernel.org>
List-Subscribe: <mailto:linux-rdma+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-rdma+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-rdma+owner@vger.kernel.org>
Precedence: list

> From: Wentao Liang <vulab@iscas.ac.cn>
>=20
> When smc_ib_map_mr_sg() maps fewer entries than the SG table holds,
> smc_ib_get_memory_region() returns -EINVAL with the memory region
> still allocated and its pointer left in buf_slot->mr[link_idx].
> The caller only undoes the DMA mapping and frees the SG table, and
> because buf_desc->is_map_ib[] is set only after this function
> succeeds, smcr_buf_unmap_link() later skips the buffer.  Both the
> MR and the pd->usecnt reference taken by ib_alloc_mr() are lost.
>=20
> The stale pointer is also harmful: a retry takes the "already done"
> shortcut and treats a memory region that was never mapped as valid.
>=20
> Deregister the memory region and clear the slot before returning.
>=20
> Found by code inspection. It has not been seen triggered.
>=20
> Fixes: 897e1c245773 ("net/smc: use separate memory regions for RMBs")
> Cc: stable@vger.kernel.org
> Signed-off-by: Wentao Liang <vulab@iscas.ac.cn>
> Reviewed-by: Dust Li <dust.li@linux.alibaba.com>
> Reviewed-by: Mahanta Jambigi <mjambigi@linux.ibm.com>
> Signed-off-by: Suyuan Wang <stevewong@hust.edu.cn>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261207-smc-mr-v2-=
1-84586876eece@gmail.com?part=3D1
