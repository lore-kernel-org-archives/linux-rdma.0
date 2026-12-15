Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797348025;
	b=NZJWlXy5FxmGtxQE+/gluVkaTuwws9P6JWoljrWnpwq8QM6+lgKnbRa9RHj1xcdNM55F
	 q0mMGMF5FvXf7Mm9uSBAZvqDGbE3+w/7MJP/2oCvbSY8YJeAqiD8ibiSQTs1ZcyI/9u3Z
	 g1rK/HS2buIvLCuXDZl04o1R5mFK6O+mkfF4Jz7+3hMKKyL3GGWejFnBdgdV+NSlZZa2d
	 w1PHBm4wJsgIFkyCABNlSAiYqchvu2JIdAS8LI9sxGXh/M19fxLSjLQpgDZuFDiqshblQ
	 YERBFD9ewbpc0ovS4lOdpL6ogKuK1mv+QlLbrIp9edkcdW8RDqu7GWI14vx+bBLLl6Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797348025;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=29S7hZwQ+6EUDGqfly9ofcjvyYtx4YV5aVF/B5a2eK0=;
	b=RCDEKr6VoEtSNdG6BFzNrvHoSN4W4Pp3d4+Q419iZgBAP7FBMlh34qk+5fdVMvBzIsqX
	 Ild3AD+/7o00jZj/woiKf/vniddClKdPzMi9Jr3Qp7jdi9gPYODhi0tHaitP65OFmNFPX
	 RoYwGQy/1y9Kkz7W+I/EDEtQip8ZgIfLlc6lNDtK3LOErZw+4kSaXJUd/j1pgdRaxsTa4
	 8HeQCMom4v91taAGwWjuN5sLO/4tSjytZGCck6j2IidjFC8SuyyeWFaCG64Av+rKZ07PP
	 bpeUAthrQJWWuW1116RbRs7ADKKoNq8mUoFijLxOq2tP03AtlBTSa8cXuSQQy5p8zog==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lWTtlw5h;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 36C3B606A322
	for <linux-rdma@vger.kernel.org>; Tue, 15 Dec 2026 15:20:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lWTtlw5h
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 649E51F01564;
	Tue, 15 Dec 2026 15:20:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797348025;
	bh=29S7hZwQ+6EUDGqfly9ofcjvyYtx4YV5aVF/B5a2eK0=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=lWTtlw5hsFmv0C3Wy/TX2zCbDrMQ/7MgqOOHU7Dr+NhevST8VG9UsZe2J8te/aCb3
	 pFbk2j0zh8muk5Au0wci6VA0eojuCRfEJNfy6+wjpzZNeL7xZNdwfOwUhxCS/BgM1L
	 9CdfTHMfnGXc2vcBm6w6d4foOxwa0JNoD401HJXRbA3WItk+N8BwtzXfqgnVSli+wA
	 AtTC/m/EusYqmA5JtikwoBr4WHRTv9FrmFSzX0A+q+B1T4jFZGAI7CzzPC+2ki0vPY
	 0JWJTpUoRLcg2C6emABb0nfRjy9lnsoYVIae/47U0nbzBnT1MFhCYcci/xwntKK5bo
	 aH9J6cBYAVReA==
Date: Tue, 15 Dec 2026 17:20:20 +0200
From: Leon Romanovsky <leon@kernel.org>
To: Michael Margolin <mrgolin@amazon.com>
Cc: jgg@nvidia.com, linux-rdma@vger.kernel.org, sleybo@amazon.com,
	matua@amazon.com, gal.pressman@linux.dev,
	Ilia Kolominsky <ikolomin@amazon.com>,
	Yonatan Nachum <ynachum@amazon.com>
Subject: Re: [PATCH for-next 7/7] RDMA/efa: Add memory Completion Actions
 support
Message-ID: <20261215152020.GE32164@unreal>
References: <20261208163818.18476-1-mrgolin@amazon.com>
 <20261208163818.18476-8-mrgolin@amazon.com>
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
In-Reply-To: <20261208163818.18476-8-mrgolin@amazon.com>

On Tue, Dec 08, 2026 at 04:38:18PM +0000, Michael Margolin wrote:
> From: Ilia Kolominsky <ikolomin@amazon.com>
> 
> Implement memory completion actions and work request triggering. A
> memory completion action pins its target buffer, which must be
> physically contiguous. Enabling work request triggering creates the
> action on the device within the given protection domain, and the device
> returns the trigger id that work requests carry and an action handle,
> which the driver keeps for the destroy command. The core allocates every
> completion action with a single driver object size, so keep the work
> request trigger state common to all action types and the counter and
> memory action state in a union, and destroy an action according to its
> type.
> 
> Report work request trigger support, the maximum number of actions and
> the work request types that can trigger them through the capabilities
> query. QP creation accepts a WQE feature block configuration - an
> enablement bitmap and the offset of the action descriptor within the
> WQE - determined by the user space provider, which owns the WQE layout,
> and passed through to the device.
> 
> Reviewed-by: Yonatan Nachum <ynachum@amazon.com>
> Signed-off-by: Ilia Kolominsky <ikolomin@amazon.com>
> Signed-off-by: Michael Margolin <mrgolin@amazon.com>
> ---
>  drivers/infiniband/hw/efa/efa.h         |  24 ++-
>  drivers/infiniband/hw/efa/efa_com.c     |   8 +
>  drivers/infiniband/hw/efa/efa_com_cmd.c |  73 ++++++++
>  drivers/infiniband/hw/efa/efa_com_cmd.h |  31 ++++
>  drivers/infiniband/hw/efa/efa_main.c    |   2 +
>  drivers/infiniband/hw/efa/efa_verbs.c   | 232 ++++++++++++++++++++----
>  include/uapi/rdma/efa-abi.h             |  11 +-
>  7 files changed, 346 insertions(+), 35 deletions(-)

<...>

> +int efa_com_create_action(struct efa_com_dev *edev,
> +			  struct efa_com_create_action_params *params,
> +			  struct efa_com_create_action_result *result)
> +{
> +	struct efa_admin_create_action_cmd cmd = {};
> +	struct efa_com_admin_queue *aq = &edev->aq;
> +	struct efa_admin_create_action_resp resp;
> +	int err;
> +
> +	/*
> +	 * The command carries the length of the target buffer in 32 bits and
> +	 * the write size in a byte
> +	 */
> +	if (params->length > U32_MAX || params->write_size > U8_MAX) {

Please send a follow-up patch that moves this check to the caller. This is an
internal function, so it should assume that all parameters are valid at this
point.

Thanks
