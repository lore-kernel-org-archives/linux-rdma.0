Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798025244;
	b=5Is51Xs3s541sV7Nxz5fNtk1y8BXgVGDxkj+RZVzTpnXLLq2A4B4KZOlOYU8wU/k3f+i
	 R2T6k4/8WHt4QHQn6fSJ6EWDmru68jmzTAT1SdkwlCsg7QzszAjfQCNd9lT3sQnwN2aJM
	 r9Gcn/HxZsJ5+B+mDtmJtwWvVU9WT22c6Zhfba9fWZXVzdGdQc+JwxKcM5LgylDHlVos8
	 UfH37qPKdfRjMHzG6uBTbHMPcWve7S7oMzCofTOy7oMQRyQ5pvpXqU9mcXJy4DRXiS1j1
	 NYadHuDFY/uGf7gNYIMlQQroI1P7xsh2TiF3QPV1Mt0PhQb+39NjQq+QGq3Lp6fwAjA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798025244;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=KoSy5DWOjmQNQb6/xOnjHAYYIVcLu1WTnDHOxrdJUWg=;
	b=T90ah/1Ih6w11qxRzeTBdXgem+hCaqf1RI3eBXGUP3/1CfBWb6TIblnKMergMtDjbWgt
	 fvBgmDbpdYMArWt5hcP1SRelgHv2BZEUlmDMvhHQwdQeQMQZ0zPpyCvrFp+9B395GvAJE
	 x9EOu98nZTJ216OjqX5ySOFO54tVoz6UcVEylPG/TOSzMmhNm+XHPPXlriEOQrP9LnmsG
	 TK2qR2mSntr3x7MZnm+JvJYNN7HY0QcYVn7uDNPswyVH4r37PB2yopWq/sN6DDCHFuYA2
	 EGUizWH1ofgeWKTiAMP5mfu/Jxu3jqsSlbKLZ9jhYmKdHfD83pNKz96/TQc7NBZ7hfg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="d1PFx/tK";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2F3C9606A31A;
	Wed, 23 Dec 2026 11:27:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=d1PFx/tK
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 477971F000D9;
	Wed, 23 Dec 2026 11:27:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798025243;
	bh=KoSy5DWOjmQNQb6/xOnjHAYYIVcLu1WTnDHOxrdJUWg=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=d1PFx/tK9V7+XAkD95kYWM1ioRYPpaWBDupUN65BbwiAPXgp5OZmTGxngN5Ob52mF
	 wj3kzvFaoz4pPkXF/dK9OR0mun+EIUQmfZbcPTcUqLfUVWf7e5MnBwKnCTErAPKFxp
	 QepZ23hDyHwrz6vHKocPBtmVDNrLf1g1KMNmBjKUMCKVyKx/eCSe5FwxMmeZ5rp+Df
	 Qj3LrFV6oCGGFlRnoASx8gOn5bQWMZ+uBmMQnesG0pi1JfYYJR7hI0Kz2ju8qABCgz
	 gG7jYtpgpolfSA67mi18OZneotsAPO2GUmzFb9kjWyOJfd5MhYgWjq2LwkiCqhW+69
	 75yTXWNMzBWfw==
Date: Wed, 23 Dec 2026 13:27:20 +0200
From: Leon Romanovsky <leon@kernel.org>
To: Yifan Feng <evanfengff@gmail.com>
Cc: Bernard Metzler <bernard.metzler@linux.dev>,
	Jason Gunthorpe <jgg@ziepe.ca>, linux-rdma@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH rdma-next 1/2] RDMA/siw: Skip zero-length SGEs in
 transmit work requests
Message-ID: <20261223112720.GE119829@unreal>
References: <20261222044323.48920-1-evanfengff@gmail.com>
X-Mailing-List: linux-rdma@vger.kernel.org
List-Id: <linux-rdma.vger.kernel.org>
List-Post: <mailto:linux-rdma@vger.kernel.org>
List-Help: <mailto:linux-rdma+help@vger.kernel.org>
List-Subscribe: <mailto:linux-rdma+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-rdma+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-rdma+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261222044323.48920-1-evanfengff@gmail.com>

On Mon, Dec 21, 2026 at 08:43:22PM -0800, Yifan Feng wrote:
> siw_check_sgl_tx() leaves a zero-length SGE without a memory
> reference, but siw_tx_hdt() still walks it and dereferences the
> NULL pointer.

IMHO, these zero-length SGEs should not be in the SGL in the first place.
Why do we need them?

Thanks
