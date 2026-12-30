Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798664406;
	b=LF7wF6y2VaUs97PLnZ3mD0PbKOGbhUddthsdjx/bNAa/WpNRaDzxOi/jdihaqo0JVYtx
	 oRNxCX7xkuEiZAaYGY5jxhL+58L2Atc6jvgmhYr03IrfpB0C1P3hwmxeSW4rA01ZpzcNb
	 o1PkZmH+zy3bKdmgyWi5lXKh1briZm7Jv3GiZVSinU+EAKXF13e4s7oS0POXeRg/C69YE
	 +pMaajLQMnJAQAcI/8yCNUkT8vBHRP4d0Z3Yr9OelG3IBQUXiVlY1ZuhvrMRasGI6pU2i
	 b1lNIDXCtjS0Ft89BBvFAz9Gmn4RvwnI3tpORVWkeARD7jc/iqmoKyH5Gm+U8WATmHA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798664406;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=rdN5e8fK3gGp28T8mznt/6EZ3HOdc9YR1GgKUSYR+Tc=;
	b=JIw/wDRqKbsTdRM+sWHsyYd8h8uWUaOab5PWFrKkbxEs6zlnN/RID6mMsrPcXLsbsOyJ
	 phyWYKkCAZ+8JAJg42QdX7aCXNRB8GS9ir1ST+pI9tQpgGAkyefeIQVIZH3opnyDINo4C
	 M65Vzh5xqAPa4GNRmBYD/w5istmtiNynSl1aUQ+V5j89+kRzeKo+plT8/2cAC7bnrlFoe
	 /B0iRCB45k+4bugmK/lSkNuHG4oh3/5ChNo6hIu8WDLEeRJcFyqbpo+s3xL6wTQyyG0fA
	 /CixzOlPP/AWUdNiL8y0G5TnI/lXDIKqqXBXKI8J9TdA32MaWuvTOcbqqQTMYW2EzVg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GS4jVbjH;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 44C85606A683;
	Wed, 30 Dec 2026 21:00:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GS4jVbjH
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BC9961F000DC;
	Wed, 30 Dec 2026 21:00:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798664405;
	bh=rdN5e8fK3gGp28T8mznt/6EZ3HOdc9YR1GgKUSYR+Tc=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=GS4jVbjHK/iePYaaZCIh0d0uBzCdXXn49h31YZdUcPtqF42L6Fe5IzPnc5MPmeCAP
	 VFd3y2ZKwJTGizXRHWI7HbgMywjjiJBJyE/qEXxt/DZhPKNVohuoiePOe10OUVRs0e
	 LS95Y1F6reIud59gBJYgg9nQDpZ23e4WHuu8uCv80lZfoqRaJddY86/hM86CRNycET
	 mx+mX65I38JIX3ZtXJ4kR6C64EDWyhfRwDdhkcObU2qWYD17eyHh0XtJo9KKl5PHsd
	 wqxwzUqAv1YFAcJq/54lOqMZFE0rXdz87AaI74QpZ+ypSJa9D+GZBGMZaam/pGtQMw
	 DX0ZriqN4eNkg==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id B6DA0380820F;
	Wed, 30 Dec 2026 21:00:05 +0000 (UTC)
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
Subject: Re: [PATCH net v3] net/smc: skip CDC receive action after connection
 teardown
From: patchwork-bot+netdevbpf@kernel.org
Message-Id: 
 <179866440428.3687966.3265717698002020432.git-patchwork-notify@kernel.org>
Date: Wed, 30 Dec 2026 21:00:04 +0000
References: <20261225075703.2659345-2-bestswngs@gmail.com>
In-Reply-To: <20261225075703.2659345-2-bestswngs@gmail.com>
To: Weiming Shi <bestswngs@gmail.com>
Cc: alibuda@linux.alibaba.com, dust.li@linux.alibaba.com,
 sidraya@linux.ibm.com, mjambigi@linux.ibm.com, tonylu@linux.alibaba.com,
 guwen@linux.alibaba.com, davem@davemloft.net, edumazet@kernel.org,
 kuba@kernel.org, pabeni@redhat.com, willemb@google.com, horms@kernel.org,
 linux-rdma@vger.kernel.org, linux-s390@vger.kernel.org,
 netdev@vger.kernel.org, linux-kernel@vger.kernel.org, xmei5@asu.edu,
 stable@vger.kernel.org

Hello:

This patch was applied to netdev/net.git (main)
by Jakub Kicinski <kuba@kernel.org>:

On Thu, 24 Dec 2026 23:57:04 -0800 you wrote:
> smc_cdc_rx_handler() drops lgr->conns_lock after looking up a
> connection, while smc_conn_free() calls smc_buf_unuse() before removing
> the connection from lgr->conns_all. Because smc_conn_free() only holds
> lock_sock() (sk_lock.owned) and smc_cdc_msg_recv() only takes
> sk_lock.slock via bh_lock_sock(), smc_cdc_msg_recv_action() can
> dereference conn->rmb_desc after smc_buf_unuse() returned or freed it.
> 
> [...]

Here is the summary with links:
  - [net,v3] net/smc: skip CDC receive action after connection teardown
    https://git.kernel.org/netdev/net/c/146365b7a8ae

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


