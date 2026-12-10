Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796944580;
	b=BJ1QqJSZa67DdRKoprgoezNZKOWFcC8ZclTkuoNKeekDFStVAzfgkOCNxL72oUWQw3+k
	 pNbBCDb1BEeckHpINKuW9utI5FhVAVcxMibpDhwBy4Nnl68kls4YSyed4zRI5wequE2XE
	 xfsxxkjrYd5qObAewZ2bLMNWGpNBeik5/A522hTuuJ7AMDD1R8+pZ/fZ/f6syXfJhUzSs
	 YhS5Db4R3svRdcGPv6ZeaMBdvzPqGFYF9WYn9BUI5eSR/lK6XMn3sXI/WnK0UIy5J934o
	 nLaoiex7vUl2MAdeEFsM1hS4Bbk49ehrR9EiHkeNRcIm++Rt7kYj5WBXlVQhKc/M24w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796944580;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=sxRMa+1/FQisFcc2T8dQ8rDt6gIjr27bttDbVHFZwag=;
	b=kq4HBGXrOH5tfEaBx6WL53dvkgjFw2s8nsIpj8/41G5hplYya0pYE89lfvH701ZhyslS
	 nZ3jvU2RPoGPfFYnklynpwSYne2y/k6lgDoA+m6tRYospUEGDRgL5mBME0ajKEnkeaVAi
	 DFKyssrrWKTQd+ftDJHjVp9/3v17VnW9rgMSnCuW208O8XJHalshTF22dpexdRiOalBU2
	 mHEBWwXYebtz5EOV7PLkxZnuSAkVMdJ+2ldB5U92B/NmG/D2SPctWGtJ9DUXPZ1l8t/RB
	 eyeP9PLVQDBNgV35qOQu3O9zpofJzzl0hDkgSsBo7XE2BlNtLaHM60+6nDHQQnfw1aA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PUEVxKYu;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1AC41606A339;
	Thu, 10 Dec 2026 23:16:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PUEVxKYu
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D10FB1F00A12;
	Thu, 10 Dec 2026 23:16:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796944579;
	bh=sxRMa+1/FQisFcc2T8dQ8rDt6gIjr27bttDbVHFZwag=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=PUEVxKYuIVkEylYDjFN7vN40aF0Y+b97VL92gTQNwmfcuUubm3djOtNJ3hRR4OQ/w
	 Ql3P40xHjqWZ+RZzrtrvtzRTgtgrYKKmfpX3a6ggkDpqaPkjh6K68oQtZRSgNVSH5Q
	 mUolQGercLukx5sT7QLlEvAYeXq/2LUuB3RZAdH864k/HnPpufQQjR4J/3sc4lpWdz
	 BZG9SvDNki96h/mFWEar70+KCG/qEDvJNV91NsCkWCCZXFy+G3+ajyrxjIVwnDqJfv
	 bEkAkRI6s44uPyKVPGVVmdUbffTTrDmBAJecOAx4BH1zIN+81isNNoO2GFJhoRGJY7
	 swkDV3LoeXn+g==
Subject: Re: [PATCH 3/6] net/smc: don't wait when no task waits for the close
From: netdev-bot+sashiko@kernel.org
To: brauner@kernel.org
Cc: edumazet@kernel.org, pabeni@redhat.com, kuba@kernel.org, horms@kernel.org,
 linux-fsdevel@vger.kernel.org, mason@kernel.org, kuniyu@google.com,
 davem@davemloft.net, viro@zeniv.linux.org.uk, netdev@vger.kernel.org,
 linux-bluetooth@vger.kernel.org, linux-rdma@vger.kernel.org,
 linux-s390@vger.kernel.org, virtualization@lists.linux.dev,
 kvm@vger.kernel.org, linux-kernel@vger.kernel.org
Date: Thu, 10 Dec 2026 23:16:18 +0000
Message-ID: <179694457838.3148.4987024506707214776@kernel.org>
In-Reply-To: <20261209-work-net-linger-v1-3-d45eef1440b2@kernel.org>
References: <20261209-work-net-linger-v1-3-d45eef1440b2@kernel.org>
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

- [Medium] With this patch, an SMC socket whose final close runs in a
  kernel thread no longer pushes out the data still in its send buffer…

--

net/smc: don't wait when no task waits for the close

This patch makes smc_close_active() and smc_close_shutdown_write() use
sock_close_has_waiter() instead of checking PF_EXITING. A close or
shutdown that runs in a kernel thread, such as the delayed_fput() work,
now gets a zero timeout. It no longer waits for the linger time or for
SMC_MAX_STREAM_WAIT_TIMEOUT.

> diff --git a/net/smc/smc_close.c b/net/smc/smc_close.c
> index 736abfbd2aafa..807625479e955 100644
> --- a/net/smc/smc_close.c
> +++ b/net/smc/smc_close.c
> @@ -204,7 +204,7 @@ int smc_close_active(struct smc_sock *smc)
>  	int rc = 0;
>  	int rc1 = 0;
>  
> -	timeout = current->flags & PF_EXITING ?
> +	timeout = !sock_close_has_waiter() ?
>  		  0 : sock_flag(sk, SOCK_LINGER) ?
>  		      sk->sk_lingertime : SMC_MAX_STREAM_WAIT_TIMEOUT;

[Severity: Medium]
Any PF_KTHREAD caller now gets timeout == 0. Does that also skip pushing
out the data still in the send buffer before the close indication goes
out?

In smc_close_stream_wait(), the zero timeout check returns before the
corked data is flushed:

net/smc/smc_close.c:smc_close_stream_wait() {
	if (!timeout)
		return;

	if (!smc_tx_prepared_sends(&smc->conn))
		return;

	/* Send out corked data remaining in sndbuf */
	smc_tx_pending(&smc->conn);
	...
}

So data held back by MSG_MORE, TCP_CORK or autocork is not pushed, even
when the peer has room for it. Before this patch, a kernel thread close
without SO_LINGER used SMC_MAX_STREAM_WAIT_TIMEOUT and reached
smc_tx_pending().

Next, smc_close_active() cancels conn->tx_work, which drops any pending
-EBUSY send retry. It then calls smc_close_final(). When there is no
unread local data, that sends an orderly close rather than an abort:

net/smc/smc_close.c:smc_close_final() {
	if (atomic_read(&conn->bytes_to_rcv))
		conn->local_tx_ctrl.conn_state_flags.peer_conn_abort = 1;
	else
		conn->local_tx_ctrl.conn_state_flags.peer_conn_closed = 1;
	...
}

After that, any data left in sndbuf can only go out later, from
smc_cdc_tx_handler() or from a consumer cursor update in
smc_cdc_msg_recv_action(). By then the peer has already been told the
connection is closed.

Can the peer see what looks like a normal EOF on a stream that was cut
short? Can it receive data after the close indication?

One way to reach this is delayed_fput() -> __sock_release() ->
smc_release() -> __smc_release() -> smc_close_active(). For example, AF_UNIX
GC purges an SCM_RIGHTS cycle while the socket is in SMC_ACTIVE or
SMC_APPCLOSEWAIT1/2 and still has data in sndbuf.

smc_close_shutdown_write() has the same early return. A kernel thread
calling shutdown(SHUT_WR) therefore sends peer_done_writing through
smc_close_wr() before any corked data is pushed.

The commit message says:

    Note that the data that is still in the send
    buffer may be lost then, as for an exiting task today.

It leaves out three things. This now also applies to kernel thread
releases where the peer is alive and reading. The corked data flush is
skipped. The peer sees an orderly close rather than an abort.

This also seems to differ from the first patch in the series, "net: don't
linger when no task waits for the close". That patch says the converted
close "returns right away and the queued data is still sent". This holds
for TCP, but does it hold for SMC?

Would it make sense to still call smc_tx_pending() when timeout is 0 and
only skip the blocking wait?

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261209-work-net-linger-v1-0-d45eef1440b2%40kernel.org
