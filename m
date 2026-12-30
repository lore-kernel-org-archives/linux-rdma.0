Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798663806;
	b=aakCy6ZaIKn7ROlC8UFIuKPBihkgvqLk5G9l61qGZZ/W8UjjBNQalJtImDoPBqdb9cvH
	 l9yMv1ZQ70N8PSvbUGrv0Plx/DR8JPEZdOofFADYKNAWQhQR88NsjwNPpgjohZjshG7zS
	 8FGm3rHgLyQJ1B4aJc6xaDO6m+HU3AW2kXA02P74mwRY9kY0Tv3e3JMMu6OrLNK77j8oS
	 LsLaiOJy1PDFXWuapKFFNeFSCATVdzcMYvRF+YfIDLP7CZZ9eAsuqsCtG9qJKKdJg7PbT
	 ChswqME4fHhrwJNz63GXB4jcLQRt5ukgvtwdJVhh1GcJn2uXgAtDyhgEn8fM/rpU+BA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798663806;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=YoDS/AWRQveYOvMirn/KF8EqhfjjYtUD/j+GNCosWN8=;
	b=LlwDg7+qbRhE1EOsUrVSr6HokXRo6HV1Lz0GuUbQWtKtJc7MZPNZqpC/BMoXtOIkeSGB
	 3bYjNZj2pQYLXLr2uwHrDNlAqa/gQNS+4M/Zmaiug9gyPJxgkuK2HuI1QyJk5IE6Ojd9v
	 7sgnpyD5RfdGsMuNAnZC6UDPPBWni80OBbKJ+YHHEPc1onYwqdQoni368b2pY/cmQhV3p
	 aAQr8IsIjBgV98626xOvTMoUmwfLa1byRLRqlrETvwKBRx0AEz+V4wJv5yrSPQU+pKtzr
	 BEDI8Ys16c85mq73wMHugXS9F6FcD+fQ7mFX3nd9jvjnxHdpz+TaHMtONMW9mNK70Kw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XRZlZs7L;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E9A0B606A31F;
	Wed, 30 Dec 2026 20:50:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XRZlZs7L
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7FE8A1F000DC;
	Wed, 30 Dec 2026 20:50:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798663805;
	bh=YoDS/AWRQveYOvMirn/KF8EqhfjjYtUD/j+GNCosWN8=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=XRZlZs7LmU0rECKz7buTsWvNQ6Kq5iuCrgjhvrPtdrx4LhXVLeMlkn1X9zhOvBXYb
	 4NvORXSx5NTxMrAv6kee74vAST9HYvQkbeEKa/x3j1iNa+T85e7dCBw8IeH42MhpW7
	 /yhpsN/Z8uTHOdoHaWlfPHCcVzjcREg3VJVT60ePOWcsjEomfVe8+gr4MmlFjnuEpd
	 /CV2zdXCW5SurWJ1E7MQfT20JlcveRcX9GaxYDYTYn9dYmqqfj9Jh/tm8jzs34RkNJ
	 n7cl8xEbF7/ef+WKpHl3OctVi1pzV52XhrELIV9srNP/6fGrplCpWBfpvODOnph+Ut
	 BEtiNG5Ic+X3A==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 79BEF380820F;
	Wed, 30 Dec 2026 20:50:05 +0000 (UTC)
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
Subject: Re: [PATCH net v2] net/smc: update link references in
 smc_cdc_msg_validate()
From: patchwork-bot+netdevbpf@kernel.org
Message-Id: 
 <179866380429.3684705.8899198973138722307.git-patchwork-notify@kernel.org>
Date: Wed, 30 Dec 2026 20:50:04 +0000
References: <20261224063248.21666-1-zhuruofan.zrf@alibaba-inc.com>
In-Reply-To: <20261224063248.21666-1-zhuruofan.zrf@alibaba-inc.com>
To: Ruofan Zhu <zhuzhuzhuzai@gmail.com>
Cc: alibuda@linux.alibaba.com, dust.li@linux.alibaba.com,
 sidraya@linux.ibm.com, mjambigi@linux.ibm.com, linux-rdma@vger.kernel.org,
 linux-s390@vger.kernel.org, tonylu@linux.alibaba.com,
 guwen@linux.alibaba.com, netdev@vger.kernel.org, linux-kernel@vger.kernel.org

Hello:

This patch was applied to netdev/net.git (main)
by Jakub Kicinski <kuba@kernel.org>:

On Thu, 24 Dec 2026 14:32:48 +0800 you wrote:
> smc_cdc_msg_validate() overwrites conn->lnk directly when a
> failover-validation CDC arrives with diff < 0 (meaning the peer's
> sequence number is ahead of conn->local_rx_ctrl.seqno, i.e., we missed
> CDC messages). This bypasses the per-link connection count and link
> reference held by the connection, leaving the old link with a leaked
> reference/count and the new link missing both, so the new link can be
> freed while conn->lnk still points to it and later QP completions
> dereference the freed link.
> 
> [...]

Here is the summary with links:
  - [net,v2] net/smc: update link references in smc_cdc_msg_validate()
    https://git.kernel.org/netdev/net/c/a8817b06b348

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


