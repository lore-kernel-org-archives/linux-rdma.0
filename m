Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796068384;
	b=tViQJsSx0EPs6ALXh87/M3rjQyxw4rT0I7U7L4fDGI2loHgp3PMNnPCZR/aHQ19D7BXr
	 /A0FWJaekGROD0CGG5A6HERu3G9B/SrU5IZf3qkA3w8VGGsMUNtyJ+PGNu7Pd2Lk8IMya
	 1uj3WYBch4P+ZtR5STHGZP+bxAP3O3j/3aNmcj/HDgPzT6DTvi8DvlvNlClEEKK/kD2if
	 sP3mhYfGd6+u01JUyEZLId/imvl0rXWeH19Wg/THDbY/00VJv759BzIW9BlRQN9lvPyMV
	 qWxAm44JKTxgHl61ulGqfJiwZ2XJ58TtOAiJPhaCrhSe/XNuLphguoBStNAe9UJVOeg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796068384;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=50r6xVMKlVyxugtTdz1jk2m1BsbBWZukwwSQp9A8fJs=;
	b=E0QpVVLz8KFmgW7syhtUEbPdGwk7tn7ZzGa6OJV6gp5SE0jqVv+OAHnta9pT/TTqYEKO
	 WwafUnhee1xBsHR10o2JKiC4W7zPonWhfOEr5MS/B2BVTKcRfXRNzwBMCGQHZZBIDZDLI
	 inL5/9Q0xqhOO6vtd72zyY3J3qVuAo7S1C1AZeqZYIzfmHjugRuBBoX+E/e8jS/FTLCa7
	 5kiNXzA5bPa5N5Ewb3aRN7WcU+wGSq1nVJakA9wLn9kobX/Ek6CPnkztuDzmXg4T6J/m8
	 9zdhJiLhXoTYRdL6eKuSAm0kmhdefFtWTMFkyZGzmHjLjP1gz2fYBZtqHQuU7J4JlnQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IDLjTL7a;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A42F4606A325;
	Mon, 30 Nov 2026 19:53:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IDLjTL7a
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5D82C1F000C1;
	Mon, 30 Nov 2026 19:53:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796068384;
	bh=50r6xVMKlVyxugtTdz1jk2m1BsbBWZukwwSQp9A8fJs=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=IDLjTL7ah63b4PU68d5KOKlaVIpXWiBKV8LzuVBCwavAEHIG6zFF5yL4cIm6lAJB3
	 liwcvVnJJeL27Zje4qmqm63mcepwAdfy3QW4wnLQV77Ql9EtrvrpCYR+K06MsSUfnK
	 GxS1c3CrJTC4kCVOp9iyOxdMF2WDpt+XCg8/h/XoIRu7hK63zpE9tApVB1KSua5ilc
	 qBgh0DolTPDW530ODHpatiLlUXTb2W8n5PTHpPP+1AHXS+O8fvR5HA36HbqSJOcwo3
	 eDWiJYYElegsaLiyqR7wulxF+ZlksY2MlAHw2kD7jY+k2ZT7LB+OzKfy6AlCfy3m4+
	 p7dU/aVIHIfFQ==
Date: Mon, 30 Nov 2026 19:52:59 +0000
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
Subject: Re: [PATCH net-next V2 4/5] net/mlx5e: Register eswitch-manager
 VF/SF self-port with switch-id
Message-ID: <20261130195259.GI804035@horms.kernel.org>
References: <20261120075959.2533702-1-tariqt@nvidia.com>
 <20261120075959.2533702-5-tariqt@nvidia.com>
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
In-Reply-To: <20261120075959.2533702-5-tariqt@nvidia.com>

On Fri, Nov 20, 2026 at 09:59:57AM +0200, Tariq Toukan wrote:
> From: Shay Drory <shayd@nvidia.com>
> 
> A non-PF function's self-port (its own uplink netdev) was always
> registered with DEVLINK_PORT_FLAVOUR_VIRTUAL, which doesn't carries
> switch_id. Consequently a function that acts as an eswitch manager - a
> VF (or SF) running its own nested eswitch - exposed no phys_switch_id on
> its uplink netdev, so it could not be grouped with the representors it
> manages.
> 
> When the function is an eswitch manager, register its self-port with the
> switch_id taken from the system image guid. The uplink netdev is already
> bound to this devlink port, so phys_switch_id is derived by the core,
> and the managed representors - which stamp the same switch_id - group
> with it.
> 
> Signed-off-by: Shay Drory <shayd@nvidia.com>
> Reviewed-by: Moshe Shemesh <moshe@nvidia.com>
> Reviewed-by: Mark Bloch <mbloch@nvidia.com>
> Signed-off-by: Tariq Toukan <tariqt@nvidia.com>

Reviewed-by: Simon Horman <horms@kernel.org>

