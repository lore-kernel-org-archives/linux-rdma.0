Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798620942;
	b=UBTsh6OhEsqJnrIRm0YUNJtOj/NpY5XgtnqVTlZGfMR3qnTP9AAuO7mWGoFfFberCywU
	 0EVqPJaoYL3F6uIJREFUWcPc28I7IQCfYBfuS8z0Y7nbB62f9NxoLOdSpkG28B/o+g3qC
	 INmrTrYeOzBc7ylhJjO5aHiZ6ohnQv5dlRYwsb5+nqYDJ3+RP4tNA3JgX/BLHx3O9B0oZ
	 Eu4n4mcfHm8lejj9laEs5OaZXV125Jl5Y0Bj2zC5GXPMni82UAnDwmJ6Pp6XqPupnGlcM
	 d7r9OEh30WCCuzr9nHYbtqJMIvxNuHg2v4BPjmHL0JkdndwIRZWUk0+Ilnozrjj52KQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798620942;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=nFFGiYUK4aT9ATMi/dOMAVQVZ929/Uj1wTGbs1awpUM=;
	b=geL6sRUh1OfN7eu3SFY4EYncrKvN4gtLQrgiI5lqbVAKRAtSsoV79Fte+m4NrxOzDL7R
	 avEvxhmcQyW8KKaDngp226FdhzCSm6jehQ3dDm81z/IF9WFZXDN7bYHFsPUE7yu+6jFId
	 u03em568z8UdiGmr+eQuSbOjlRmTLcHxw0f50uH+v8SiUB+3ZIDuGLQfJ9fe5JQsPWf1m
	 sWC+yia0jfhGQxzCEchEixZ6ABrEKRYjiDxN7C5Bvd40d6veSm0EwYj8axJJp4oHbaePi
	 xff11qe0x0u0lqBoY1NMKyL87na4ao4gCV0tGAaj0QKABmoHgFyQt+fbMA3pVef0ujA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oSxXPRCV;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6F9CB606A31F;
	Wed, 30 Dec 2026 08:55:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oSxXPRCV
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 975AF1F000DA;
	Wed, 30 Dec 2026 08:55:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798620942;
	bh=nFFGiYUK4aT9ATMi/dOMAVQVZ929/Uj1wTGbs1awpUM=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=oSxXPRCVwfoeVcL8vOpKBIWioVadXSuz1qj0FNphUsozjrFIo5+9FMwoMMxDc5olp
	 n1m21oe6iS6Acs2E2vI3uY98Eb+J+ZB2m8UzisktSYmc4S2uKF2nVqcp/nySGfITwL
	 2QqxN7kLiUVeCEjh5GE7IOKMToNdh5qP0CVo015IU6oufQsd+ewKHps2gPkuhClQp7
	 C1SuJ4QwT5J7FJeJg08xHYzpeaMMcn6HvnZ2UpRwfnp7vkI6mCFnB6MApVVUNTGZi1
	 ATx8CzPHfODgAJteqQWo/XBxZH1ENVraxrQ+TXRYIPF5EC+F5y0HbZBlvjTnICf6kn
	 XQ/TtHK0PlY4A==
Date: Wed, 30 Dec 2026 10:55:38 +0200
From: Leon Romanovsky <leon@kernel.org>
To: Ziheng Wei <zihengw03@163.com>
Cc: Jason Gunthorpe <jgg@ziepe.ca>, linux-rdma@vger.kernel.org,
	linux-kernel@vger.kernel.org, stable@vger.kernel.org
Subject: Re: [PATCH] RDMA/nldev: avoid NULL netdev deref in monitor error logs
Message-ID: <20261230085538.GH20225@unreal>
References: <20261227095433.1926044-1-zihengw03@163.com>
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
In-Reply-To: <20261227095433.1926044-1-zihengw03@163.com>

On Sun, Dec 27, 2026 at 05:54:33PM +0800, Ziheng Wei wrote:
> rdma_nl_notify_err_msg() looks up the netdevice for attach and
> rename monitor events and prints netdev->ifindex without checking
> the pointer. ib_device_get_netdev() returns NULL when the port has
> no associated netdev or port_data is missing. The sibling helpers
> fill_mon_netdev_rename() and fill_mon_netdev_association() already
> handle a NULL netdev.
> 
> rdma_nl_notify_event() calls this helper from its err_free path
> when filling the message or rdma_nl_multicast() fails (excluding
> -ESRCH, for example -ENOBUFS when a listener sets
> NETLINK_BROADCAST_ERROR). Because the helper re-looks up the
> netdev without holding it across the notification, a concurrent
> detach can leave it NULL and crash the kernel.

Please reproduce this on an unmodified kernel and return to us.

Note that rdma_nl_notify_event() first checks whether the netdev is valid.

Thanks
