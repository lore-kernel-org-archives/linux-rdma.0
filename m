Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797638899;
	b=gaWLxhCIhZ/1wZx691SI6CaU3+pTLjSeiNsGKZAAlUUWDvihPHRAA654AK5+JSukFSn1
	 JSKkP9bF6zjD5RWIALgEtBOC7TC+ETaOB+WLJr4jl4lm2/GhE+q3W9eAMs+JVwlv5vu1v
	 GjcYyB+gCngXHkwHfSejo5T5HRPgl5K1prbJjUgoYfq1HNjtT+dwwUq496k2lVWakY4NF
	 PKNXmClpsdnfEKTe/rzRGVBgLltoUgE7r8ro9qhFCB3YdDvVwEaviRsQC0HUcPLNUPIQQ
	 kqPxivdWQR6ZbKsOq/lGdSPatXPxUGgFrn/WayIMoASnZNRRYwf/JisqPOMkM9aiUsA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797638899;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=xKdau+3vlHGcHC2qfBMf0ksYRIuAUj3bUcH//0L3O3w=;
	b=cXH+M95S5lXlepXwxpuHJykRw1pVSCNO85k8BSfgmaU+WrAJXhKGXFvC4BTtnof6h5yV
	 kl0X4x0QOFxLDq7455c66Y2w0t2mOgAxrc/0eKT5j3KL0GxaoBv8IUBh3IIiz4c9PT/2T
	 +NP0u7UuHl6VJ+6zW1zPH2tKUN7ovwFLek5hTUz0yTLjCHiXd15UQdUWpTxa49o3aE2kH
	 40pVwzaCoeGRthSkcmNuVC+P6MPKxsd9mV8DzIwzSbH2F7MMya71TSgSsoNJEpDSuziNA
	 JNK1b6HWcR93Jc0FU1OD9LOsMVXtH3JtCzs/XwYA92kVeq3vPGCHzFDInogt6BL0cig==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=i6D29Str;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A0867606A32D;
	Sat, 19 Dec 2026 00:08:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=i6D29Str
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EBF341F000D9;
	Sat, 19 Dec 2026 00:08:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797638899;
	bh=xKdau+3vlHGcHC2qfBMf0ksYRIuAUj3bUcH//0L3O3w=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=i6D29StrMGB7rLTpSrUNZ0CafiQ8Nn4avPBNzj3xxH9ziEHFQvLG6OduzqUOEmcYN
	 LhR6YHWEPefB4fHD4qtSiH38kWSIDtL6WgI9n+9JeIEU+4AnyNYNaHEv7+WmrNJcp+
	 9bHWqkwNBIB7azBGOlTCqtYefj26LGSGP5fpWeeFrDpg/+XTSSpEAPwarKMGm+vaLj
	 6GWNc+QN6ClJkm/SuKmgeLG1xd0CFgZV8827oF3t7cK6wnf+PSuCn6JolPaLUCLoW5
	 b7i1aiOKRwupN+cuNE5U+gnp9hJf7a5HYoWQI17ykAwzlvGm8BBy6vvb5RbjZw3pcI
	 gilYrfPK7yUMQ==
Date: Fri, 18 Dec 2026 19:08:17 -0500
From: Hamza Mahfooz <hamza@kernel.org>
To: Jakub Kicinski <kuba@kernel.org>
Cc: Willem de Bruijn <willemb@google.com>, netdev-bot+sashiko@kernel.org,
	hamzamahfooz@linux.microsoft.com, netdev@vger.kernel.org,
	haiyangz@microsoft.com, wei.liu@kernel.org, decui@microsoft.com,
	andrew+netdev@lunn.ch, davem@davemloft.net, edumazet@kernel.org,
	pabeni@redhat.com, weh@microsoft.com, kotaranov@microsoft.com,
	horms@kernel.org, linux-hyperv@vger.kernel.org,
	linux-rdma@vger.kernel.org
Subject: Re: [PATCH net-next] net: mana: add UDP segmentation offload support
Message-ID: <032ddd4e-b7be-4ee4-8a98-0aa678c7b22d-hamza@kernel.org>
References: <20261130231409.2567518-1-hamzamahfooz@linux.microsoft.com>
 <179633972649.3146.6197822221634880833@kernel.org>
 <axLEffyjtC1WK3H3@linuxonhyperv3.guj3yctzbm1etfxqx2vob5hsef.xx.internal.cloudapp.net>
 <willemb.26f7b5c35a3c1@google.com>
 <5a5c8ab8-a2d2-46dc-90d4-7609b2526e25-hamza@kernel.org>
 <20261218155153.7ffb7eec@kernel.org>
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
In-Reply-To: <20261218155153.7ffb7eec@kernel.org>

On Fri, Dec 18, 2026 at 03:51:53PM -0800, Jakub Kicinski wrote:
> On Fri, 18 Dec 2026 17:49:47 -0500 Hamza Mahfooz wrote:
> > The prerequisite fix is in the net tree now (i.e. commit 288e79bb9b33
> > ("net: mana: use software GSO for skbs that the hardware can't segment")).
> > 
> > Hamza
> > 
> > pw-bot: new
> 
> Not how it works. You need to repost, and in this case after new year
> once net-next is open again.
> 

Fair enough, was just trying to avoid churn, didn't even realize that
net-next was closed.
