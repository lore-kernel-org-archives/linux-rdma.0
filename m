Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798544456;
	b=Q5RHHFarCDQJfEG64ZVd2Wg9VB9Yj7rKhMxMc2VbCDsChpn6nd1q473eRMxjPaVrZ1Cr
	 0aLSZ4jQoRl8atXP0u/SVVfAns2IbGah0KyT/xObZnQJUpjGzukjJT+RqqUYZjbP9Zp0W
	 68H33+zyJvlIasm7tVmG4T2qbPDgBBKVewxrHg67nFape8/bT9xdUOBd0bIg4e4u8BXfE
	 /daW/ifZEvGH2QcykH1r0cq2eBjNv+v1G+j0r4TU77sLV8FnBdB7LO1yEYF9V4f+exaAU
	 JeZ3BDk92nJgaYN0WpwEbZ6/Idr/7KYW1ve/PdfLpNs5wxJDj4arRspyJ4CsiVl7WBA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798544456;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=9vxiUvBr7rGCikSkrvwdV0QTvayPajCRXb1Wy0Cv8uE=;
	b=LeRZzeKolyMiIhcLJxoKcItPPYdrbSZ9HK6D9tdk4gKh8joecfM10jigGOVfH636up3P
	 DAYAPEkgaIuuHQ9PV6uPoeEK1eSH82tvxMMiW+QTKXvOf9fze674YoYlZEGmpJpgnTTAz
	 DAp/0TO3c/szHtjnraIpKUD99bNkJBtyt+hZKJu+I4ZlfHyXoYh8ae5PFX2rkK0z6euof
	 cPwYFqQhwdDomzwDabJ7vAnMfH4K0PMmbstKKJJfxvpL8Gzd/x1qsPIanNnsebGt4bdyr
	 Ko8WGnSix8+fV2UXE5Q8L41xlp6s5AvC9Bc6vZp3uMoSfJtLo9YNKNOy5yau5TmWPKw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gPh02VUf;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4817B606A31F
	for <linux-rdma@vger.kernel.org>; Tue, 29 Dec 2026 11:40:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gPh02VUf
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C1FBC1F000D9;
	Tue, 29 Dec 2026 11:40:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798544455;
	bh=9vxiUvBr7rGCikSkrvwdV0QTvayPajCRXb1Wy0Cv8uE=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=gPh02VUfkF+l4Z1bx1WfI53j4b52ainO6WS+XIaxVKg76UaAOggWVtaN+m2qvRllj
	 BrqEx4EFQbIEeEBe7lJ91mRCsQ+0VLJxI6dDQb+4R5uEO5OnSd9j2YmvDN4ktN16Qv
	 gcjekQa8o4QPoCb9VpJfsMBCJyBmFSihFMVHfTDlgzxveFHUyQ6M/my+4WRUueDOPK
	 oeEF1/XUxjy3cLp1TzbBZKmlpmJIfP/b2sEnXPmJc9qH4MXt2j2OoMISUwZEyLrNl0
	 bj/0wa58CtobrE8+B0WL3HGETF8hmIWO/5bFsHg7tSkqD5a36oaTcvVs3wlqv2ORvV
	 xpi5X59qPktJQ==
Message-ID: <sashiko-outbox-291432@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH net V2 0/2] net/mlx5e: kTLS TX fixes for WQEs in flight
Reply-To: sashiko-reviews@lists.linux.dev
To: "Tariq Toukan" <tariqt@nvidia.com>
Cc: linux-rdma@vger.kernel.org
In-Reply-To: <20261228113918.1124862-1-tariqt@nvidia.com>
References: <20261228113918.1124862-1-tariqt@nvidia.com>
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
Date: Tue, 29 Dec 2026 11:40:53 +0000

Sashiko has finished reviewing this 2-patch series:

- Patch 1: no issues found.
- Patch 2 ("net/mlx5e: kTLS, Resync TX fully after its WQEs were..."): 4
  potential issues (1 High, 2 Medium, 1 Low)

A detailed review has been sent as a separate reply to patch 2.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261228113918.1124=
862-1-tariqt@nvidia.com
