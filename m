Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797839567;
	b=L3/E5UtxL1NWh3Y9gAbqKVE6DMHI3VIpJEDXmXus4BB6mDuKyJCalrWJU4+EY5zLk0Qx
	 qmc6Pj4mPO5NUpgAZTbEPahRkVrcshsMME5N4JehchRM/18oKMISjKMvZ/CEyLGsTnyax
	 iORf/8XvqUccyGK+dJN0Bh6cNO+Ge+fWRQk6HmbJ5bGa4zNe4nQSIQ07VCRowOUT5XmiX
	 HZz8TCgTNsp7YF4M12sL5rBWMavEHi2uXkkC/YT+Qney0FhrJA5vFfq8p7cm3qKNGl/C2
	 MPrxvu9kgU4TIpT/DPgNVc7dR6Kn9YHcm49tGsFzD7zSRjPO8c7TDawIMO0ckeitv3w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797839567;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=SikNHRjDAZBodvBdRMOGXlXyFQyuDEfrPKwW+nXJWMM=;
	b=IsJmgatgwTiwo7iODjVU/yp8FslD8/dSX5Jo+EM6Yo/DeKOCi/cd/BFTqXFNAYYLHL0b
	 Ol1+r/v2Ye2GT0TZyVJiAUcE0ivoe0Znk3kOkPUqAN+O18qeyqvRywQcgvYqvXbicNnV+
	 iw/Noca0VxfG5g8/3ki34obLq948fCUuwEqGukvtBcdxDRE28LtViB0DDH/UvDhYTqmGJ
	 fnQt0c9c99tV4hGbL1NWa+iA7JQr+8YQSxv2Dq0G/SEVCBG8qlKXi4bfJXc8H90lmc0N4
	 1QJZencVDoUW9xXMGqq6F5eGUCKD16tNS1Vhv9oibsXsq87bX6HCn7cKy2/OV0BSD/g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UPufE36q;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A730E606DE9D
	for <linux-rdma@vger.kernel.org>; Mon, 21 Dec 2026 07:52:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UPufE36q
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7305C1F000DA;
	Mon, 21 Dec 2026 07:52:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797839567;
	bh=SikNHRjDAZBodvBdRMOGXlXyFQyuDEfrPKwW+nXJWMM=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=UPufE36qbiGB3o2WA0p0fUHPCoJTBplOLycbg5bTr22w10iAnAJ/mp1/H9KVA3i84
	 ZQFpvG6UeRgJgbVOPYXUd93QRC/Qm4riBrWBrCg2CeCG+mtKevKMBujsqXsRv3OqCg
	 XWGO3l+vjPljvBjoKjgcSoh9sKo4kMj/198y8cL4kMr09VLEe9dL6tQSq5dNwch6cG
	 hqi0Zwz4gTMRQtNhz7N5UYGJODCue0jm8heVsLwCrP1vPiFmfxYjQfYdtO6b7Of2yx
	 K5qzMWih2P6kM6uNxwIu/iqJy09WrmF/Ov1Nn2TCcGIig2sew4RDg/SejhLbnkVxyd
	 LYHFK0po/4Mqw==
Message-ID: <sashiko-outbox-281138@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH net] net/mlx5e: Fix promisc state when the promisc table
 creation fails
Reply-To: sashiko-reviews@lists.linux.dev
To: "Tariq Toukan" <tariqt@nvidia.com>
Cc: linux-rdma@vger.kernel.org
In-Reply-To: <20261221074249.3076978-1-tariqt@nvidia.com>
References: <20261221074249.3076978-1-tariqt@nvidia.com>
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
Date: Mon, 21 Dec 2026 07:52:47 +0000

> When mlx5e_create_promisc_table() fails, mlx5e_fs_set_rx_mode_work()
> clears enable_promisc, which is not used after that point, instead of
> promisc_enabled. ea->promisc_enabled is then set although there is no
> promisc table and rule, and the NIC vport context is updated to
> promiscuous. As the promisc state is considered enabled, the table
> creation is not retried on later RX mode updates.
>=20
> Clear promisc_enabled instead, so the state stays disabled and the next
> RX mode update tries again.
>=20
> The issue was reproduced on ConnectX-7 by making the promisc table
> creation fail in a test build, and this patch was verified to fix it.
>=20
> Fixes: 1c46d7409f30 ("net/mlx5e: Optimize promiscuous mode")
> Signed-off-by: Tariq Toukan <tariqt@nvidia.com>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261221074249.3076=
978-1-tariqt@nvidia.com?part=3D1
