Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796962815;
	b=FUU2RSPlTKvsRe3H29nNw0UirqHpdiCeGodX6Vvj0b5lqzYaUZ5O87yGlttP4Y0JtXsL
	 YVy/LPBbSCk+cIWCtMgxXRJMbRq95E4qGeDLkWNvwXXZBRD6zI3v99iCgmtTDd+dojdwa
	 WVfAshY86OOFote1rFqugDOrzM7vaDD2P8g9ZikQekFvQA8oLqRQ9mafXgzwqXSz6eNXB
	 s7wsAW5ZM8g3Fw4rHi/4/f6Sf0lTW211sGX5Ub8386OOlrjUvb0p9kGKPy6+GuVkSuIqP
	 8hLPIboOjUFlcND6FAC9cve+e+7b4TJX/mX6pu3K53LGwvYc0AmUBV6Y2Yxe6P5xiDg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796962815;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=RUlu1z2tg/+2wGJFUrUrIBicRp3Aciq1lE3ulZ16r7I=;
	b=M5FrTE/mmcjyO69EP2qIz2N/BXn904UG5pvwflqcQIret/4HDL4iz1RTObhZjX57KR/q
	 /DcmNSmcHDvyzsF7jz3hNohE58rpDLRmFhJImuwEJzfjGearwVhc+2NVnW+6N/NYWPQBb
	 0UER+TtBXm2A+TW80DFAfjgNFZoeyP4EVdc1ZT18bbvcWKjOr0zvA+4qgD7TGtS5dfwgO
	 Kv7c25TWUP47G+xqJZ87X4tviwdq2rSvVZ2JFYxUGCYiCzidEFv9wNNW2lNQ2Y5MBOlGl
	 1Y5cqEfkd8XbYMjYy8BkBC4QbnaqvUD3GWyULCzqnLlhi5kUQ1oBScdZmuxo4PAAiWg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bT+RxFPI;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4D3E9606A688;
	Fri, 11 Dec 2026 04:20:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bT+RxFPI
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 251501F00A04;
	Fri, 11 Dec 2026 04:20:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796962815;
	bh=RUlu1z2tg/+2wGJFUrUrIBicRp3Aciq1lE3ulZ16r7I=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=bT+RxFPIygFWwbMEzt7QKfrkip6MuVaT6JoHVSKe+a+mD0m5f7QWRVFGA7suqN4u1
	 tZX+peEge0OWEfNfYEHpHpXl4DHDQn0ZWlSahqkA+e+CYgPAMtA2azD1p6PFS85OPD
	 Mb8RdLE0GPulobyvaPXlsWllB8ZeBo5NsNenLdKx/f9xGo2tQvoRnQsw0uSw+/PvEM
	 Vge9Eu/9NZ+JZT4H06fpNMOM5cP6849qGnt5fYrww0jWRDjnofcOnZFBs6UR8TMkET
	 qqWYbKuF1x9NTLqguPWEnjV/e38MGcY5Ce6X2bWCh4uwHIalV4HXd9RkiAUW3s97hv
	 65zDywt2BryiQ==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 1C9753803221;
	Fri, 11 Dec 2026 04:20:15 +0000 (UTC)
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
Subject: Re: [PATCH net v3] net/smc: close non-accepted sockets without
 holding
 the listen lock
From: patchwork-bot+netdevbpf@kernel.org
Message-Id: 
 <179696281365.4064330.4430797594539576786.git-patchwork-notify@kernel.org>
Date: Fri, 11 Dec 2026 04:20:13 +0000
References: <20261205082648.3076069-1-zhangjiayi1014@gmail.com>
In-Reply-To: <20261205082648.3076069-1-zhangjiayi1014@gmail.com>
To: Jiayi Zhang <zhangjiayi1014@gmail.com>
Cc: alibuda@linux.alibaba.com, dust.li@linux.alibaba.com,
 sidraya@linux.ibm.com, mjambigi@linux.ibm.com, tonylu@linux.alibaba.com,
 guwen@linux.alibaba.com, davem@davemloft.net, edumazet@kernel.org,
 kuba@kernel.org, pabeni@redhat.com, horms@kernel.org, willemb@google.com,
 netdev@vger.kernel.org, linux-rdma@vger.kernel.org,
 linux-s390@vger.kernel.org,
 syzbot+621fd56ba002faba6392@syzkaller.appspotmail.com,
 syzkaller-bugs@googlegroups.com

Hello:

This patch was applied to netdev/net-next.git (main)
by Willem de Bruijn <willemb@google.com>:

On Sat,  5 Dec 2026 08:26:48 +0000 you wrote:
> syzbot reports a possible deadlock when a listening SMC socket is
> closed:
> 
>   WARNING: possible circular locking dependency detected
>   ...
>   is trying to acquire lock:
>   ((work_completion)(&new_smc->smc_listen_work)), at: __flush_work
>   but task is already holding lock:
>   (sk_lock-AF_SMC/1), at: smc_release+0x3a5/0x620 net/smc/af_smc.c:353
>   ...
>   -> #1 (sk_lock-AF_SMC/1):
>          lock_sock_nested+0x41/0xf0 net/core/sock.c:3909
>          smc_listen_out+0xf2/0x4b0 net/smc/af_smc.c:1941
>          ...
>          smc_listen_work+0x445/0x5040 net/smc/af_smc.c:2595
>   -> #0 ((work_completion)(&new_smc->smc_listen_work)):
>          ...
>          cancel_work_sync+0xcc/0xf0 kernel/workqueue.c:4795
>          smc_clcsock_release+0x5f/0xe0 net/smc/smc_close.c:29
>          __smc_release+0x5c2/0x880 net/smc/af_smc.c:318
>          smc_close_non_accepted+0xda/0x200 net/smc/af_smc.c:1871
>          smc_close_cleanup_listen net/smc/smc_close.c:45 [inline]
>          smc_close_active+0x4ff/0x11a0 net/smc/smc_close.c:228
>          __smc_release+0x634/0x880 net/smc/af_smc.c:294
>          smc_release+0x1fc/0x620 net/smc/af_smc.c:361
> 
> [...]

Here is the summary with links:
  - [net,v3] net/smc: close non-accepted sockets without holding the listen lock
    https://git.kernel.org/netdev/net-next/c/1ec196e7afc5

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


