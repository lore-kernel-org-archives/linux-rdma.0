Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797325806;
	b=OndzKj/Rnon3L1P4iqEWATamVhkmDgkjcTARtZqKDO19t4K7vlRj/Xx49o5lLnBueJDu
	 ky9Gpoox1KAkv1HUnLL9h/IRjongNGDCSr1TrTk8m8+XwCScPsf+urLjOoKAvMwPsnmlj
	 v0ubbWRNWyPtjcxhqN6qRtnv7ShU719qd1hcidGIvJkF5MLG6jH0pXdKWwsRtVpUEKwtL
	 f196HCV7Ec01rKlkR14iR885EwWZpxQ2gEjUC4/gNfC0PA2RS6xT0/R8xoSgxAce9Q/z/
	 0DbYH6JvHE0DZ+tzf/0SOM43wyHxD7N2+Y1P/CAlMpbZUco28CmHKkYkEO2q6lAgrmg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797325806;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=Emo0nuxyhIzhBQEfcTv/kk8y8vZ+6hete8JpMFaRqJo=;
	b=CqHqsaFnW/4R6o1kZRGQ2qdQiMLCP08D0dHWSnf5Fzu2W6V+kSOS1M+09IHDH5H+6p5R
	 8OhkwTlea500yuXM6JJzojopVDn3d8lP87SiDUGvR22qq3m2rBcsh1aiFJ6m3ecLEc+9C
	 nkag9mQTzDHLs8a1lcXGYCkraptxoAVu0iL0KlbzvUbqtU3J0eM+x/a1wW8vFr+QgNOKD
	 43BEnnjL1eznli6RZFogD+sq/MqF2ABUkbsMgNGBQVFTenW58fCRJy1r11hOrnBwODyPh
	 CsLdnPjlyREKioar81eFLc2mgIXAPMiGAkR901s4Gc+MGPHw0iDIYPk77Lny+55rGbg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AwoUeEbG;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 124A3606A31D;
	Tue, 15 Dec 2026 09:10:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AwoUeEbG
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A52631F01565;
	Tue, 15 Dec 2026 09:10:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797325805;
	bh=Emo0nuxyhIzhBQEfcTv/kk8y8vZ+6hete8JpMFaRqJo=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=AwoUeEbGi/iHb2okE3AWQjnarKKlvss+kV8bsfsbpSQSu8aZcdsxjtYpOwFs+IPca
	 mflny357EJzAD4A0CxfxGLdT6OwrDZOiEjBPpYwxKStHkaD7ihY49WVqFtc8onPtbb
	 o81JnaobSJMixICzvgtnQ9oQRvM46eaVTsKk6e6R59CNlh98lV1vA40Du42UmzmcoA
	 S1KljP/h3uR9pmpfsVjt73HFzuAq/QTEADvl+3nqDO2sx9rC94MLx7aTv+82A9bcYy
	 GWTBAgdF/tY4byLaakfAWDmujOnaoGl9ZfPXLDV/RSNMls2XYAvmHqhCXpcxN/N7HY
	 SU3vl31XTIeGA==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 96D36391B045;
	Tue, 15 Dec 2026 09:10:05 +0000 (UTC)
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
Subject: Re: [PATCH net] net/mlx5e: Hold netdev instance lock for XDP features
 on
 profile change
From: patchwork-bot+netdevbpf@kernel.org
Message-Id: 
 <179732580440.3974502.3313335033465631881.git-patchwork-notify@kernel.org>
Date: Tue, 15 Dec 2026 09:10:04 +0000
References: <20261210210429.3191091-1-dimitri.daskalakis1@gmail.com>
In-Reply-To: <20261210210429.3191091-1-dimitri.daskalakis1@gmail.com>
To: Dimitri Daskalakis <dimitri.daskalakis1@gmail.com>
Cc: davem@davemloft.net, saeedm@nvidia.com, tariqt@nvidia.com,
 mbloch@nvidia.com, leon@kernel.org, andrew+netdev@lunn.ch,
 edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com, ast@kernel.org,
 daniel@iogearbox.net, hawk@kernel.org, john.fastabend@gmail.com,
 sdf@fomichev.me, cratiu@nvidia.com, cjubran@nvidia.com, dtatulea@nvidia.com,
 netdev@vger.kernel.org, linux-rdma@vger.kernel.org

Hello:

This patch was applied to netdev/net.git (main)
by Paolo Abeni <pabeni@redhat.com>:

On Thu, 10 Dec 2026 13:04:29 -0800 you wrote:
> From: Dimitri Daskalakis <daskald@meta.com>
> 
> Switching the eswitch between legacy and switchdev re-inits the
> registered uplink netdev, and mlx5e_nic_init() and
> mlx5e_build_rep_params() update its XDP features holding only RTNL.
> xdp_set_features_flag_locked() requires the instance lock, so lockdep
> warns whenever the features change across the switch.
> 
> [...]

Here is the summary with links:
  - [net] net/mlx5e: Hold netdev instance lock for XDP features on profile change
    https://git.kernel.org/netdev/net/c/eb71efcafb3c

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


