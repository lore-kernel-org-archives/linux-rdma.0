Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796068401;
	b=4ZviqHg5QOW8shG6VnHQHA3DCk3DJLdGRp7gnrPdiO61hMLyUW6w17PlzigCmFzGVY9y
	 w4c1ubXr5mpsjutdlj1aUShIiB+SuBt8sagNRCb39Sz8urGlAkYD79wSG1UdQix7ClGJf
	 cU3QPPtVTVU5ePkcELpPUtfnwP4Gkpxeh5yWh4VxERMT6LyE4AksapoW8EqbaFseqYNpJ
	 zuQVH7Cu9ogL/J2+1zNktpp96S76eHiCDRlLvjhMtCjcVDj3GEnrScb2M1EHxWL74dPT+
	 Olgjab+NS7Eq+sHUxzHey+/2JtixqgpgkbBMkaEV7sqzFeEgK44lWyjOltJOegDft4Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796068401;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=o76cAHQBYFVXg+DEggK6eIDMj6pjZ7QopE1oxMQPNvM=;
	b=TCP4fXPKYlAIzR/cPiGmA35rM3uuUKJvZbEih/Gr7fjZ6Rn9cDxjbzjsp8A5bZLghaIN
	 g5YNgVSX3z+O+bmO5/MhTx4wYWCD2ZxN6R61HmZMn9vQzN7Dpa8z7D06yNVFo/W1D2Gls
	 CfPhidKl2KxqWWwSnnQVSqQTkqh+IcWlVEHyoMXfi6h4JVn7O+f/ztacHImKwLWrEMSdg
	 j+p6lwcssqF5Bawc0qg4oHr7Px4a9rYAWb/BFbtQbulD0db+fLYjIE0GPovuuk6imm9fa
	 aAqmLmInWXXwT302JM7RWfnQRS+up3QyS74Y0axEa5yOu70kbBUL36mSW5upfNzNgxA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZyKOVrBZ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8C67C606A32D;
	Mon, 30 Nov 2026 19:53:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZyKOVrBZ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E7E991F00924;
	Mon, 30 Nov 2026 19:53:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796068400;
	bh=o76cAHQBYFVXg+DEggK6eIDMj6pjZ7QopE1oxMQPNvM=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=ZyKOVrBZJMxnUv2QCU8tOIKwVTzqcwhxJjZXAcj2VCMJHtSwrFuGiS1t9FTi6qUx1
	 CHmWmqe1LVgStM8hQ8xKD6bwiiA/SFwJc5c/AarkymKkvwTT8wW/KYUK+jQCR7Rolc
	 tseRXaeeDPtVH3vo/mkm4dlaVPxrRmTnh5wRmqz6XVdNhi8sisFG87h852zGNa/vem
	 mV5rFHR8/koOS8CEgE8czR1LJDeEpi+C4OFnVTU8vBfu+86nMOj3J0RETqQiTzz50V
	 /BQUb84jSYkAJfc++Frv7feJ47B7lfFsjuoW1BdKqior3zQMfolLpVrhZNc5gDsXHY
	 ITjDANa/LMIpQ==
Date: Mon, 30 Nov 2026 19:53:15 +0000
From: Simon Horman <horms@kernel.org>
To: Tariq Toukan <tariqt@nvidia.com>
Cc: Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>, netdev@vger.kernel.org,
	Paolo Abeni <pabeni@redhat.com>,
	Akiva Goldberger <agoldberger@nvidia.com>,
	Gal Pressman <gal@nvidia.com>, Jason Gunthorpe <jgg@ziepe.ca>,
	Leon Romanovsky <leon@kernel.org>, linux-rdma@vger.kernel.org,
	Mark Bloch <mbloch@nvidia.com>, Moshe Shemesh <moshe@nvidia.com>,
	Or Har-Toov <ohartoov@nvidia.com>,
	Saeed Mahameed <saeedm@nvidia.com>, Shay Drory <shayd@nvidia.com>
Subject: Re: [PATCH net-next V2 5/5] net/mlx5: LAG, enable LAG over functions
 that do not represent a physical port
Message-ID: <20261130195315.GJ804035@horms.kernel.org>
References: <20261120075959.2533702-1-tariqt@nvidia.com>
 <20261120075959.2533702-6-tariqt@nvidia.com>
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
In-Reply-To: <20261120075959.2533702-6-tariqt@nvidia.com>

On Fri, Nov 20, 2026 at 09:59:58AM +0200, Tariq Toukan wrote:
> From: Shay Drory <shayd@nvidia.com>
> 
> LAG membership assumes every member represents a physical port.
> A nested LAG of VFs/SFs does not fit that assumption; its member
> functions sit behind a multi_uplink_eswitch and each reports
> num_lag_ports < 2, so they do not represent a physical port.
> 
> Detect this with mlx5_virt_lag_is_supported(): let such a function join
> the LAG in mlx5_lag_add_mdev(), and skip the MLX5_LAG_XA_MARK_PORT mark
> and the PORT_CHANGE event notifier in mlx5_ldev_add_mdev(), since it is
> not a physical port.
> 
> These function only support MPESW, and netdevs addition to LAG is only
> needed for linux bond. Hence, don't allow such a lag to add netdevs to
> itself. For the same reason, don't register the LAG netdev notifier for
> it. Multipath LAG is not supported either, so skip mlx5_lag_mp_init()
> and do not register the FIB notifier for it.
> 
> Such a function may report num_lag_ports == 0, which ldev->ports keeps
> as is. Report at least one port from mlx5_lag_get_num_ports(), so user
> would avoid divide by 0.
> 
> Such a function selects the uplink through port_select_eswitch, not
> through a TX port affinity. Yet once its LAG is active, RDMA sets
> lag_active, and mlx5_ib_lag_should_assign_affinity() then assigns a TX
> port affinity to every QP, bypassing the num_lag_ports > 1 and
> lag_tx_port_affinity capability checks. Make
> mlx5_ib_lag_should_assign_affinity() return false for such a function.
> 
> Signed-off-by: Shay Drory <shayd@nvidia.com>
> Reviewed-by: Moshe Shemesh <moshe@nvidia.com>
> Reviewed-by: Mark Bloch <mbloch@nvidia.com>
> Signed-off-by: Tariq Toukan <tariqt@nvidia.com>

Reviewed-by: Simon Horman <horms@kernel.org>

