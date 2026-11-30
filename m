Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796068348;
	b=h9kAPplp8rQnQv06gUjPi3QPny9QoI5HTyhBacyRqvOEBuOi24xp9AY6pQWvrGOnXYPC
	 /9zfkef0FhHwwoJb0aVcnh80EwJF9UJo5I9tMadE+BXYIEwbNSAIaI3EI+xgOAYD5F97U
	 aGg4c6T4qUcpAo0QL65nDzQrG1fMKjq8wbG5s3cKbGXtAwftcQtJv0w+2lAei5ycQqDbY
	 PMOs8wRThkIZg+zjEOqm62BRrNdcQ04eUg7WhV0OH84KOTYdymE1VDstJm5qrctgx+ZdG
	 amYMkGW37n9COrWvdyJZKDp+KLVinCstAqaHySTO7EKM22R1OGbANDs5EopV9ivYHZg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796068348;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=w+AQbpaIFmi1TWDe+xslsSnLVX1f96kV+02J6yjfVXs=;
	b=It5230DQApeLDGjKkYqH/e2RRDE1aJYSYC6UxuYREj5LQDsJ6JWAAv6uDTQ3/tsBII8d
	 LqYbZ4JX3BmCz7X11sGrNg6dOtaCyNq68NP8oLA1CbTMJlTzxPKOJSFKRsBeOnIU8V8sF
	 ZeoTwFWjQkkKcpdpc10z3oVL2mgzTGRtEg/juL8v7W+ib8Fo31zDUHoFvhFZ6nMGyVe9m
	 /yTv+hYUmgmSKbM1/sZmu3FM5+Pr7Br6cy3eM0kJ/oO3qffDlIpcRPNFoeUJWgpZBQKn3
	 w8CYAmN9qhVNL/dOilVTd4a7oKhSMw1USldmn8Bh1IY+4W3hxVa+7yHVxvZs8Tc5DUw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IoNhzhBS;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E3763606A320;
	Mon, 30 Nov 2026 19:52:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IoNhzhBS
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BBE081F000C1;
	Mon, 30 Nov 2026 19:52:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796068347;
	bh=w+AQbpaIFmi1TWDe+xslsSnLVX1f96kV+02J6yjfVXs=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=IoNhzhBS16Tf22bDvlSpwVp0yH8vBRTatG6oDuTUj5IsbMV6oCcxnc9FefHZTfoKU
	 pYBYx80w2fB5sDIccnuW8cGZXiztNY+PZe8b2XYfwVABTgafBJWYlRPk9ik/Vv6zTu
	 IQp9kWSwNygOUDu7h1hqCF2/MH40ysIFxQcHRkS3ANog/9uaBDLXrGAzx7ZrCPddWI
	 r/auFOnwJZiyjhIOjueAZOUjnKUcachuzp/0Tx1u6Wlb1e3Uw6G1NHLISIOmtMB66O
	 +bOA7llncTrpWXaYcbgwK5r1DoB3Xz3fEm3c5/st34PoIiaKbFnRG2pBL7b8IAeLEO
	 Ua5qaOLBN31Rw==
Date: Mon, 30 Nov 2026 19:52:22 +0000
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
Subject: Re: [PATCH net-next V2 2/5] net/mlx5: E-switch, match master egress
 rule by vport metadata
Message-ID: <20261130195222.GG804035@horms.kernel.org>
References: <20261120075959.2533702-1-tariqt@nvidia.com>
 <20261120075959.2533702-3-tariqt@nvidia.com>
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
In-Reply-To: <20261120075959.2533702-3-tariqt@nvidia.com>

On Fri, Nov 20, 2026 at 09:59:55AM +0200, Tariq Toukan wrote:
> From: Shay Drory <shayd@nvidia.com>
> 
> The master egress-ACL bounce group and rule matched the slave uplink by
> source_port + source_eswitch_owner_vhca_id. Virt LAG master cannot match
> that way; it must match by vport metadata (reg_c_0).
> 
> Virt LAG only supports MPESW, where every uplink has a unique metadata.
> Hence, use metadata matching when LAG is virt LAG, and keep the
> source_port + source_eswitch_owner_vhca_id match otherwise.
> 
> Signed-off-by: Shay Drory <shayd@nvidia.com>
> Reviewed-by: Akiva Goldberger <agoldberger@nvidia.com>
> Reviewed-by: Moshe Shemesh <moshe@nvidia.com>
> Reviewed-by: Mark Bloch <mbloch@nvidia.com>
> Signed-off-by: Tariq Toukan <tariqt@nvidia.com>

Reviewed-by: Simon Horman <horms@kernel.org>

