Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796793636;
	b=VEx43LXNWsL6UzFaB8bnHMnrvjXN1w75FAiwytuSqPd3ZFEBfCD9Yg8ro9xjc3OuMVUH
	 kYFBl6vVoKXl0VacUeWvC3Nkw41KkKOzY4f2vSmoBIU+OG9kWjhI1z4iuof7YFv4GnZzl
	 QwvWuAQqNYCL3DuEwEPhaZCSUmAPBAL1eFMcuLreFLqhlyKnOftsBELIe/6vnguCag19/
	 QA0zZ9CC6xAsTYbX1pXyN/cDkk69dOZVqBwYLVk2BatEfGRpmAX2gK8pogn4Jrjymu/Pc
	 CiV1lHrnk9BJm+TdeiyLJlHdLOMIVPTLAF2+C/52ytxXDDcq/NqN/foft4zb7r+vSwg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796793636;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=n8qyYUqvPc5zzM2Mezz2A15l7CZ7qIkUvvgG/PVwfQY=;
	b=k0iHZAMJzX4otnEkds0AHjWv5B2Dmx+VnfZ7ORvMSauViuMLcpKYNCBrPDuaiH3g059S
	 B+eXnUMq+4hqCQXyAazUo2HpNah84K6XUsjoY+OelArajTaF3KMvM4VmuPo2ZPOgd6gJp
	 gZYF53vHBCQQbci9UH9pch5pduui98i3lP8Wr/TCiwDN9k6UIv0puG1YmIP6Tk+dkQEqk
	 s90pWu/6Ch9PUteXNSP84ExfDPj19nfp0AygN+BSNGEoitc59whUiijHQ6n4Xm0c3pdiY
	 Db+sf/ySyn1eIHJiZN0siwns0XTPsH05kXidWzhW4VTs+qHEQoWU/pWwwhXpyDjussQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ly+V4wem;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 179BC606A33A;
	Wed,  9 Dec 2026 05:20:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ly+V4wem
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E0DCC1F0092B;
	Wed,  9 Dec 2026 05:20:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796793635;
	bh=n8qyYUqvPc5zzM2Mezz2A15l7CZ7qIkUvvgG/PVwfQY=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=ly+V4wemuiu0sEY/9c5OCYZ0qBFHOg0gKdeVAIjCgU9RY4iWF/yh7vrhGDyJYFrio
	 7hyC2gjuCoqLj20QECIjSpdpyNP5QYJBmm6/p+qD1ajrrtji8eUT2aDDau46gl8Jqv
	 w1zDxPxdVV0uhhIB+GEmqgsFkmzBEF4wNpogv2mVBUrxmy0tL8i0Uz91j8JmRxp+TE
	 +oBLxkjX4Fv/zR2elAs9kFHq3RYDO3lywcGlaJflANQPbwlpxy7ogcMRRPIjQz1vNJ
	 Pm0zRBQJtbVWB3wG1RpTBfp5KVkmF9JMfJ6znfl9RHDK9BqFdKkgHrEcW93ECMYuma
	 RNaT0kUi7E2JA==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id D3C993808236;
	Wed,  9 Dec 2026 05:20:35 +0000 (UTC)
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
Subject: Re: [PATCH net-next V2] net/mlx5: E-Switch,
 Size FDB peer groups for asymmetric peers
From: patchwork-bot+netdevbpf@kernel.org
Message-Id: 
 <179679363439.1636849.89118044660763396.git-patchwork-notify@kernel.org>
Date: Wed, 09 Dec 2026 05:20:34 +0000
References: <20261203210604.4092532-1-tariqt@nvidia.com>
In-Reply-To: <20261203210604.4092532-1-tariqt@nvidia.com>
To: Tariq Toukan <tariqt@nvidia.com>
Cc: andrew+netdev@lunn.ch, davem@davemloft.net, edumazet@kernel.org,
 kuba@kernel.org, netdev@vger.kernel.org, pabeni@redhat.com,
 willemb@google.com, gal@nvidia.com, leon@kernel.org,
 linux-rdma@vger.kernel.org, mbloch@nvidia.com, moshe@nvidia.com,
 saeedm@nvidia.com, shayd@nvidia.com, udar@nvidia.com

Hello:

This patch was applied to netdev/net-next.git (main)
by Willem de Bruijn <willemb@google.com>:

On Thu, 3 Dec 2026 23:06:04 +0200 you wrote:
> From: Uri Dar <udar@nvidia.com>
> 
> The slow path FDB send-to-vport and peer-miss groups are sized from the
> local eswitch total_vports, assuming every eswitch that may pair has the
> same number of vports. Per-PF VF configuration (e.g. PF_NUM_OF_VF set
> differently per port) breaks that assumption: the larger peer installs
> rules sized by its own total_vports into the smaller peer's groups,
> which cannot hold them, so pairing fails.
> 
> [...]

Here is the summary with links:
  - [net-next,V2] net/mlx5: E-Switch, Size FDB peer groups for asymmetric peers
    https://git.kernel.org/netdev/net-next/c/e1ab594b82db

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


