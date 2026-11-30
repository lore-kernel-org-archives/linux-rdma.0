Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796051593;
	b=atMkFMvLsaOkwqXqWAuNxhGyGUq9833IzDSv6kslBvRWeSSqzGJ3mFpcYjtqjpXMyIT8
	 ubY1clGLQ+81X7UdH/O+BaCasxJKvvi4Us/dXlF7VIdETBBtdNBXG7OjOAxFWYvL/9d89
	 JPU8q1v5UxswAriwu0HQyZzxkhy2riVv46hMqSG7xHsI8SztAoSs2orRGZStoWr2dtq1l
	 /PmYHrFzmNkFLHwB5jJBcSoeF5GldiS8fqzRT0QpkrvENdB30f6m/weS4dVdt2uzJCvNv
	 WUMUcggDnMUIXzwX2CFh3NBZLiOVeXfxzRTzddkD6UgXR8yC4TKIN5TuYQVjvHDH65A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796051593;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=2NBmEbr0NQKAVv8C3GaMWtzydw+mKjllnib3Cn2pbvA=;
	b=avGgagkuPTcpgIdssoghkjd6UlbwD31txXoT6w1IYBv0apjVuEUwpurOYE3oJ4NnLMnm
	 t3VsdCzQApazlTj64OBXSTO3T/Fy1g8fKF/1/nBfDn10BHJ+qkwTi8UA96TdLKV7IO7hL
	 53YXI/C1BbjcZlNyOv7kaxeufV7FREaGz5OrCTWGoDIRuP5ypVgKixMxRCw2dnPrImbFo
	 3QCOdqfgiimnMJuvTrse4wkiqMh0vplqS11vIR4Aft3fye3/2YGXAyAWgr7sP93uvgOLv
	 ZW8Bh6CGIonZE/Fec0m2apyIY4wiTOQ+bv6T6181lElhKZTz6VuHwhzXTWt/qqvr0+Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=boxFCCfS;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 24448606A33F
	for <linux-rdma@vger.kernel.org>; Mon, 30 Nov 2026 15:13:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=boxFCCfS
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 69F871F0092A;
	Mon, 30 Nov 2026 15:13:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796051592;
	bh=2NBmEbr0NQKAVv8C3GaMWtzydw+mKjllnib3Cn2pbvA=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=boxFCCfSogwIhzPFONxCT/lDP2LLrjQBWqEkhw6VO4BnneCrv1hGT6V8rx04c4BSo
	 LOBlDrsTskYn5D/4TH1UPAEJ7QB8Cf4K221XSsuuRoe4N6xIP1RzbetC2jpJ41WSbz
	 tewqjYBGR1Lo+CT52bnGXwPx2WytyXnc1+Z/TkLXaoG3CfYzAyOtGULIvY5f16lJB1
	 UrV9O3p+2GCwpW4IY5dkUiNgUo/vMuNDywWlsgxNXfACj/TMytZ7t3dtBuBGc3GeGv
	 hqPIDSn7BMmYb8f91NiqT45uNF1Uu28mOkBR5Kv13ysuXGKbcldEpcyVHFiPQdP5df
	 x4lTrRCPKR9Rg==
Message-ID: <sashiko-outbox-241483@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH rdma-next 2/5] RDMA: Document requirements for stable
 fixes
Reply-To: sashiko-reviews@lists.linux.dev
To: "Leon Romanovsky" <leon@kernel.org>
Cc: linux-rdma@vger.kernel.org
In-Reply-To: <20261130-b4-rdma-maintainer-profile-split-v1-2-73818fc6eeb9@nvidia.com>
References: <20261130-b4-rdma-maintainer-profile-split-v1-0-73818fc6eeb9@nvidia.com>
 <20261130-b4-rdma-maintainer-profile-split-v1-2-73818fc6eeb9@nvidia.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Mon, 30 Nov 2026 15:13:12 +0000
X-Mailing-List: linux-rdma@vger.kernel.org
List-Id: <linux-rdma.vger.kernel.org>
List-Post: <mailto:linux-rdma@vger.kernel.org>
List-Help: <mailto:linux-rdma+help@vger.kernel.org>
List-Subscribe: <mailto:linux-rdma+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-rdma+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-rdma+owner@vger.kernel.org>
Precedence: list

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] RDMA: accidental deletion truncates sentence in
  maintainer-profile.rst
--

commit cc2ea8abf7056a51313f314e33da403ce7a25646
Author: Leon Romanovsky <leon@kernel.org>

RDMA: Document requirements for stable fixes

This commit adds a "Stable fixes" section to the RDMA maintainer profile
documenting the reproduction and user-visible impact requirements for
requesting stable backports.

> diff --git a/Documentation/infiniband/maintainer-profile.rst b/Documentat=
ion/infiniband/maintainer-profile.rst
> index 13e92e2b06cea..57442ea7f3099 100644
> --- a/Documentation/infiniband/maintainer-profile.rst
> +++ b/Documentation/infiniband/maintainer-profile.rst
> @@ -21,4 +21,12 @@ Its branches represent different stages of patch accep=
tance:
> =20
>  Base new development on ``for-next`` and fixes for the current release on
>  ``for-rc``.  Indicate the intended target with the ``rdma-next`` or
> -``rdma-rc`` subject prefix, respectively.

[Severity: Low]
Does this accidentally delete the final line of the "Development branches"
section, truncating the preceding sentence after "or"?  A later patch in the
series, commit "RDMA: Document release-cycle rules for bug fixes", re-adds
the deleted line.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261130-b4-rdma-ma=
intainer-profile-split-v1-0-73818fc6eeb9@nvidia.com?part=3D2
