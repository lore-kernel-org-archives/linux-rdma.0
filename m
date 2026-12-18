Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797631814;
	b=FnY1AYfvh4ANEC2urSD2Rsjsqp0sAW9mPb9TwqJ5/AAaTjOMXdcU6sGpgfyFuiXq1G3g
	 vrpmfgvI8as82zqsebRWHWjnWfgBTnwao39HDa1JL7WIYeBgRbFerlausZteJhjiYfD3I
	 gjbj/uSmylvTg2Aaiz6Yu8MYE+ikyFm5NGjhpelGXLhWFoZOxLpn721NF30CIFrVZAvRP
	 Ucy3UpyZmPJ+Zfxx2mCWZg+HorIyrprYexaxDLh2PLuZTIcY4kzfWZyxIGlI7MLvYUhYr
	 cmrV4T36fFtOiGEO6XYYCTZ0ilR5NseybB9rPdhhrN6xPztS0GTGdwJGEToEl2qyndA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797631814;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=txFLmsDy1CSSfRjUyYaaLnnIqHIaWbjR9PhyiOtwAFc=;
	b=EpGUu7xR/cbfyhnhcgsdd3fqz9E1hRvu4ZkGY+muEWGcmCvhXqoUVk7W+V13fJfinL/A
	 PEv5ZEstyYym59tacTEFVug+rjkzebA2xTor4JIJgKXD8q1tivNEGzcfjZd9WwTnkkibk
	 aqhjqgV4MN3z1Xk/FnRvFdC10T8g2W+35B9AG/gAm64neIT+TmRdTZaR1Q0DJ8CdnfSvN
	 QVTmCz4jOST9YJPWYUNYQuSvCFHp1zqkbsRj3OEFnj35VC2OwzkGzJ7FtzIVHno2/Ovpx
	 0uvHUTYhBGa21SA3LSW1SCYqQKF+cmiXh1I9IB0OXCEwBORtbHWyBoxiJbjxLGnm9fA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NnUUKtM8;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 89A17606A333;
	Fri, 18 Dec 2026 22:10:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NnUUKtM8
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3DDD81F000DB;
	Fri, 18 Dec 2026 22:10:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797631814;
	bh=txFLmsDy1CSSfRjUyYaaLnnIqHIaWbjR9PhyiOtwAFc=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=NnUUKtM85P8jqhY8impkdbIhzAEI+VzM3QXoOeViGSur9Ifx0RiAqx1Ek9o6ykZ+y
	 nMGbxidnQfBOlnRIwoCzzlT7rJ8ahj7M8NP81McUL7qZBKAYsmf0oufyxdcYlKXzGN
	 KomP/tpsWnq9HZNQQwZCU9KNrcIvAEHMl8ysBCoYRR1HU+fZX1H7Qb0Pjss7dZbpOj
	 t8FMF/v5oGg2jhQIIuLosHHMgIF/f5r6/vsmZ8MQHp2jJeBIL5OciI72o4cSxeaCNx
	 gpXeWiPVQH2x9besyR9PtVOGECj+roGrjrQzgSYsCYf5Aahl8EEGFFoygarHQM7Hty
	 oLvpLo1W+gxAw==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 32CD8392ED5A;
	Fri, 18 Dec 2026 22:10:14 +0000 (UTC)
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
Subject: Re: [PATCH net v2] net: mana: use software GSO for skbs that the
 hardware
 can't segment
From: patchwork-bot+netdevbpf@kernel.org
Message-Id: 
 <179763181274.1981821.15604447789148396487.git-patchwork-notify@kernel.org>
Date: Fri, 18 Dec 2026 22:10:12 +0000
References: <20261212010807.1539551-1-hamza@kernel.org>
In-Reply-To: <20261212010807.1539551-1-hamza@kernel.org>
To: Hamza Mahfooz <hamza@kernel.org>
Cc: netdev@vger.kernel.org, haiyangz@microsoft.com, wei.liu@kernel.org,
 decui@microsoft.com, andrew+netdev@lunn.ch, davem@davemloft.net,
 edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com, weh@microsoft.com,
 kotaranov@microsoft.com, willemb@google.com, horms@kernel.org,
 stephen@networkplumber.org, linux-hyperv@vger.kernel.org,
 linux-rdma@vger.kernel.org, stable@vger.kernel.org,
 netdev-bot+sashiko@kernel.org

Hello:

This patch was applied to netdev/net.git (main)
by Willem de Bruijn <willemb@google.com>:

On Fri, 11 Dec 2026 20:08:07 -0500 you wrote:
> __mana_start_xmit() hands every GSO skb to the hardware, but there are
> two kinds of GSO skb that it can't offload correctly:
> 
> - An skb with a gso_size larger than the hardware's maximum payload
>   size. The hardware treats a WQE with an MSS of 0, or greater than
>   its 9K jumbo frame limit, as malformed and stops the SQ. The MSS
>   field is also only 14 bits wide, so a gso_size of 16384 is sent as
>   an MSS of 0.
> 
> [...]

Here is the summary with links:
  - [net,v2] net: mana: use software GSO for skbs that the hardware can't segment
    https://git.kernel.org/netdev/net/c/288e79bb9b33

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


