Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798593538;
	b=SAit/5iUFK7ZZ370XwXVTccTz6rHfDrZNK3oO+ubsP9mvtJ79/07QVDnyRyBJRpVeFRF
	 G93TNM29LtFQchtTvwhhNVZGlhgPt2Dx0Vk7+g6XLzxPTJskdyneLzMGWbJr9MPr1K13c
	 QOXGdaTfNB1dfD9T+AKbavAl+arEfeTrzHtrzy+qoC7sNbFr+8AUVO0czMTdkvNAQWWZT
	 JZ/f0We+TA8rawpxsCTQNF0EsPIh0O9HmNagfB1tdeUFtthv7puSudhdncQiWmoGi+RnP
	 oBi9YDzXkmPj8gqTGvZYORwfISrU07/8CR3wLqDRkICg7N/FBZ/XJiRyJr1qmXzvgnQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798593538;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=yD3QdBH73xEJBr8t70uYVFoGwwsa0PB62hGCOSgYnSA=;
	b=zp8DRBRiyjhJD2UHuLOI8zuv5lWpCnD3GTqWn6V4lRIp03G+U5oLhnknrOVEHbd/dN23
	 0gY5O8dtrdaYcj70jQgCyr6oFEeXNPpzBoLXER1Z0N00lpmYIGSWmWkrZ5IlUyLSiISE9
	 6dAnIdppn+9SE4TkrwNa6kb3K3iSOxEqS49cUw5OdTzQZrzPzMzdzFAVcvEgMY+yTkWXZ
	 BI+zEstVw80aXyIslbuqQx0/0F2I0ftV9BcgR8At6L1Lkuk8I7AC8FTiFUGNKNTDlf2jo
	 +STVGPY73gDWTg8RhbwqdUtqjKU9J7sX5ig4Ft530yRF13soHrvzKyyZxsCai9TMSDw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TybKb5iG;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4B8D6606A31F;
	Wed, 30 Dec 2026 01:18:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TybKb5iG
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A40241F000D9;
	Wed, 30 Dec 2026 01:18:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798593538;
	bh=yD3QdBH73xEJBr8t70uYVFoGwwsa0PB62hGCOSgYnSA=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=TybKb5iGu+pSEyqgpt9h6P48whJWfPI1K08ru6x3HfXsdJsYlQyIiy2+c7Il36TKG
	 zzM9lc8y+6fuXSKfTOs38tN5+LqDLnThf7+i1i5TBqQQVyESbbBDNSJ8JHhXbYwPVJ
	 KgMgfK4OIfVcsQKjRh5K+4xFoutO5A/8GykoR17PaQJkAUHWXg028q8wxBr8j605bc
	 myQi9yB4oMGcmVLGxNzVFb7Tt6ckK0I4oqM6MLEGH7rCoisHE9rgO+jp1TiWSFLVHt
	 RdAinJWN6xp56+xQSCr5Tjvx18coEAqPXJqJhXZhBwTiqaxjMFdaQvsWCdTwiqDZun
	 qQsCo1lEEpOKg==
Date: Tue, 29 Dec 2026 17:18:57 -0800
From: Jakub Kicinski <kuba@kernel.org>
To: Tariq Toukan <tariqt@nvidia.com>
Cc: netdev-bot+sashiko@kernel.org, andrew+netdev@lunn.ch,
 davem@davemloft.net, edumazet@kernel.org, netdev@vger.kernel.org,
 pabeni@redhat.com, willemb@google.com, bpoirier@nvidia.com,
 cratiu@nvidia.com, dtatulea@nvidia.com, gal@nvidia.com, leon@kernel.org,
 linux-rdma@vger.kernel.org, mbloch@nvidia.com, roid@nvidia.com,
 saeedm@nvidia.com
Subject: Re: [PATCH net 2/2] net/mlx5e: Fix features that should survive a
 profile change
Message-ID: <20261229171857.2732ea4a@kernel.org>
In-Reply-To: <2c99cf74-41c1-4b29-a75f-305a8d4ab4a7@nvidia.com>
References: <20261221094359.3187621-3-tariqt@nvidia.com>
	<179797585873.179043.7900298962082861973@kernel.org>
	<2c99cf74-41c1-4b29-a75f-305a8d4ab4a7@nvidia.com>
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

On Tue, 29 Dec 2026 10:54:33 +0200 Tariq Toukan wrote:
> > Should these two features also be aligned with the rebuilt flow steering
> > state, so that set_feature_cvlan_filter() and set_feature_arfs() get
> > replayed?
> 
> Both gaps exist without this patch as well. The patch covers the 
> features whose configuration is kept in priv->channels.params: LRO, HW 
> GRO, RXFCS and C-tag stripping.
> These two keep their state in the flow steering object.
> 
> We would like to keep this patch as it is, since it fixes the LRO case
> that was reported to us, and to send the flow steering part as a
> follow-up fix.

Alright. Given the holiday delays let's just ship this as is if
someone is waiting for it, and please follow up.
