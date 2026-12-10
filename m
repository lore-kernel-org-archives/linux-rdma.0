Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796944581;
	b=JB6e35DnkLHOD25RpiY0ThvnJea0+zIkL/uWkJ+vFHbGiixiFpUUe4gmopTiqnK0fz71
	 k7escx9OUc6lyZfbbB6YaCtuHV6AFmcbNTCNQ5fgNw5SV3CfQvq+JuppfiLzvDAKJFHRM
	 SnV6nPKAEFGSW6nncctlHAQUEbmn9TxRC51vvyaSsVIwmdLaiNvcaGTzTw+cFp/AEJ/S3
	 KA6dmiCQ8PeZyQ9yOg1QUGt5uWkH6+tN8bPwIPs5BmMIOfuaAUKBitOS0pm8N++4/Hdh5
	 i6GWoJEUszkmAGKFFEBYjJ0hP45kuwEF3T4GHQxgEVd+zo0JzOGrkw1JnEkjkTUbA7g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796944581;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=zFfTJdcIxNwMlc8HAxPeHxsAWm9QU23U/anJcypgZIM=;
	b=MHGIOuN0FTzvs0ywDanQgGFFKkKlsHgeLPCV270Y6bnN15HcKPRGIkY2s1N8+OkGzgji
	 HtnFeCYJvYMNPkwSeV7sINbekdzfdHXKU9tlIvoTnj6Dyz2XHrJE8CuMTluCnIMEm0/J0
	 GWKaSEl4WH1ZFhKP4Eql8Sy/XcXBu6IvbJt+fteyypktUr5fot6yCdYMLL5sMFLRXO4R7
	 LyfyIHk49qKiTL7XWF1sUWRpwTWUU431e/8bZ1bZ0vPf60sJ2+GRJs8PgsIWMhAbOM7rA
	 ixtBtWPC+2+LC0eTbkv+Txa1HSLdNcWKYEjrEJOOngla/92Tu7jBUopEnQgYrl9cXEw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CRO6dKTK;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C8DA2606A698;
	Thu, 10 Dec 2026 23:16:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CRO6dKTK
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 752EE1F00A12;
	Thu, 10 Dec 2026 23:16:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796944581;
	bh=zFfTJdcIxNwMlc8HAxPeHxsAWm9QU23U/anJcypgZIM=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=CRO6dKTKQi+G3InKAzinZkgBzOSlAGgnUnxpv7LWTiOhFL+g9wTYPsa0brJv5Tz8K
	 CNP4UkmIxTE/ccAVF6v4I6xC8ENJFkuuY2xoQfpvyVH+rKNRwoU9tz6nAiIA1+xJ9r
	 Vp9GuARGgLDZfkagQK93S9NTYShbBTkoNZJRxCygwXctifREczqPuwv43plGdDYVEd
	 kxC2wRJcPSIwBhlxl3+nijpTBG1ZTZ6vfw1iYNP9AqhJOjngSIhgXPoCaAHaXDQa1e
	 n5xQGuggKgVN6mxTpBKQrdeBPYVVfptRVV+Cej7yJTYig9aW2PaEYTmdNZLuGaaj9P
	 ABEsVs5iDSECA==
Subject:
 Re: [PATCH 5/6] net/iucv: don't linger when no task waits for the close
From: netdev-bot+sashiko@kernel.org
To: brauner@kernel.org
Cc: edumazet@kernel.org, pabeni@redhat.com, kuba@kernel.org, horms@kernel.org,
 linux-fsdevel@vger.kernel.org, mason@kernel.org, kuniyu@google.com,
 davem@davemloft.net, viro@zeniv.linux.org.uk, netdev@vger.kernel.org,
 linux-bluetooth@vger.kernel.org, linux-rdma@vger.kernel.org,
 linux-s390@vger.kernel.org, virtualization@lists.linux.dev,
 kvm@vger.kernel.org, linux-kernel@vger.kernel.org
Date: Thu, 10 Dec 2026 23:16:19 +0000
Message-ID: <179694457999.3148.12811040734061432855@kernel.org>
In-Reply-To: <20261209-work-net-linger-v1-5-d45eef1440b2@kernel.org>
References: <20261209-work-net-linger-v1-5-d45eef1440b2@kernel.org>
X-sashiko-severity: Medium
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Mailing-List: linux-rdma@vger.kernel.org
List-Id: <linux-rdma.vger.kernel.org>
List-Post: <mailto:linux-rdma@vger.kernel.org>
List-Help: <mailto:linux-rdma+help@vger.kernel.org>
List-Subscribe: <mailto:linux-rdma+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-rdma+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-rdma+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

Thank you for your contribution! Sashiko AI review found 1 potential
issue(s) to consider.

Critical: 0 · High: 0 · Medium: 1 · Low: 0

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [Medium] The commit message leaves out a behaviour change that users
  can see.

--

net/iucv: don't linger when no task waits for the close

With SO_LINGER, __iucv_sock_close() currently waits the full linger time
for in-flight skbs. It does this even for exiting tasks and for kernel
threads such as the delayed_fput() work. This patch uses
sock_close_has_waiter() to cap that wait at IUCV_DISCONN_TIMEOUT when no
task is waiting for the close.

> diff --git a/net/iucv/af_iucv.c b/net/iucv/af_iucv.c
> index ce13fe3c85b52..9ff7d73312f2d 100644
> --- a/net/iucv/af_iucv.c
> +++ b/net/iucv/af_iucv.c
> @@ -428,6 +428,8 @@ static void __iucv_sock_close(struct sock *sk)
>  				timeo = sk->sk_lingertime;
>  			else
>  				timeo = IUCV_DISCONN_TIMEOUT;
> +			if (!sock_close_has_waiter())
> +				timeo = min(timeo, IUCV_DISCONN_TIMEOUT);
>  			iucv_sock_wait(sk,
>  					iucv_sock_in_state(sk, IUCV_CLOSED, 0),
>  					timeo);

[Severity: Medium]
Should the commit message say that in-flight messages can be lost here?

In __iucv_sock_close(), this timed wait is the only time in-flight
messages get to be delivered. Once the wait ends, by completion or by
timeout, the code falls through and drops them unconditionally, then
severs the path:

net/iucv/af_iucv.c:__iucv_sock_close() {
    ...
	case IUCV_CLOSING:
		sk->sk_state = IUCV_CLOSED;
		sk->sk_state_change(sk);
		...
		skb_queue_purge(&iucv->send_skb_q);
		skb_queue_purge(&iucv->backlog_skb_q);
		fallthrough;

	default:
		iucv_sever_path(sk, 1);
    ...
}

Skbs queued by iucv_sock_sendmsg() stay on send_skb_q until
iucv_callback_txdone() unlinks them. Nothing like an orphaned TCP socket
keeps transmitting them after close.

sock_close_has_waiter() also returns false for PF_EXITING user tasks, not
only kthreads. Take a process that sets SO_LINGER to 30 seconds, sends
messages, and then exits without calling close(). It now waits at most
IUCV_DISCONN_TIMEOUT (2*HZ) before its unacknowledged messages are
purged. Before this patch it waited the full linger time it asked for.

The commit message only says "Nobody waits for the close in either case"
and that the socket behaves "like for a socket without SO_LINGER". The
core patch in the series, "net: don't linger when no task waits for the
close", says the queued data is still sent when the linger is skipped.
That is true for TCP but does not seem to be true for AF_IUCV.

The sibling patch "net/smc: don't wait when no task waits for the close"
does state that "the data that is still in the send buffer may be lost
then". Could this commit message say the same for AF_IUCV?

No later patch in the series touches net/iucv/af_iucv.c, so this is still
the case at the end of the series.

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261209-work-net-linger-v1-0-d45eef1440b2%40kernel.org
