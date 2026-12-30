Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798625789;
	b=dA2SrzFThO0mNXqi3HZZwn/1AHMNDGaC1UIMsOvVCxaIugcvYDiRSJQC1UPT7e9RbgJw
	 gByicdvRYTlzn0qC/sPieApgh2/y6jt3R2TF4MsnbvuSIFtOez/UlZPOstjmvUCrK2DVL
	 EdpD+Zizq7d447O4aKLiVexnf45xW8k95pZVkvxLg5NsHCofqKIjWskDBgBaTNDxZCVgR
	 6/C2beAzNma4mlesaR9bjYLsOA+NAHWEGpGTq6+2MgMd/Clr2KMgqO3zW68z0dQEoUGAJ
	 NAnYUJe6ExeCp0+XJI95WYi9Ec3VxrpcmkfwLL5OuEHclB4ITTRFaSRiht+YA+yI1sg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798625789;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=GdraLk2TZ+FYTMvUFiJ8pGPa9MbswhOHQ64A4EBUygc=;
	b=YVhuL7GZ2gR+zwDIW0RvubCtp6xEE4lx9jil3rDOChNuaCkfTTJN6HE3Ko3E0FuLI4Rt
	 YCJfw3UPFo8NukQwtznK+AJd3TfrWzPJFCtc9l9Jp6RhVMfvuOnWcY0CaBeuZpwGKLq5C
	 ACez3h0oW1PXFjiulqIoDqCi7jFDVinI6B0BZvjpcb6lwnFUXJKuAS1QlOuWPqyGH2BdW
	 30KLpTg92+fYUh4sObCQOpUOJgesiqrk46Pn34PCI4NFJ9S3OdASfllpd5lv6MjwUbZwq
	 dCD0k9RM+2qE6/satuUZBIsMMPD88EFKrFnsnrwu6g9qVNln5zUOB2nyBO8PDW7XJow==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ROjfwVNd;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 11A0C606A31F
	for <linux-rdma@vger.kernel.org>; Wed, 30 Dec 2026 10:16:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ROjfwVNd
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 196D31F000D9;
	Wed, 30 Dec 2026 10:16:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798625788;
	bh=GdraLk2TZ+FYTMvUFiJ8pGPa9MbswhOHQ64A4EBUygc=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=ROjfwVNdzXFMivMEZNZst17LMrlOxq12aCyqNkcVIfysiphfTcc777vw8zVOCeaaT
	 /4GgAB4GOaZ9rDvklIA+POUPsdDDM/lA+BjCgMe4yXb/ygki3YkQSKazxFzEmy898A
	 9PdkBJUOdAwwU3pamLTlbzFOW01U0lIJZ93corAKPYpgQ+7TNLBrHaSc7FPOQ2P6gs
	 146OzpqLSof6pOwhjx6LScRWKVl0763gVxtFeZY2RS0l5aUcNSfQCmUdcAeX01zUjj
	 g3Li9nvKpgWQw0Zz4YQM2cFVFv8qWc2+aiLtIPI1cAXXD7ZzTymj8PY22MfVCQ7+FV
	 v+MWFSx7CMWDg==
Date: Wed, 30 Dec 2026 12:16:24 +0200
From: Leon Romanovsky <leon@kernel.org>
To: Jakub Kicinski <kuba@kernel.org>
Cc: jgg@ziepe.ca, yishaih@nvidia.com, linux-rdma@vger.kernel.org
Subject: Re: [PATCH] RDMA/mlx5: Use the default P_Key on raw Ethernet ports
Message-ID: <20261230101624.GJ20225@unreal>
References: <20261228213101.1755690-1-kuba@kernel.org>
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
In-Reply-To: <20261228213101.1755690-1-kuba@kernel.org>

On Mon, Dec 28, 2026 at 01:31:01PM -0800, Jakub Kicinski wrote:
> The raw Ethernet profile, used when RoCE is disabled and for the uplink
> representor, installs mlx5_ib_dev_port_rep_ops to report the default
> P_Key without asking the firmware. That op never takes effect.
> The CAPS stage installs mlx5_ib_dev_ops, with mlx5_ib_query_pkey(),
> before the NON_DEFAULT_CB stage runs, and ib_set_device_ops() does not
> override ops which are already set. So the P_Key cache setup in
> ib_register_device() still sends QUERY_HCA_VPORT_PKEY.
> 
> Firmware without RDMA support rejects that command, so the device fails
> to register:
> 
>   mlx5_core 0000:5e:00.0: mlx5_cmd_out_err:825:(pid 1139): QUERY_HCA_VPORT_PKEY(0x765) op_mod(0x0) failed, status bad operation(0x2), syndrome (0x3590f5), err(-22)
>   infiniband mlx5_0: ib_query_pkey failed (-22) for index 0
>   infiniband mlx5_0: Couldn't set up InfiniBand P_Key/GID cache
>   mlx5_ib.rdma mlx5_core.rdma.0: probe with driver mlx5_ib.rdma failed with error -22
> 
> Until commit 4354ab7a85d1 ("RDMA/mlx5: Fix mlx5_ib_dev_res_init()
> failure when XRC cap is absent") such devices failed the probe earlier,
> in the device resources stage. Since then machines with RoCE disabled
> print the sequence of errors on each boot.
> 
> Move .query_pkey to the per-profile port ops, so that each profile
> gets the op it asks for.
> 
> Fixes: 4354ab7a85d1 ("RDMA/mlx5: Fix mlx5_ib_dev_res_init() failure when XRC cap is absent")
> Signed-off-by: Jakub Kicinski <kuba@kernel.org>
> ---
> CC: leon@kernel.org
> CC: jgg@ziepe.ca
> CC: yishaih@nvidia.com
> CC: linux-rdma@vger.kernel.org
> ---
>  drivers/infiniband/hw/mlx5/main.c | 2 +-
>  1 file changed, 1 insertion(+), 1 deletion(-)

Thanks for the patch. It looks good, and we'll pick it up once Linus tags
v7.5-rc1.

Thanks
