Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796377773;
	b=maPc6pfvs7xDi83TSAPrwMYYLzFS/FP7BYwGu6H8bTmnQArT8w1zJtyfCjzhDLMH59Tj
	 MUvGvHT4SwSVfEZ4JHZ469ileyFeLdmopmZtGKJCpQ7xGpJWuq36kfK/irOkMCb4j0HnB
	 mvswfBbWqbn7dFUgPW+eFz0SoQO9U9iae2Qhma1Uk5Zxkg+5jQsct0ToxFrh7eOB00W0F
	 ZgvNir+LwABTOmlFZPEJ5Ij38U4ulYPvhSM65Hfnug0wcnRTPYv13jA5wmkaaX7YsKttt
	 JpHO1M4fG0H4Ndpekke6/5B040tsfkhls/Mg39I1BxFqAR11hTYpwhJZm576t42gV3A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796377773;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=wo2RTDmEDPAh7dQVkRKRiqfhV6ioHdB3GvHT/uMnOvE=;
	b=I7GkDOu9LLl8Owm9D/XwzhlOoXfEDf2Nss3rEVEAMMUYF0Te9LDLjHXUdQ7hMVCT/A+z
	 5u/weCQDK7jwtAjQKWxn1ihedcBbygcMFAdhk+Qpn4OoH6mZLgvu9mwHIUADARrXEECn1
	 ah5cuuzOFby85ryYGkfibuGpI4v3FXNungMPmUh+6BnQP6lb/gezXV7iGN5F4b3PWO28F
	 CKHa1vMBFbQ7lJ4AmEgIdEoeBEaPe9G50Bri/7atuy6MrRJ8n0dWQB4jJy4DlxHNsEIHY
	 4CnbuR+N8j9WKp3hvphRi6w7QMYTpuoY8mxkijXSKocLhrQPM8+9cuNFyAgfWJlhZEg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GueSlw23;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F02C0606A33F;
	Fri,  4 Dec 2026 09:49:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GueSlw23
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8F71D1F00934;
	Fri,  4 Dec 2026 09:49:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796377772;
	bh=wo2RTDmEDPAh7dQVkRKRiqfhV6ioHdB3GvHT/uMnOvE=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=GueSlw23s8/Lyyh66e5yPD7VCbU1K4wPeL7FAnz31JX2QdY6XBebLvIKMzW5aP9mH
	 PdtuSRaILnfj2ApkQTMQQ5YGprizzxAcBxSoVEs89vewhZc8m5fuNyA2p+ULCaSXlO
	 YkDH/G4cAIxIx5Wv8f9oHYuQgwORPnNu8tg0N3tujM66x76eBJClujnmPLjCthyk3u
	 rXuZ2zrA0Qf1AS0Bb59fhwPVLsaVGljKDeSa4k4KVfckdN0nbDUuR+IVqcR6lg/Arz
	 Ci1PK/+anlg+MfY7+R+2+U2pN1sA/7+cwhZpEt16zlVCwHmOVHTzGrjJ3FvWF0K1Lh
	 99ySelFNL0znA==
Subject: Re: [PATCH net v3 6/7] net/smc: update the urgent state under the
 socket spinlock
From: netdev-bot+sashiko@kernel.org
To: hexlabsecurity@proton.me
Cc: edumazet@kernel.org, pabeni@redhat.com, davem@davemloft.net,
 kuba@kernel.org, mjambigi@linux.ibm.com, sidraya@linux.ibm.com,
 alibuda@linux.alibaba.com, willemb@google.com, dust.li@linux.alibaba.com,
 guwen@linux.alibaba.com, guangguan.wang@linux.alibaba.com,
 tonylu@linux.alibaba.com, ubraun@linux.ibm.com, linux-rdma@vger.kernel.org,
 linux-s390@vger.kernel.org, hidayath@linux.ibm.com, horms@kernel.org,
 wenjia@linux.ibm.com, linux-kernel@vger.kernel.org, raspl@linux.ibm.com,
 netdev@vger.kernel.org
Date: Fri, 04 Dec 2026 09:49:31 +0000
Message-ID: <179637777112.3146.15137668627665027393@kernel.org>
In-Reply-To: <20261203-b4-disp-ba1ad55e-v3-6-6834ff90c5d0@proton.me>
References: <20261203-b4-disp-ba1ad55e-v3-6-6834ff90c5d0@proton.me>
X-sashiko-severity: Low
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

Thank you for your contribution! Sashiko AI review found more severe
issue(s) in other patches of this series. This mail is only an FYI, in case
you want to address the nit picks below when you respin.

Low priority / nit picks for your consideration:

- [Low] net/smc: unmarked lockless conn->urg_state access in
  smc_rx_update_consumer()

--

> diff --git a/net/smc/smc_rx.c b/net/smc/smc_rx.c
> --- a/net/smc/smc_rx.c
> +++ b/net/smc/smc_rx.c
> @@ -67,26 +67,38 @@ static int smc_rx_update_consumer(struct smc_sock *smc,
>  
>  	smc_curs_add(conn->rmb_desc->len, &cons, len);
>  
> -	/* did we process urgent data? */
> +	/* did we process urgent data? smc_cdc_msg_recv_action() sets a new
> +	 * mark under the socket spinlock, even while we own the socket:
> +	 * test again under it. A mark set after the first test is left to
> +	 * the next call, like one set after the unlock.
> +	 */
>  	if (conn->urg_state == SMC_URG_VALID || conn->urg_rx_skip_pend) {
> -		diff = smc_curs_sdiff(conn->rmb_desc->len, &cons,
> -				      &conn->urg_curs);
> -		if (sock_flag(sk, SOCK_URGINLINE)) {
> -			if (diff == 0) {
> -				force = true;
> -				rc = 1;
> -				conn->urg_state = SMC_URG_READ;
> +		local_bh_disable();
> +		bh_lock_sock(sk);
> +		if (conn->urg_state == SMC_URG_VALID ||
> +		    conn->urg_rx_skip_pend) {
> +			diff = smc_curs_sdiff(conn->rmb_desc->len, &cons,
> +					      &conn->urg_curs);
> +			if (sock_flag(sk, SOCK_URGINLINE)) {
> +				if (diff == 0) {
> +					force = true;
> +					rc = 1;
> +					conn->urg_state = SMC_URG_READ;
> +				}
> +			} else {
> +				if (diff == 1) {
> +					/* skip urgent byte */
> +					force = true;
> +					smc_curs_add(conn->rmb_desc->len,
> +						     &cons, 1);
> +					conn->urg_rx_skip_pend = false;
> +				} else if (diff < -1)
> +					/* we read past urgent byte */
> +					conn->urg_state = SMC_URG_READ;
>  			}
> -		} else {
> -			if (diff == 1) {
> -				/* skip urgent byte */
> -				force = true;
> -				smc_curs_add(conn->rmb_desc->len, &cons, 1);
> -				conn->urg_rx_skip_pend = false;
> -			} else if (diff < -1)
> -				/* we read past urgent byte */
> -				conn->urg_state = SMC_URG_READ;
>  		}
> +		bh_unlock_sock(sk);
> +		local_bh_enable();
>  	}
>  
>  	smc_curs_copy(&conn->local_tx_ctrl.cons, &cons, conn);

[Severity: Low]
With this patch the outer test becomes an intentional lockless fast
path. It is still a plain load of conn->urg_state and
conn->urg_rx_skip_pend. Meanwhile smc_cdc_handle_urg_data_arrival()
and smc_cdc_msg_recv_action() store to conn->urg_state from
softirq/tasklet context while holding only bh_lock_sock().

Nothing breaks functionally. The re-check under the spinlock decides
what actually happens, and a mark missed by the outer test is picked
up on the next call, as your comment says. But KCSAN will report this
as a data race, and the compiler is free to fuse or reload the
unmarked access.

Since the patch deliberately turns this into a double-checked
pattern, could the outer test use READ_ONCE() for both fields? The
writers would then need matching WRITE_ONCE(): the cdc paths, plus
the stores in smc_rx_update_consumer() and smc_rx_recv_urg().

The other lockless readers of urg_state already have the same issue:
smc_rx_recvmsg_data_available(), smc_rx_recvmsg() and smc_poll(). If
you would rather keep this fix minimal for stable, a follow-up that
annotates all of them would be fine too.

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261203-b4-disp-ba1ad55e-v3-0-6834ff90c5d0%40proton.me
