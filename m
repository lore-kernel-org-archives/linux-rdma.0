Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=212.27.60.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797711178;
	b=tTQuj08V8K2uKO7SBSoTU8sUdIOK4NT5XTyr6B8YpGTenls++ZQm9rJlwNUZPb/8OZr5
	 MGxfhvAcc8EpBqi3GJknKja2Zi4Sx3+11FSf+vqrKMmuB5aHqOmUspCIDA2/sMqCdamcU
	 SFVHxb5Y8o4fatPLNRzm0jTPjcT/D4yJbRIjzzvbd4yiOXiIWpMwiVDKj6zPW/eQlGYAj
	 VudbpLqb7+SDf4fnF0151sUbl/HWRIBm2jPXt4mx2qRz/iNJBVm7uaq9xDbokGBbmsbC/
	 df3SbUV42K7RQGWvMo/F9oSlsUA5b/7kwqCjWMyD4h74op2qAN/Z2ui/h1cy59aighw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797711178;
	h=DMARC-Filter:DKIM-Signature:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:Content-Language:To:Cc:References:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=dlh+tnfhCDP/cwfQ1YDuiw1ZZbHX8BjnoZdUJCnAdh8=;
	b=BlkLfQGqw5n2JdAZiNiDuXeRfk060sgi6CeuS1tGKC+8VpeWcMVTXXBrpCZKc+KCYu/Z
	 Y3PyxSpaXHVGl+NNqhPLBJ5hUllN0tMMkRV1ztQUUaQg2T8HRPGtXLTP6+sSAeNaFpv1H
	 AVauYEvx/sgUD1IM2PrC1wE7w+QOBnJ5kUu6H1eBTXHF2OWMFiTy1qV2LqyxVu+eBjS1k
	 nEZjzOuyz/0bEM7NuRLinFAaIl2SMFdXEFecVBkorKPR1a/3lGqrVd274UosYCUkd+I9a
	 kiYPStDE3QctrSx1mJWhXquxxn9R4Ssnqlf+Af8xFkhxwriuKbcMFgNctCOUCuIuHYQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=corp.free.fr;
	spf=pass smtp.mailfrom=corp.free.fr;
	dkim=pass header.d=corp.free.fr header.i=@corp.free.fr header.a=rsa-sha256 header.s=rcs header.b=qqUMxD1c;
	arc=none smtp.remote-ip=212.27.60.169
Received: from rcs.proxad.net (rcs.proxad.net [212.27.60.169])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3B130606A32F;
	Sat, 19 Dec 2026 20:12:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3B130606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=corp.free.fr
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=corp.free.fr
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=corp.free.fr header.i=@corp.free.fr header.a=rsa-sha256 header.s=rcs header.b=qqUMxD1c
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=corp.free.fr; s=rcs;
	t=1797711169; bh=lXDY8Z+dTPEBD79bYtVuD+UOFWXbtK3BWuZdl6GUVso=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:From;
	b=qqUMxD1cdAenJReF1mf+LWW47ErYeCF4l3neiMFo2tC/GNKR0H0iJ8fju5yS1TtPa
	 MM+mBCr7mZzRiFQxb+EwrfSkVb19bDTZtBWdBLpFGzLerSJ/z9oZvpAjNVPAt0I0LU
	 9RK+7ddslSKtQ4sJ002LyZdO1crbSVF0l4pqkZjYDEW9twiLi4AFRt2UlLwfCch1+G
	 EBQIgUHlMOG0WqWcnyf4zf8Hnky3kO66NWFArlvtaRzlHmzcgjMVWW603IfXGYHyEY
	 6TTJDIIw1f3ydKI6CxgHT1lty8PN51h4S7VXwKdDIjECr2VTxgaiw7rIqJ3sRHebFZ
	 aPW7piUtxIGJg==
Received: from [0.0.0.0] (unknown [213.228.1.188])
	by rcs.proxad.net (Postfix) with ESMTPSA id 3B49444C032C;
	Sat, 19 Dec 2026 21:12:48 +0100 (CET)
Message-ID: <7b514710-fbcb-444b-b9ce-0a11b6504fb8@corp.free.fr>
Date: Sat, 19 Dec 2026 21:12:47 +0100
X-Mailing-List: linux-rdma@vger.kernel.org
List-Id: <linux-rdma.vger.kernel.org>
List-Post: <mailto:linux-rdma@vger.kernel.org>
List-Help: <mailto:linux-rdma+help@vger.kernel.org>
List-Subscribe: <mailto:linux-rdma+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-rdma+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-rdma+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH net-next v2 0/4] net/mlx5e: TC offload with IPsec packet
 offload in NIC mode
Content-Language: en-US
To: Jianbo Liu <jianbol@nvidia.com>, Saeed Mahameed <saeedm@nvidia.com>,
 Leon Romanovsky <leon@kernel.org>, Tariq Toukan <tariqt@nvidia.com>,
 Mark Bloch <mbloch@nvidia.com>, Jamal Hadi Salim <jhs@mojatatu.com>,
 Jiri Pirko <jiri@resnulli.us>
Cc: Andrew Lunn <andrew+netdev@lunn.ch>, "David S. Miller"
 <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>,
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
 Simon Horman <horms@kernel.org>, Willem de Bruijn <willemb@google.com>,
 Cosmin Ratiu <cratiu@nvidia.com>, Boris Pismenny <borisp@nvidia.com>,
 Sabrina Dubroca <sd@queasysnail.net>, netdev@vger.kernel.org,
 linux-rdma@vger.kernel.org
References: <20261217214412.1857499-1-acassen@corp.free.fr>
 <567846ea-9626-4343-aca0-cc168edc7d44@nvidia.com>
From: Alexandre Cassen <acassen@corp.free.fr>
In-Reply-To: <567846ea-9626-4343-aca0-cc168edc7d44@nvidia.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

Hi Jianbo,

On 12/19/26 1:58 PM, Jianbo Liu wrote:
> However, I'm concerned about the complexity introduced by the
> offload classes in patch 4 and the potential races when updating
> the post-decryption table destination in patch 2.
> 
> Have you considered using an ethtool private flag to enable or disable 
> this feature?
> 
> We could keep the existing behavior by default. When enabled, we
> could reject incompatible TC filters and use one of the free bits in 
> reg_c_2 (maybe other) to identify tunnel mode packet offload for now. 
> The post-decryption table would then have two static rules, sending 
> tunnel mode packet offload traffic to chain 0 and everything else to 
> TTC. This could simplify both patches and allow different IPsec offload
> modes to coexist with TC.
> 
> What do you think?


agreed, off by default was my initial intention with the devlink param 
in v1. do you prefer a private flag because the flag is per netdev ?

simplicity wins for me, let me investigate properly the impact, but it 
will reduce code for sure.

will submit when net-next will reopen (sending to you privately before).

pw-bot: cr

