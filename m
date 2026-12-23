Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797985809;
	b=M2sLMED1mQJovr/o3MiMo+HjlNOUUa/rcBj/hUnW/IGCs7xA7mes5TaU+ww+tcTLsXZW
	 VMCHlN8JHU25tEydXlURY5IFow0A9job+XPCcs4pxiVmEgIpIAj1F9mzhWrX5DOaRyOdI
	 +httbDlmluLZ/2lpFBdOchgJPDsA2Kt4+T3WXsWrLKNeq7X8yAGjJ7Pef+jhx2seYaFJh
	 dvVEYvntNyDzuLYfAEs3bTtRuq3pVjrappUMdCgf+Z1NgJTFEFXJZZv1J6yepsLumQ0wJ
	 8jAxo5KJ33FTT8RR3iXw4WnQjeTPSLwaIh3cS/GEpq64+YqOvL4STzeg/LowXY46lZQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797985809;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=F1IOJWq9Xrumh/+9BazFgOmA/7Ssrfd3R/UnfVRNNag=;
	b=1yMM6o0G1JDy2O9foju8iEGiyYieSETUNJLVx50RZjeBlizrF2XOZDDeEWzgxDN+ksil
	 d9EAN3Iw1nMVl8SfgYR7VfH9d7ae7WP5iHkoMJaThT3b1FoblK7lsKsxHisiOPWLsMvWV
	 9YcL/A2ottHoy7QocBTEJAtA5xfgEiJMpPieD2tXT4byb7e/mpb5VN7dcK8adNCMRS+/M
	 ITPoc8rMOHb0sCDngiAQoRAkDHieKZUCSfL6DWOQ2S4Sn1LhWhJD+oS+zriwlIlVPPKXx
	 IRRjhWA6YLmNFss86tlALkx5imhaGCgg7pbi1UOcleXNyVBQ/OrfcQ2D+nvrYR0RaVg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=U3Y9RFww;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 77389606A333;
	Wed, 23 Dec 2026 00:30:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=U3Y9RFww
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 004B11F000D9;
	Wed, 23 Dec 2026 00:30:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797985809;
	bh=F1IOJWq9Xrumh/+9BazFgOmA/7Ssrfd3R/UnfVRNNag=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=U3Y9RFwwkmg23CN+r7MBA1u5/a9gqyEVzeN1KLNMije7kx2Ex7fO7jKid6ifLvgCO
	 tmKs6oukhFyc1IZ/9GHTPEd5n3NP3M9w88i3rplFSkQr+rVrOC80Ztv+0Qw076gXY0
	 CS2sYCtvrjdFZeaxKOtHESVAdCa6ZwG1gTVP+gfkE8xlBca5TcPhOzT7X/dwP9TvFd
	 +OGm9z6t7SxOYKZO9ktolR+GUWpgjLhU/IjzA+rwaz5FmGwXIvSHiNOjgvm0tFzqJI
	 HdX/WwUMNsJkpTXyQSxP0rRrS7ew75+MbmGM6ZIZDM40JxMKAJws8OppCsrjKAIgGC
	 nnJglhzBjtTbQ==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id E9D933808236;
	Wed, 23 Dec 2026 00:30:08 +0000 (UTC)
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
Subject: Re: [PATCH net] net/mlx5e: kTLS,
 Count decrypted packets merged by HW GRO
From: patchwork-bot+netdevbpf@kernel.org
Message-Id: 
 <179798580775.1371170.2496267072975667895.git-patchwork-notify@kernel.org>
Date: Wed, 23 Dec 2026 00:30:07 +0000
References: <20261221063812.2993330-1-tariqt@nvidia.com>
In-Reply-To: <20261221063812.2993330-1-tariqt@nvidia.com>
To: Tariq Toukan <tariqt@nvidia.com>
Cc: andrew+netdev@lunn.ch, davem@davemloft.net, edumazet@kernel.org,
 kuba@kernel.org, netdev@vger.kernel.org, pabeni@redhat.com,
 willemb@google.com, benishay@nvidia.com, cratiu@nvidia.com, gal@nvidia.com,
 khalidm@nvidia.com, leon@kernel.org, linux-rdma@vger.kernel.org,
 mbloch@nvidia.com, saeedm@nvidia.com

Hello:

This patch was applied to netdev/net.git (main)
by Jakub Kicinski <kuba@kernel.org>:

On Mon, 21 Dec 2026 08:38:12 +0200 you wrote:
> With HW GRO (SHAMPO), mlx5e_build_rx_skb() runs only for the first CQE
> of a session, so mlx5e_ktls_handle_rx_skb() accounts the whole skb as
> one decrypted packet with the bytes of its first packet. The
> rx_tls_decrypted_packets and rx_tls_decrypted_bytes counters then report
> HW-GRO sessions and a small part of the decrypted bytes.
> 
> Call mlx5e_ktls_handle_rx_skb() for the CQEs merged into a session as
> well. A merged CQE has the decrypted state of the session and carries
> no resync request or TLS error, so only the counters are updated.
> 
> [...]

Here is the summary with links:
  - [net] net/mlx5e: kTLS, Count decrypted packets merged by HW GRO
    https://git.kernel.org/netdev/net/c/10a4ec1fdaac

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


