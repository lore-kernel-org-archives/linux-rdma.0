Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798593705;
	b=LhHy8baWi+W+Ymz0kYD95gRyOfdp2pKsvMlMzoRuUuLWQOmBAWFpvay6W+lpGV6CFy4E
	 QvaO0NG1f4bQumPkupY0LEeYFYNYGF2rewRotU/q5q5PWHP1yEwZB3MNa1KNxBgUQVrvv
	 fjqf2L4998+xQIB+d8oounPcXDPiXMAGQQ2t+s5rXdhTNEKFkjs1iIkKcDGUB7gnhBudP
	 JgdriktBnBMCD4eB96z5SiHICcJPBxJsc0OKukcWZUDu8+S2ZyUN6Vk0tGEqIXyJIk9g5
	 TFaZNldDZh6XVmwwqre/C3YzukiGoyl835Dzln0MsKpyAzH+lASZ/RiK0Fcxe7WUGbg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798593705;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=5ON0i2SzTwTt/KcoFnlKsTZcTF5TofA9pYoyZMWKvis=;
	b=LQ+dpA2lg7ywOKSNkjaDnVQGNxY/q/EN41WwUWL2rpW1fgHZnKRJnDOhHrn+ljc8Ny8l
	 4A1fpc9nuq4XCtJXJxB5mjz6DZBqyogCbGLBIHn9NHIRvUCBmg7MOxY+IcmBpuFD+WE2K
	 Ivs7ZWh2/Wka/hXUzQ0skcode0disUcPT4cmFreoaZHcC1N7zxpd7g/kFH2YZlcAPa8yd
	 muYoLrUElgjYdAftRWqrWTvelrL+8zpSpgaiQGedyas2mUQB/9JQA/5fE5jDFqUOJP67r
	 ZRiL+PbOU0WBMcioGHyHjnV8Bszg1/4+Loy4qgfPOj/pkoBUew5dCnU2oH7T3H4Nt1A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="VzO4/8yx";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B3C54606A684;
	Wed, 30 Dec 2026 01:21:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VzO4/8yx
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DED3D1F000DC;
	Wed, 30 Dec 2026 01:21:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798593705;
	bh=5ON0i2SzTwTt/KcoFnlKsTZcTF5TofA9pYoyZMWKvis=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=VzO4/8yxtnxmoFHDE4DWqB7Y26icgpi9o5qRGj9408AwTIwdPdfBLiQ5ZktIwNloC
	 mGkPqG3pUCkeQ16ss2foCjF6a/r0JYagTvvmYYebCRg6yN0IIdpdyj8JLGR6KpTxKH
	 +oW2mT7VHwOE01nmYL5NR6sfXKVQGyVT3Upj0tXuGY9ELS3IiFGWqChRdxSjuRiTtZ
	 FCq9n04JDzkpD58eljCI+lARuigeaT5VBw+1j6hpYbR/94qnQU66l9m9WEcdLq466J
	 exgliUW9W6eU/jsj9uau1A6QWpIVYCTYD/KRo+iKqQPV2kjQux14sHrEEyzdNemtLs
	 +UeXzbYDYJpwg==
Date: Tue, 29 Dec 2026 17:21:44 -0800
From: Jakub Kicinski <kuba@kernel.org>
To: Tariq Toukan <tariqt@nvidia.com>
Cc: Andrew Lunn <andrew+netdev@lunn.ch>, "David S. Miller"
 <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>,
 <netdev@vger.kernel.org>, Paolo Abeni <pabeni@redhat.com>, Willem de Bruijn
 <willemb@google.com>, Gal Pressman <gal@nvidia.com>, Leon Romanovsky
 <leon@kernel.org>, <linux-rdma@vger.kernel.org>, Mark Bloch
 <mbloch@nvidia.com>, Or Har-Toov <ohartoov@nvidia.com>, Saeed Mahameed
 <saeedm@nvidia.com>, Shay Drory <shayd@nvidia.com>
Subject: Re: [PATCH net] net/mlx5: LAG, MPESW, use all devices as peers for
 non-SD devices
Message-ID: <20261229172144.426778d8@kernel.org>
In-Reply-To: <20261221101817.3204094-1-tariqt@nvidia.com>
References: <20261221101817.3204094-1-tariqt@nvidia.com>
X-Mailing-List: linux-rdma@vger.kernel.org
List-Id: <linux-rdma.vger.kernel.org>
List-Post: <mailto:linux-rdma@vger.kernel.org>
List-Help: <mailto:linux-rdma+help@vger.kernel.org>
List-Subscribe: <mailto:linux-rdma+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-rdma+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-rdma+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit

On Mon, 21 Dec 2026 12:18:17 +0200 Tariq Toukan wrote:
> When MPESW is enabled over SD, the LAG spans all devices, including SD
> secondaries which are not port-marked in the LAG xarray. However,
> mlx5_lag_get_filter() returns MLX5_LAG_FILTER_PORTS for devices that
> are not part of an SD group, so such a device does not see the SD
> secondaries as its peers.

this one needs a rebase
-- 
pw-bot: cr
