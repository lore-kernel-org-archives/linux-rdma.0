Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797534109;
	b=yQy2HyqYH0eM+GkSeMZDetv5x9+PWHsNuZ+BpayLu2EI4WxWp2pI9CwayEGnyGJu5Rib
	 vTfb1YcPFOEzYZN78cG0tXrUNL3cG7Gbx+rMaTkqvyd7wSrhf+3z1EMdh0kpuNDztBLU+
	 c0tETgal/cLcDLMXhh8nFJWKPXZKMdjZ0+WARxtWAsMIlkxvwlPJna3gbOQBapb2VXcd0
	 idT9PR4i92ZRpxWf0fFhBz/c2UuogcCE5vRZqQSvAp40LQQkejWTxnJx+3U0jumuZEE5n
	 lyzvTzVCX4uH6A9L5bmSRcUiDcnuEb6blAndhYGeYpYQumjawTw2l4yPszZTxmGQypQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797534109;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=rA219XR+vCfTwhVpMOr/e244PMJdAckIl3AkNRqpUe4=;
	b=v6Unx0XVT/nkZ2o7qGJwIQ9d5tgNSF410F+OEij6dwWcPZ+2me8pH1EdS0i62N4WQ322
	 mS+pX+FNG7VCytCX+carDEfkTeBH7xaZHNl+XhwO4D93vjShJ+ZLUVjzBZ/HWOEOBIG18
	 5rKOf4SPqk5Ehvuws2CaX2QYXgM6Jy3NIf9wrpoS48WENZYY0HU1DMjrHE1cSkdMgeNWe
	 84t5CtB/bazWlmML1RMTKJaNfFdFMcwsJDyEbSrmGbSckJyJdpJmVTuRD/7/9m4J82dZp
	 K4lehv1zYWQYfGRGsfD7V8AvcaDtERUH9/ALu+/IrYEzTe44w/qzWRDqoaIqe95XpdQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NY5mGIR+;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E336E606A323
	for <linux-rdma@vger.kernel.org>; Thu, 17 Dec 2026 19:01:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NY5mGIR+
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 682D01F000DA;
	Thu, 17 Dec 2026 19:01:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797534108;
	bh=rA219XR+vCfTwhVpMOr/e244PMJdAckIl3AkNRqpUe4=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=NY5mGIR+TmRX5sRij3UTEJKsVr8ORjPnmZB83T+UQFVT8VicjG2c+uyXyNb5R4h1Y
	 mXessb+mSFo8sartF177j/so4psLPrdlAY3DxSCOPgh05IfY7HUfbBpQ1QIk27+gII
	 E0bIpWGXpV5ILehbWeghyzQCK34t2Tu0/d7UWJiZFeJd2xNv/CddKSBRpz3AD9/AQH
	 MVOc7yTfoJd+ClvXcWtD8FNLf11nF8gtqkZzyNAcaXJrqLbgyXOeP4VWB7rpQIMSXC
	 uyHnz/VEpz88tcXM3iG3AtrxcheYr9Gvf/mg5rcEUYEeZ4sczB3hKEeUofsSdtpOCY
	 zanetjfTmIuXQ==
Message-ID: <sashiko-outbox-275972@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH rdma-next v4 01/14] RDMA/mthca: zero the MR allocations
Reply-To: sashiko-reviews@lists.linux.dev
To: "Eric Davis" <eric.davis@broadcom.com>
Cc: linux-rdma@vger.kernel.org
In-Reply-To: <20261217-uet-ib-core-v4-1-e4e3e9075b44@broadcom.com>
References: <20261217-uet-ib-core-v4-0-e4e3e9075b44@broadcom.com>
 <20261217-uet-ib-core-v4-1-e4e3e9075b44@broadcom.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: linux-rdma@vger.kernel.org
List-Id: <linux-rdma.vger.kernel.org>
List-Post: <mailto:linux-rdma@vger.kernel.org>
List-Help: <mailto:linux-rdma+help@vger.kernel.org>
List-Subscribe: <mailto:linux-rdma+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-rdma+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-rdma+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Thu, 17 Dec 2026 19:01:47 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] RDMA/mthca: Fixes tag cites 5b2e45049dc0 instead of earlier
  breaking commit
--

commit 32a6045befff956aa78e930e10807a976b1c8949
Author: Eric Davis <eric.davis@broadcom.com>

> RDMA/mthca: zero the MR allocations
>
> mthca_get_dma_mr() and mthca_reg_user_mr() allocate their MR with
> kmalloc, but core expects a zeroed ib_mr from the driver. The
> UVERBS_METHOD_REG_MR ioctl doesn't set mr->dm or mr->sig_attrs, which
> the write() command clears, and mr->dmah is set only when the region is
> registered with a DMA handle. So on mthca, ib_dereg_mr_user() can kfree
> a garbage sig_attrs and decrement the usecnt of a garbage dm or dmah.
>
> Fixes: 5b2e45049dc0 ("IB/core: Add UVERBS_METHOD_REG_MR on the MR object")
> Signed-off-by: Eric Davis <eric.davis@broadcom.com>

[Severity: Low]
Should the Fixes tag cite an earlier commit so older stable kernels
receive this fix?

Since b09c4d701220 ("RDMA/restrack: Improve readability in task name
management"), ib_uverbs_reg_mr() calls rdma_restrack_set_name() on an
unzeroed struct ib_mr, so rdma_restrack_attach_task() can call
put_task_struct() on uninitialized mr->res.task.

Citing 5b2e45049dc0 ("IB/core: Add UVERBS_METHOD_REG_MR on the MR
object") limits stable backporting to v6.17 and newer.  Citing
24d4281be059 ("[PATCH] IB uverbs: add mthca user MR support") or the
restrack commit above would cover affected older stable branches.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261217-uet-ib-cor=
e-v4-0-e4e3e9075b44@broadcom.com?part=3D1
