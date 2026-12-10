Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796869820;
	b=kpS6Ln2WS9j9cncJLZvaKbtV9ELEqzmUR50YP4voMTweXgRwy0GoYgrmEOTQ32HREz8f
	 pxN1zmmifviCb7Dy3n7Ku216W9So377a2RikDL7iB4NPTkLVC1x5Q1RVEx7tio2qgVag+
	 lI5V1kYY4P48EfbsJvuM6ytsR0t/PL5cXugdrpeh5zg9je1TcsYSChB20/QNJ3JNhnVJe
	 JTv0k/GzMtijVcGrR3itIluxPISCzkWuFETTFb4Saqp32bgxw45Fm47HDLHNP7ccRRreB
	 lYkYCMsUWa0NDUiWMxi4EvwlxrChQJlW53NmhdrzXFPft+LKw5ftLWInglANzy55OWQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796869820;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=0zkpk7oEQQcEeLHypFyDApc9Ix+TxdVHw4raud1BRiw=;
	b=QSLl+6D93KBu5DAPhNK0UjViIpwYkh2507tMprbuVn8MYStb/YtAAkx2vuAFqGS7cwAZ
	 k49c+oT1mkDgYIdiqlyzm3tsvMc9bekV85n473o/ugpPBv+Z7AOhqtP1tEIMeT9uuFlsd
	 vP7S3tWn8ktWYq4FBW3HNGvHp4Aa9hXNu4aa+eGO49RcTmSbJbWresETpZyLh6qhN1taO
	 ZRn7R0BmBky5KpmGtQoJ9E83ofqkJ2zeCKZJIDjiVqgvrPYOBXnVU6faUOalK++PONquP
	 CyZONeXWqUBe+KLB0sW5XoXJHZqAbpMVDgNmuuCwM/zzlyFfhn+sGUZf473mzJ6BRtQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Xzudb0TK;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 11D04606A695;
	Thu, 10 Dec 2026 02:30:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Xzudb0TK
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A176C1F00A12;
	Thu, 10 Dec 2026 02:30:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796869819;
	bh=0zkpk7oEQQcEeLHypFyDApc9Ix+TxdVHw4raud1BRiw=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=Xzudb0TKpdggQ/LcztNf6TSbG2t+vYnp0X4CcS9nm82AdDHVmHFlLxiHk1er4rqqI
	 TVb5olSnQ/6pOZqbRmEbEDuWlCjmdXItJyeu3LnjteMBgTqxUwIJ65tGF5INGMBit2
	 wXn99p0HjiShpNTSa3h57/JjpLGBBzV87bxoSaVXXvebUqMOyDu4gxPtGvbTUfrYcs
	 T27t9ytGS7xcBLrp1I9JB/oAIbJqTWQa5TGXbti9l0CPd+IHMBAQWKzUkH3vnXo+16
	 //H4H0wPy3Q9o4z+GPXySiFqr/ZkJ24BVe5NdvoGjZWWWBlRJ16FXpofnyHJDpt4cg
	 PXLEqJfFc81Qg==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 96BFF380AA5D;
	Thu, 10 Dec 2026 02:30:19 +0000 (UTC)
Content-Type: text/plain; charset="utf-8"
X-Mailing-List: linux-rdma@vger.kernel.org
List-Id: <linux-rdma.vger.kernel.org>
List-Post: <mailto:linux-rdma@vger.kernel.org>
List-Help: <mailto:linux-rdma+help@vger.kernel.org>
List-Subscribe: <mailto:linux-rdma+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-rdma+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-rdma+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Subject: Re: [PATCH net-next V2 0/2] net/mlx5: Expose SW RoCE monitor counter
 in
 vnic reporter
From: patchwork-bot+netdevbpf@kernel.org
Message-Id: 
 <179686981814.2773679.10592480335988412809.git-patchwork-notify@kernel.org>
Date: Thu, 10 Dec 2026 02:30:18 +0000
References: <20261206184509.892910-1-tariqt@nvidia.com>
In-Reply-To: <20261206184509.892910-1-tariqt@nvidia.com>
To: Tariq Toukan <tariqt@nvidia.com>
Cc: andrew+netdev@lunn.ch, davem@davemloft.net, edumazet@kernel.org,
 kuba@kernel.org, netdev@vger.kernel.org, pabeni@redhat.com,
 willemb@google.com, cjubran@nvidia.com, cratiu@nvidia.com, gal@nvidia.com,
 jiri@resnulli.us, corbet@lwn.net, leon@kernel.org, linux-doc@vger.kernel.org,
 linux-rdma@vger.kernel.org, mbloch@nvidia.com, moshe@nvidia.com,
 ohartoov@nvidia.com, rdunlap@infradead.org, saeedm@nvidia.com,
 shayd@nvidia.com, skhan@linuxfoundation.org, horms@kernel.org

Hello:

This series was applied to netdev/net-next.git (main)
by Willem de Bruijn <willemb@google.com>:

On Sun, 6 Dec 2026 20:45:07 +0200 you wrote:
> Hi,
> 
> This series by Moshe adds the sw_roce_monitor_matched_packets counter to
> the vnic health reporter diagnose output in mlx5_core.
> 
> Patch 1 allocates the QUERY_VNIC_ENV output buffer dynamically, reducing
> the stack usage of mlx5_reporter_vnic_diagnose_counters() by 520 bytes.
> As the function can now fail on allocation, it returns an error, and its
> callers propagate it.
> 
> [...]

Here is the summary with links:
  - [net-next,V2,1/2] net/mlx5: Move vNIC diagnostic counters buffer off the stack
    https://git.kernel.org/netdev/net-next/c/c62c5a2bba38
  - [net-next,V2,2/2] net/mlx5: Expose SW RoCE monitor matched packets counter
    https://git.kernel.org/netdev/net-next/c/982649b3bdaa

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


