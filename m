Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796055010;
	b=0z0slpETHSUd7AlL7/TQCd5/ANneRvxeuxRol+V8WJXNpPxBQHbpL/AQKg0a6beRh6/s
	 2xQsJooRU8kZ/y/2F76PS2BARWe1BFnuzRoLbjlolc46d/qp+cApPmrS3CvSS3KdahiQn
	 BkC4wwmPBG4V+LOd9IMEhWimjgPQLZGLANk8lN3W35u9nDEKDfXnANCnnkXhJ1vRL0n5+
	 2lebioCHUo5Ra6AdL9gLqJ1VYDwp2mrSp5kr5W30SYmLPghcu6h9ORJtShBgQZYUWW+FB
	 wx9mA8DxP1PCAKQVNB1sxVXR4PUG6NiR+5Sc02hjpvteXJLW8+6nxz0Tz3x30tgX7hQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796055010;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=JBOWAH4qdpX2e0PL2c9vmtPzBiuO3v+ZAnqQxXNsO98=;
	b=zRceG+6xwQ+Kvr1ANr3H1Nk6yGz3LJyIVJDA76nEM59yIv78z4ad5maVuoQaaWOScYPM
	 dYe0oAS/gCGwm+bLRFAaGZqGZIEF56s8H+Zjn16BYFOaLm8MZJ4pdS4I0Y9osXf3JjjBR
	 YoArZWeo07+AbuDG9Nklbb9f7SewESYd260XXxpT1axSZ3dsq/AW9fprURj9PVK6jlaUq
	 +PHSnMqddpaxySWOskY6+5hGShri/YUa3zS3kVdS+WPfHI+QHe+2H3f0N08iotRow9Otz
	 q+OEfx2OGyIbDP4wo0DIxPehEP85BWnyDe3k5E9sKxsWW9Oqo65Tcp4tY1el+tYtaPg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UvM0Mkac;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 14011606A334;
	Mon, 30 Nov 2026 16:10:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UvM0Mkac
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7ED791F00897;
	Mon, 30 Nov 2026 16:10:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796055009;
	bh=JBOWAH4qdpX2e0PL2c9vmtPzBiuO3v+ZAnqQxXNsO98=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=UvM0MkacUcRDRNj87Mw7hd/Ye+TIKtCx9WFzAFenTfmdcnHPqR3dvGGW9JLw8+wgv
	 d4vIRjjuMt+5izXa/obMRWOJyxDqJpp3LD03BOwLCC/UwlOhnAawJCksK/clZPBLha
	 LIVcL7IYn71HtxUBdRbfjKSHfRiwW6zyaCFsV09k738MVhHhYOEyBp3oWEM25Ilmhy
	 0X2rz7349N9CRN0AQ+vGGbi7md1RmixeoJ329k04Htx/X03CWDpgD7ibVVCS2jq1rF
	 L/F2LVIUv17HpjB8iNrl0IdXwbdu9kvZrkiiv7RW6FGKKfze4FJe1YlD11tFAoWXLo
	 tE3ldNK6ra7gA==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 718C239E4DAB;
	Mon, 30 Nov 2026 16:10:09 +0000 (UTC)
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
Subject: Re: [PATCH net v4 0/1] net/mlx5e: fix NULL pointer dereference in
 arfs_create_groups()
From: patchwork-bot+netdevbpf@kernel.org
Message-Id: 
 <179605500799.3403811.14834240663858116017.git-patchwork-notify@kernel.org>
Date: Mon, 30 Nov 2026 16:10:07 +0000
References: <20261124091455.1714-1-jinvas@126.com>
In-Reply-To: <20261124091455.1714-1-jinvas@126.com>
To: Jin Qi <jinvas@126.com>
Cc: saeedm@nvidia.com, tariqt@nvidia.com, mbloch@nvidia.com,
 leonro@nvidia.com, andrew+netdev@lunn.ch, davem@davemloft.net,
 edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com,
 netdev@vger.kernel.org, linux-rdma@vger.kernel.org,
 linux-kernel@vger.kernel.org, horms@kernel.org, alexious@zju.edu.cn

Hello:

This patch was applied to netdev/net.git (main)
by Willem de Bruijn <willemb@google.com>:

On Tue, 24 Nov 2026 17:14:54 +0800 you wrote:
> The following patch fixes a NULL pointer dereference in the mlx5e aRFS
> code, which oopses the kernel during NIC bring-up.
> 
> The bug was introduced by commit 3c6d5189246f ("net/mlx5e: fix a
> double-free in arfs_create_groups", in v6.8) and is still present in
> v7.4-rc2.
> 
> [...]

Here is the summary with links:
  - [net,v4,1/1] net/mlx5e: fix NULL pointer dereference in arfs_create_groups()
    https://git.kernel.org/netdev/net/c/21a41535cf17

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


