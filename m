Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797326863;
	b=zxo3QVo6vRwoZ0WcrzmJ91jB/6jXqQv4+x6LTrba/8WjJk/I80TZZNhRvkUqrtB/A7pZ
	 AWBvO2wEafF4Sha2ylMNXFOQH/d+rxM2lsrSmNxQ9vuMy5X1Syn3Eu094pme7FHRvWHDM
	 1eqeLKKZ30f0Di9XwLnAsApu02OgaCXJxTO7g6OAIpouBGj/8p2t0hGrYDbS6kAIw3zYp
	 dKcq3U7WQNdqJdAI4cI93dK7Tc5ab10RffQ8X80WHTqq73/yOMUvHyoF3iuqLhFPZ2Wup
	 GLBFsx5jYdbr03nEk+pD7dqlY3WSXVhob20p9rgJwK0HqkJIapCOailYKthULGj8ifQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797326863;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding:In-Reply-To;
	bh=cTH0dbmw/sHlvj6G/Cn/1DBnlyQlPiiEWMNnIMjSOPo=;
	b=afIdGQ7PTps3uFZ9yL6YJHSTixSE/d663ePO3sXvorCMg0BM+GzWGlEK/2kkm1bD0nnH
	 abeMduY/hQtk2SykIc8HjoReFOgILPHC436qIy+pxc84h+rQZjPvq+1Ym9jsyXeunRu0X
	 4ono+ibv3fWbDNnzxuw0UgHS9DYlsY2zAfrb2GcjS07diSGxhA9+lUy3gMiAqYJUAmEze
	 XI3tajpxpUFiP8ApHa8FN/bWy3nxIdxYCHhYMgoJpEgeKIO0hoPbY6x22sJJphxtLx+0B
	 S6GU4pFjko+Oejh9ehLIpWo6Piz4d7MqVv1DkcVZyrwhSo+yVIo+NrgOXUaL3XrAenA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VKXshHm5;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E03EE606A324;
	Tue, 15 Dec 2026 09:27:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VKXshHm5
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B32B21F00936;
	Tue, 15 Dec 2026 09:27:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797326862;
	bh=cTH0dbmw/sHlvj6G/Cn/1DBnlyQlPiiEWMNnIMjSOPo=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=VKXshHm5kD018A9H43GoMDbeCrdKYYsRrEqKg3tBCveeuVvDMainRmZqlt6gk/n7T
	 vfh2LizxX8aoWN4TxeJtSncfscRWR1I4A13jg3idI0C18vqMZI+BjlJxbV231TTzCj
	 GXIV10wVidZqGcfhSO5uoGLIz6mrRl74OQbqt7PlZ1bAypBBs9IXhGEyBHMHc/ybq6
	 hwFgRKMAeavRuxIZ0zC1yh8F0gr5Lmwh6PXfcPA+/9SY0CO9RhS9g6DT3gtqCh+jrs
	 VDLa0zjuO3kwcU7Qkw/c6X+zf6HAKzTXZMjn3KF6YWXVsiMll1EbDm9MicWdYqeqtR
	 OLySK9gjdRp1Q==
Date: Tue, 15 Dec 2026 11:27:38 +0200
From: Leon Romanovsky <leon@kernel.org>
To: Stefan Metzmacher <metze@samba.org>
Cc: sashiko-reviews@lists.linux.dev, linux-rdma@vger.kernel.org
Subject: Re: [PATCH 0/3] RDMA/cma: reject a pending IB/RoCE connect in
 rdma_disconnect()
Message-ID: <20261215092738.GB32164@unreal>
References: <cover.1796215022.git.metze@samba.org>
 <sashiko-outbox-245836@kernel.org>
X-Mailing-List: linux-rdma@vger.kernel.org
List-Id: <linux-rdma.vger.kernel.org>
List-Post: <mailto:linux-rdma@vger.kernel.org>
List-Help: <mailto:linux-rdma+help@vger.kernel.org>
List-Subscribe: <mailto:linux-rdma+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-rdma+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-rdma+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=iso-8859-1
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <sashiko-outbox-245836@kernel.org>

On Wed, Dec 02, 2026 at 01:02:23PM +0000, sashiko-bot@kernel.org wrote:
> Sashiko has finished reviewing this 3-patch series:
> 
> - Patch 1: no issues found.
> - Patch 2 ("RDMA/cm: add ib_cm_reject_pending_connect()"): 1 potential
>   issue (1 High)
> - Patch 3 ("RDMA/cma: reject a pending IB/RoCE connect in rdma_d..."): 4
>   potential issues (1 High, 2 Medium, 1 Low)
> 
> Detailed reviews have been sent as separate replies to patches 2 and 3.

Stefan, any feedback?

Thanks

> 
> -- 
> Sashiko AI review · https://sashiko.dev/#/patchset/cover.1796215022.git.metze@samba.org
> 
