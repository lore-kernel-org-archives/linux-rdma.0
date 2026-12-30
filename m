Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798638262;
	b=UtICsDXeH9wZfmMdr5o9lC+PihgyYkctFhuXmBxIAm4w1YMRgp+4AdEZrrJwtDDvVkus
	 K+6a0/vEYpPZpv64qiFvEpTRmv5ZFXD0nMFlrDZHbt+JcVYkuhsJfBScsenTrWvL+MuG2
	 v0u5Qsq9qDl0aawrK0BkXeXaOZeh0hm7SY6YmZjH88+JIpR6I8kFdKdpwGvC1fmWxpVft
	 Uu3eGvahxSlQdyOu7LbpcG/bDUI0lgtkkFaw0+7rhAL9nHfaVZOEyuifYGg61CpDmVi4o
	 fENk6kGXUaMnl1AslxAGLKimrxI64B2auf2cL5z7OtD7cN56vgG1g8DXEmEAxkhpJ5w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798638262;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding:In-Reply-To;
	bh=p3hwX08eRNxhGlfN1dF+3V+YH/LFnvo/g46llNqPSik=;
	b=4yQ4Io1BQYUWKI4yHkF/5SchNQRkGKe8y7RcnA8QMfZAT54FP/gM5qDJsfWZ4F+3JJR4
	 QyKPhj+5IsSgI7VNL8pQWTrcQc8oQDxZAC8d+2+RGSxrb1npYoP6IvSyK3bfGSWhLXuGL
	 kLvJjBKmOeDwH+AyqMCYN4pRxJkgzefczmt1O51q2t/vb6zioijRMyHwVSz8bZIOH6Gz+
	 /GUrR9PtvqCGuHw7OBqZ8y40D+YrMSWYbu3zS3ZF6W5KrTBbEx81O3e90gOTvCXy+VpPw
	 F/rk63zBojAa+an6zHsUKnJaNUl4y+/LZFw+b5BmLbUU42vrALbLZUloaI3m6RPeEbA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bNYpDqXQ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B3D24606A31F
	for <linux-rdma@vger.kernel.org>; Wed, 30 Dec 2026 13:44:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bNYpDqXQ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EC9C91F000D9;
	Wed, 30 Dec 2026 13:44:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798638262;
	bh=p3hwX08eRNxhGlfN1dF+3V+YH/LFnvo/g46llNqPSik=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=bNYpDqXQZvHG9KjkCDivKD+LXtf7w2G0RzmcE4Sa3Ls1CYEF7gbS6J3udTJhUizbK
	 BnzV1TwkV1i351mqsKx3NVJvvWUCHdt00yJTqoigGF8vylfqoZmEZU0+48gwMFn4SH
	 9IovsG08JXd1bJYle+TcdT47TqR7Gm7CNHS/RtJMZDo1pRJaatHcJFnfzqUoqT+SiG
	 cn5+fqfxJIbQsPmD3ui5DafKU3sZ72XMatS3bsoZ28XwMh3BcLh/qzHg6Ui3wsE6Zn
	 9PcSN21sl1DqbmhBMOf9oZvs6SOLpQ8hyVQwRwEcFFe+NY/hzcuWqmN1pNR4nz4TRx
	 MRaE2bIuHS8/A==
Date: Wed, 30 Dec 2026 15:44:18 +0200
From: Leon Romanovsky <leon@kernel.org>
To: =?utf-8?B?6K+46JGb6I6r6b6Z?= <942vip@gmail.com>
Cc: "yishaih@nvidia.com" <yishaih@nvidia.com>, linux-rdma@vger.kernel.org
Subject: Re: [PATCH] RDMA/mlx4: Fix bonded RC QP port selection
Message-ID: <20261230134418.GM20225@unreal>
References: <CAJ-hSb+mC4LOtAiHhoNWdmbsacB-mvj_0s=UPLawXVgERRVKsg@mail.gmail.com>
X-Mailing-List: linux-rdma@vger.kernel.org
List-Id: <linux-rdma.vger.kernel.org>
List-Post: <mailto:linux-rdma@vger.kernel.org>
List-Help: <mailto:linux-rdma+help@vger.kernel.org>
List-Subscribe: <mailto:linux-rdma+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-rdma+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-rdma+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <CAJ-hSb+mC4LOtAiHhoNWdmbsacB-mvj_0s=UPLawXVgERRVKsg@mail.gmail.com>

On Wed, Dec 30, 2026 at 02:32:03PM +0800, 诸葛莫龙 wrote:
> From f83d6689f5e048a458f02c7f557d910056096483 Mon Sep 17 00:00:00 2001
> From: Fu Haichuan <942vip@gmail.com>
> Date: Wed, 30 Dec 2026 14:22:51 +0800
> Subject: [PATCH] RDMA/mlx4: Fix bonded RC QP port selection
> 
> Bonded QPs get a physical port in round-robin during RESET->INIT. The
> address-vector setup then forces port_num to logical port 1 and passes it
> to mlx4_set_path(), so the round-robin result is lost and all RC traffic
> uses port 1.
> 
> The same logical port is passed to rdma_cap_eth_ah(). A bonded device
> reports only one port, so the check fails for a QP assigned to port 2.
> The source MAC is not read, and the RC responder does not send packets
> back on that port. UD was not affected because its path replaces the
> source MAC later.
> 
> Use the logical port only for the GID/L2 capability check, and pass the
> selected physical port to mlx4_set_path().
> 
> Fixes: dbf727de7440 ("IB/core: Use GID table in AH creation and dmac
> resolution")
> Cc: stable@vger.kernel.org
> Signed-off-by: Fu Haichuan <942vip@gmail.com>
> ---
>  drivers/infiniband/hw/mlx4/qp.c | 7 ++++---
>  1 file changed, 4 insertions(+), 3 deletions(-)

Please resend the patch using git send-email. It currently contains
whitespace errors.

Thanks
