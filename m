Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798422403;
	b=4hhZfYYOraBytUxoyqz+U+TcWJ8yI5DUNdzPS0plHSSEhbHehZQA+jzE4/3xA/E7JATP
	 mLLGPoxe+2aFSiJ2fiZM6nCL/cUVsm6+IN1wlhYWLPKtC7WcIzRmjR4NRHlwvgZfdE11+
	 jCZ6iir9GkmBj+JdpZ+Lg1+sNmV4ovX+CxvJRbjZMEt35FM4SfwsCgQ1k+RZbZC2sveX9
	 ehvx3tZnmwyKCXAYYGyDNFFoL2nIukSiazM8yd5LQBAZjLNyJFy8mXSy28OPwCxI/KCn0
	 TZA6xpyA0f4D4jHI9FlkTjmUZN+oI4xQuZ09DyiZijHDWuwHv3cVLCRM6umnXzXDOpQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798422403;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=DiEq3o7YWHpvtqUNkt6486ir8IMClJiOk6SNRbbkabw=;
	b=uwsPDJhT734a/5HpeEO5ESMtN1Kt+gRfEfPcfp6MiDFfeNik4wKYcyb828xsPRhxliw+
	 1f+FbM+jkh+O02/PA4c5+vO0QbBThcx9rfeSlJihNXqcJRGGjUEWN+Q0EuRTOr7/D8CnN
	 0t4XjCHk3yV56RXhsRYrllQV99yczL8b+dSzfTPHrLVqVWqAKfGd95z7gbG8UhGuXNPeG
	 iMT6jMMKqGR4eUkTaNuMP2s8E6ca0a05mvtKOrA28ZGo7yyIyyEpympY7Bj5B4KUVOWxK
	 rfkB/wuoCUG2HiUUtHR4vGtqFinWTdpqYAT89LFCJT5Kz0eahzXdZkVeAaGp/S19qSw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cxcgGyuL;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F1C9A606A31F
	for <linux-rdma@vger.kernel.org>; Mon, 28 Dec 2026 01:46:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cxcgGyuL
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9B4021F000D9;
	Mon, 28 Dec 2026 01:46:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798422402;
	bh=DiEq3o7YWHpvtqUNkt6486ir8IMClJiOk6SNRbbkabw=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=cxcgGyuLdxRninR99AUyjf78qbzqCeoGd5eNBBHWYapFyC/mdy2bOL+FpALqq8sI7
	 utnp0hJ2fR71D8RWo1w6bibEjZMOEvuFq3Wz9RiUrG85M1q4M0XrQdild276hoOSMD
	 ICxtT0Kp5vqUla5n7iWViILOJ02g5DDG2xLA3LhMolxdTP5fLhkFAykWxK5UScam2P
	 j7BVLp7oV1MgZ7hO9i5XZaeLiyvGqwN1gASL11OxBRnq1yUHIs0BhKcT+PtYCl4oDJ
	 Ci82cfk0MpLwMUe2s2CxOXjWSkfArJyubJ0ADB0HjcKIwlI21bUM4W3WtJVjk3ei8n
	 CByGXcje524Bw==
Message-ID: <sashiko-outbox-289921@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH for-next v2] RDMA/erdma: Fix PCI region leak on probe
 failure
Reply-To: sashiko-reviews@lists.linux.dev
To: "Cheng Xu" <chengyou@linux.alibaba.com>
Cc: linux-rdma@vger.kernel.org
In-Reply-To: <20261228013918.15473-1-chengyou@linux.alibaba.com>
References: <20261228013918.15473-1-chengyou@linux.alibaba.com>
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
Date: Mon, 28 Dec 2026 01:46:42 +0000

> If the memory BAR mask differs from the expected mask after a
> successful region request, erdma_probe_dev() returns without releasing
> the requested regions.
>=20
> Drop the redundant mask check and use pci_request_mem_regions() and
> pci_release_mem_regions() to request and release the same set of BARs.
>=20
> Fixes: d55e6fb4803c ("RDMA/erdma: Add the erdma module")
> Reported-by: David Maximiliano Hermitte <davemadmaxxx@gmail.com>
> Link: https://lore.kernel.org/r/20261220122132.4030-1-davemadmaxxx@gmail.=
com
> Signed-off-by: Cheng Xu <chengyou@linux.alibaba.com>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261228013918.1547=
3-1-chengyou@linux.alibaba.com?part=3D1
