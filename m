Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796051598;
	b=T/pA7lSN6ynEoxa7t9evWcTmFDQGT/E1G+e2u2IRvzEir+QssNmaW+bEKq/m2PdJ/Bmk
	 PgH59/nSDCNxl90Iupjp0ATg6fxynTPc8kRTeO3VGaeX1V+D8Rz3JSREuvLycW4ej06cz
	 JMhgNSVCkd+A4ydcsZlPPkqu+5RdieOgC20CSbYeyK6SDe/zIcogOsXW52yKZnvZuu8Rn
	 Jvus1ut42QSr0O2+3SUZK1vNILKgPJhPWseQTSJTeSJvPdx5shhYZnv+3crJ5fnsTlmFU
	 1dVYwNpDyZkIdbpyR07p6GLMP4H0dA0ypDSeItVgxXkaOB4E07et1qTPSuMkqdcmwcw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796051598;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=obixZKvlWkLIm9wFbYk4DUwwrjZbJQJGfdvMzFcKMoY=;
	b=jirFxtWU1NQlQBpAwUFd0XzgCQyPs5i+YQO4SPS/f+QfnFdyem3hoKyorX6CT+78UvHD
	 PzooAhBvSvlOGVIUdHyojquESkvMALUN9DIraQvfmjcsrGR61dtVewQm+eQu9ts8MJZ0b
	 cjoVSnRYdvQFjWFG2qLxnIg2Bk7MqdQVAxH4EjBtFe4z9mPGYew9Em+OghPY+zxMcL+K3
	 MBhqfm/gYoK06g4gOaHMCnZ/eUBo7R5aX8C1UH25mO9kVqh4BFVqkBOI7FwLYNYir33os
	 JDJjNj8U0EdF9OEHIP4+EQqrNIWMDznSytYM52mnzQVBaaQ+cK7yNMDJ2qRzrdrnc9Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kkfaJDfw;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DC9E5606A325
	for <linux-rdma@vger.kernel.org>; Mon, 30 Nov 2026 15:13:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kkfaJDfw
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6A8951F00899;
	Mon, 30 Nov 2026 15:13:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796051598;
	bh=obixZKvlWkLIm9wFbYk4DUwwrjZbJQJGfdvMzFcKMoY=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=kkfaJDfwdc8iPWKujrmKyS9GaeI6F4ZwkwVewZaYfBKRZBQ08L9bLqJmqLJvYuQ9t
	 dSMjPCO69ohOFHTXm6khJmKZqACREIFDvXhaog0/3/nFOLvoP59qIOqQTrDZkNSWdE
	 F3dAWoc+R65wZet0+N1ENqrzEtZG/ekuqXvv2lDIOPW3ip+lp5FjwO70YMyi8Zpn1o
	 0bvTuaU4PaACF1zPcOGFhGdNoRxP1lqORtXc4DCBkAr7IldOzZPrfOAHt7xvvUGtcL
	 z/a54CQVTa5u7pk6ITHwfunpcAJpXom7PGdla+KYdnWTrS1XAzT4TAhDfNiUgLiIqa
	 /TayeekVbL7IQ==
Message-ID: <sashiko-outbox-241484@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH rdma-next 0/5] RDMA: Document maintainer workflow and
 bug-fix policies
Reply-To: sashiko-reviews@lists.linux.dev
To: "Leon Romanovsky" <leon@kernel.org>
Cc: linux-rdma@vger.kernel.org
In-Reply-To: <20261130-b4-rdma-maintainer-profile-split-v1-0-73818fc6eeb9@nvidia.com>
References: <20261130-b4-rdma-maintainer-profile-split-v1-0-73818fc6eeb9@nvidia.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Mon, 30 Nov 2026 15:13:18 +0000
X-Mailing-List: linux-rdma@vger.kernel.org
List-Id: <linux-rdma.vger.kernel.org>
List-Post: <mailto:linux-rdma@vger.kernel.org>
List-Help: <mailto:linux-rdma+help@vger.kernel.org>
List-Subscribe: <mailto:linux-rdma+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-rdma+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-rdma+owner@vger.kernel.org>
Precedence: list

Sashiko has finished reviewing this 5-patch series:

- Patches 1, 3, and 5: no issues found.
- Patch 2 ("RDMA: Document requirements for stable fixes"): 1 potential
  issue (1 Low)
- Patch 4 ("RDMA: Document release-cycle rules for bug fixes"): 1
  potential issue (1 Low)

Detailed reviews have been sent as separate replies to patches 2 and 4.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261130-b4-rdma-ma=
intainer-profile-split-v1-0-73818fc6eeb9@nvidia.com
