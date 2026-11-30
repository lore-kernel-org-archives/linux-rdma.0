Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796051404;
	b=pTtpsIiZtHttbJytBdcXOLoNKaLDqUayYf4JpBVovBi+lggE70y/7R0MQcaku3vhbGsd
	 BEVdi/0mLTx2J7j5L1F6HJW4kjXmRjzV2oeE9yLahoIOcTI8faTCAyxa9fAPPrmu1j50+
	 UXESz/aOoa9V/sxuTeenMPx+6pUrmAVfKbqYZ7moUa1vC3FlBBSxZsP0QDFsxViaApRO4
	 5XfuYeg1G84d1ru6J6ZwQKqSzItvApB6Q7bgzanZH0+Bp88jHvXTaC9y9EwOeoF0L2vmC
	 GZ5F0EFoBY1KvcUF9ZjEn083B7dR1B+o7TyrC9g98x+70Bn6TvhXxV4P4eMFZMvXvWw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796051404;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=p2IRPrdJxE63aDvzPtF30qiJuHAVRLDqVvyXPM9UUkc=;
	b=uRhNlqRKRhB4ARumA4E21zoXrVXGW6Dteb0nAF2NeZl/iDI1DCdrSyucI4w7XVzuj3Og
	 wFdixn8ftJdOI3Rwfv01bb+rwUUiLRW6GnF4OwRSDTwfjKZVuoeHI0Ynl5Pj1V7uz0vxp
	 NNv8nh6PSr4vmf0FC1PgDKp9UD8DHZsfFm6uInMnGS+1bTV9EE/qX3zvlItAO1mKuYNmr
	 hz5b83rr4DzxtgRSnB1OkXD+PadxVD62G6rCiXit6Ol3HNmjO7y2FRbmWuj1hY87mQLbM
	 GKuN3vdJVGoQpGa00mPdINgj0TUjnKRCBEYr55RLW+Ant3/SyMZV3wJAcKi7HYEOaKw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oMxGBjYg;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 47281606A320
	for <linux-rdma@vger.kernel.org>; Mon, 30 Nov 2026 15:10:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oMxGBjYg
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6C1D41F0089C;
	Mon, 30 Nov 2026 15:10:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796051404;
	bh=p2IRPrdJxE63aDvzPtF30qiJuHAVRLDqVvyXPM9UUkc=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=oMxGBjYgqelM8poxmyzzsLVr7vbhuks4/RcqwyIMIjFbhrl+SqDNBAmKJCC2fV1LA
	 TAaN2TYsd2qhFLUhFTJeCpiT0i2faW+M1dD1JtceSNK7rg9+NqLSXh8WdH/4/QEj0y
	 ZXbM0pQvYLZlVi7TSbx9lEGgYQ/kOY9/V+T6od0GwsIiJMBNNNC3A45mThkz8ntrTh
	 IX4GoYndwm5Q2/hhrgxyMk/4Og3rLDrpqISe2pJk5VP2Bq2OMaZSYLCkHSr/FTaVUS
	 zVSQcPHRB/lQ8+qkzJQJQUmL0vRaE9pMQeGZaM/ZDOiqEqK4uDizJ1n0TGQzlK/5ze
	 15xIreI9e4PCg==
Message-ID: <sashiko-outbox-241475@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH rdma-next 4/5] RDMA: Document release-cycle rules for
 bug fixes
Reply-To: sashiko-reviews@lists.linux.dev
To: "Leon Romanovsky" <leon@kernel.org>
Cc: linux-rdma@vger.kernel.org
In-Reply-To: <20261130-b4-rdma-maintainer-profile-split-v1-4-73818fc6eeb9@nvidia.com>
References: <20261130-b4-rdma-maintainer-profile-split-v1-0-73818fc6eeb9@nvidia.com>
 <20261130-b4-rdma-maintainer-profile-split-v1-4-73818fc6eeb9@nvidia.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Mon, 30 Nov 2026 15:10:03 +0000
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
- [Low] RDMA: grammar, ambiguity, and split artifact in
  maintainer-profile.rst
--

commit 63e5cf9d708bda03b58423f1318f9c4fb27d8b95
Author: Leon Romanovsky <leon@kernel.org>

RDMA: Document release-cycle rules for bug fixes

This commit documents the -rc4 cutoff for RDMA bug fixes targeting for-rc
and requires Fixes tags on all bug fix submissions.

> diff --git a/Documentation/infiniband/maintainer-profile.rst b/Documentat=
ion/infiniband/maintainer-profile.rst
> index ea47be5cc51ca..16f2f3456e944 100644
> --- a/Documentation/infiniband/maintainer-profile.rst
> +++ b/Documentation/infiniband/maintainer-profile.rst
> @@ -21,6 +21,19 @@ Its branches represent different stages of patch accep=
tance:
> =20
>  Base new development on ``for-next`` and fixes for the current release on
>  ``for-rc``.  Indicate the intended target with the ``rdma-next`` or
> +``rdma-rc`` subject prefix, respectively.
> +
> +Bug fixes
> +---------
> +
> +Before -rc4 is released, almost all bug fixes should target ``for-rc``.
> +From -rc4 onward, only fixes for build failures or user-triggerable kern=
el
> +panics are eligible for ``for-rc``.  RXE and SIW fixes togther with other
> +fixes send to ``for-next``.
> +
> +Every bug fix, must include a ``Fixes:`` tag identifying the commit that
> +introduced the bug.  This requirement applies regardless of the target
> +branch.

[Severity: Low]
In "RXE and SIW fixes togther with other fixes send to for-next",
"together" is misspelled as "togther", "fixes send to" should be "fixes
should be sent to" (or "must target"), and it is unclear whether RXE and
SIW fixes always target for-next throughout the cycle or only from -rc4
onward.  Also, there is an extra comma after "Every bug fix".

Finally, restoring the "rdma-rc subject prefix, respectively." line looks
like a rebase artifact across the series: commit "RDMA: Add a maintainer
profile and document branch workflow" originally added it, and commit
"RDMA: Document requirements for stable fixes" accidentally deleted it.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261130-b4-rdma-ma=
intainer-profile-split-v1-0-73818fc6eeb9@nvidia.com?part=3D4
