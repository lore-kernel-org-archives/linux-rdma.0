Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797539677;
	b=cu/XutyaaIS/Ch+2UkhSlwJCggCBZeKmAucBY9D323JpKxq7Dtg0aDlInW+XH8/iwrRg
	 bF3zeJNdLjBo16RlNjejdoBUPRC/pzTN8yzDsflp4yt/XdM/zWvZEBRuAjtboIl8roXPk
	 pSjVZa5EaLekAj2Yucaen6r3/PcFUguEd4YKVx+xv8MPDXZT2y6K9zdp4ksrmuAcW71pZ
	 iy3NKEWNjbLZxJjvOMSsxutBQzCyIXFUMRR6ku3IKZZiO3hqCMzE+ErDAdDWQRND/c3Xa
	 9zmG+G/TR/h1gna6gbw28RhXKOtIS7XqpGi36A8rLMrp1iSq6JKqPxHa4JYbjxvV7Cg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797539677;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=xvmYfuxBUELF73vCc8+PA06U8wIKUnK29vFtPJ95okg=;
	b=cwz7DzyXY3/mV7lQgFv/0AeZRVfyADNjUJp3WMpgL17b6NfYcqk6ui3zEPigMtuOxnOa
	 9PRJIKZE+WOBX00X2150XfTFyZRykwWoG7RlqJcqSfR7PJT1L4X42IHG779AltTrXNB3J
	 Vwz48QeEummF4Pz+g6vIBGfoJeZl5kXHlIZrjm17akDTLWgCvy4TLtCRmDXhpdKk6Cxrp
	 gYVQdDTE146j9LYBUkyZISy3VBWFW57P9+RMtpkKZ+ZUbaVNY+meroVbJfoHElGMkqA4O
	 j5Tt3j58JmUIkFgEcM/CBfC3KN5iSVtYXzGi+SXA6QPlnQqq6MKPI79ty6ge3TANcpQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MIe3s72Z;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8E3C2606A31D;
	Thu, 17 Dec 2026 20:34:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MIe3s72Z
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 514C61F000DA;
	Thu, 17 Dec 2026 20:34:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797539677;
	bh=xvmYfuxBUELF73vCc8+PA06U8wIKUnK29vFtPJ95okg=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=MIe3s72ZacfkfFpvW1xTKDfOaF4S5D9vkEPfBEAvIsUtCV6B0CYgAbMQkL0ksCvW3
	 chK+RAg6qAIPd3ra8+QonnO/S5YYGgN3Xch9yEU0hh/Y3TwJGuRF0grdOKL9m/iBDl
	 ZfV5B10TA1k+ud0+nSFx7wDMODJQzo3uTQGZVA9WZcE0RU1z3iQfzjxi624U1Q9ASk
	 5kReTvaeVXDtNW/SGFOjCSoRSmAJzEsYg+T2nFjqRZ+Osyrwrsp4WLvQHcGhdEKtMO
	 3Pw0C+AsiMtUPtki91ojuK1SdLBexhZ7raWn+ii5VcaWGsJ3QkZHGiQZ2D+8Gu3El4
	 0Yk6g4Je5GQxQ==
Subject:
 Re: [PATCH net-next] net/smc: make the SMC-R LLC wait timeouts configurable
From: netdev-bot+sashiko@kernel.org
To: mjambigi@linux.ibm.com
Cc: davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org,
 pabeni@redhat.com, willemb@google.com, corbet@lwn.net,
 alibuda@linux.alibaba.com, dust.li@linux.alibaba.com, sidraya@linux.ibm.com,
 horms@kernel.org, skhan@linuxfoundation.org, rdunlap@infradead.org,
 tonylu@linux.alibaba.com, guwen@linux.alibaba.com, netdev@vger.kernel.org,
 linux-doc@vger.kernel.org, linux-rdma@vger.kernel.org,
 linux-s390@vger.kernel.org, hidayath@linux.ibm.com, pasic@linux.ibm.com
Date: Thu, 17 Dec 2026 20:34:35 +0000
Message-ID: <179753967588.3147.1967061826145017153@kernel.org>
In-Reply-To: <20261215053429.28527-2-mjambigi@linux.ibm.com>
References: <20261215053429.28527-2-mjambigi@linux.ibm.com>
X-sashiko-severity: High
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

Thank you for your contribution! Sashiko AI review found 4 potential
issue(s) to consider.

Critical: 0 · High: 1 · Medium: 1 · Low: 2

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [High] net/smc: mid-CLC CONFIRM_RKEY breaks connections when
  llc_wait_time >= 6s
- [Medium] The patch makes every LLC wait configurable up to 30 s and
  caps only the flow wait in smc_llc_flow_initiate() at 90 s.
- [Low] The new field comments in struct smc_link_group
  (net/smc/smc_core.h) describe the wrong role for each timeout: -…
- [Low] The new smcr_llc_wait_time doc says "The link-group flow wait
  uses ten times this value but is capped at 90 seconds", as if there…

--

net/smc: make the SMC-R LLC wait timeouts configurable

This commit replaces the hardcoded SMC-R LLC wait timeouts with two
per-netns sysctls, smcr_llc_wait_first_time and smcr_llc_wait_time. Both
can be raised to 30 seconds, and the flow wait is capped at 90 seconds.
It also adds rate-limited warnings when an LLC wait expires.

> diff --git a/Documentation/networking/smc-sysctl.rst b/Documentation/networking/smc-sysctl.rst
> index 93cc6244f6c85..479aa7c5c60a6 100644
> --- a/Documentation/networking/smc-sysctl.rst
> +++ b/Documentation/networking/smc-sysctl.rst
> @@ -42,6 +42,27 @@ smcr_testlink_time - INTEGER

[ ... ]

> +smcr_llc_wait_time - INTEGER
> +	How long all other LLC exchanges on an SMC-R link wait for the peer's
> +	response before the exchange is abandoned. The value is in seconds and
> +	ranges from 2 to 30. The link-group flow wait uses ten times this
> +	value but is capped at 90 seconds, and the client's first CONFIRM_LINK
> +	wait uses twice this value. A link group samples the value when it is

[Severity: Low]

Does this text cover every flow wait? Two places wait on
lgr->llc_flow_waiter for the local flow to become idle.

smc_llc_flow_initiate() uses min(10 * llc_wait_time,
SMC_LLC_FLOW_WAIT_MAX). The client branch of smcr_link_down() uses only
1x llc_wait_time:

net/smc/smc_core.c:smcr_link_down() {
    ...
			wait_event_timeout(lgr->llc_flow_waiter,
				(list_empty(&lgr->list) ||
				 lgr->llc_flow_lcl.type == SMC_LLC_FLOW_NONE),
				lgr->llc_wait_time);
    ...
}

The 1x factor was already there before this patch, but this documentation
is new. Should it say that link-down handling waits only 1x
llc_wait_time for an ongoing flow before it sends DELETE LINK and clears
the link?

> diff --git a/net/smc/af_smc.c b/net/smc/af_smc.c
> index 912da20f5130f..3c61b9df01903 100644
> --- a/net/smc/af_smc.c
> +++ b/net/smc/af_smc.c
> @@ -633,7 +633,7 @@ static int smcr_clnt_conf_first_link(struct smc_sock *smc)
>  	 * timeout by default can temporarily avoid decline messages of
>  	 * both sides crossing or colliding
>  	 */
> -	qentry = smc_llc_wait(link->lgr, NULL, 2 * SMC_LLC_WAIT_TIME,
> +	qentry = smc_llc_wait(link->lgr, NULL, 2 * link->lgr->llc_wait_time,
>  			      SMC_LLC_CONFIRM_LINK);

[Severity: Medium]

The 90 second cap in smc_llc_flow_initiate() limits a single sleep. Can
several of these waits now run back to back while a global mutex is
held?

smc_connect_rdma() takes smc_client_lgr_pending and holds it across
smcr_clnt_conf_first_link():

smc_connect_rdma()
    mutex_lock(&smc_client_lgr_pending);
    ...
    smcr_clnt_conf_first_link()
        smc_llc_wait(..., 2 * llc_wait_time, SMC_LLC_CONFIRM_LINK)  60s max
        smc_llc_wait(..., llc_wait_time, SMC_LLC_ADD_LINK)          30s max
        smc_llc_cli_add_link()        under down_write(llc_conf_mutex)
            rkey exchange rounds, llc_wait_time each, rmbs_lock held
            smc_llc_cli_conf_link(), llc_wait_first_time            30s max
    ...
    mutex_unlock(&smc_client_lgr_pending);

For connections that are not first contact, smcr_lgr_reg_rmbs() runs
under the same mutex. It calls smc_llc_flow_initiate(), which can wait up
to 90s per round with goto again, and then smc_llc_do_confirm_rkey(),
which can wait up to 30s.

On the server side, smc_listen_work() holds smc_server_lgr_pending
across this chain:

smc_listen_rdma_finish()->smcr_serv_conf_first_link()->smc_llc_srv_add_link()

That chain includes the send completion, CONFIRM_LINK, ADD_LINK and rkey
exchange waits, plus the CONFIRM_LINK wait that uses llc_wait_first_time.

Other connect() callers and listen workers sleep in TASK_UNINTERRUPTIBLE
inside mutex_lock() for the sum of the waits of every holder queued ahead
of them.

Take smcr_llc_wait_time=30 with a broken RoCE path. Each first-contact
client then holds smc_client_lgr_pending for about 61 seconds: the 60s
CONFIRM_LINK timeout plus CLC_WAIT_TIME_SHORT. Before this patch each
holder kept the mutex for about 4 seconds.

Would a third concurrent connect() then block in mutex_lock() for about
120 seconds and trigger a hung task report?

The mutexes are global but the sysctls are per netns. Raising the value
in one netns therefore also lengthens lock hold times for SMC-R users in
every other netns.

The commit message says:

    The flow wait, which uses ten times the steady-state value, is
    capped at 90 seconds to stay below the default hung-task threshold

Should that claim be qualified, or should the total time these global
mutexes are held be bounded?

[ ... ]

> diff --git a/net/smc/smc_core.h b/net/smc/smc_core.h
> index bff4c9e177929..a1f2e090f7bbf 100644
> --- a/net/smc/smc_core.h
> +++ b/net/smc/smc_core.h
> @@ -359,6 +359,10 @@ struct smc_link_group {
>  						/* protects llc flow */
>  			int			llc_testlink_time;
>  						/* link keep alive time */
> +			int			llc_wait_first_time;
> +						/* first-contact LLC wait, jiffies */
> +			int			llc_wait_time;
> +						/* steady-state LLC wait, jiffies */

[Severity: Low]

Are these two comments the wrong way round?

llc_wait_first_time is only used by smc_llc_cli_conf_link() and
smc_llc_srv_conf_link(). Both are the CONFIRM LINK waits for an
additional link, reached from smc_llc_cli_add_link() and
smc_llc_srv_add_link().

The first-contact CONFIRM LINK waits in smcr_clnt_conf_first_link() and
smcr_serv_conf_first_link() use llc_wait_time.

The new smc-sysctl.rst text matches the code. These struct comments
contradict both the documentation and the call sites.

[ ... ]

> diff --git a/net/smc/smc_llc.c b/net/smc/smc_llc.c
> --- a/net/smc/smc_llc.c
> +++ b/net/smc/smc_llc.c
> @@ -2299,7 +2340,7 @@ int smc_llc_do_confirm_rkey(struct smc_link *send_link,
>  	if (rc)
>  		goto out;
>  	/* receive CONFIRM RKEY response from server over RoCE fabric */
> -	qentry = smc_llc_wait(lgr, send_link, SMC_LLC_WAIT_TIME,
> +	qentry = smc_llc_wait(lgr, send_link, lgr->llc_wait_time,
>  			      SMC_LLC_CONFIRM_RKEY);
>  	if (!qentry || (qentry->msg.raw.hdr.flags & SMC_LLC_FLAG_RKEY_NEG))
>  		rc = -EFAULT;

[Severity: High]
Does the reasoning in the commit message hold for connections that
reuse an existing link group?

The commit message says the CLC handshake runs before the LLC
exchanges. That holds for first contact. When the link group already
exists, both peers run smcr_lgr_reg_rmbs() in the middle of the CLC
handshake. That call ends in smc_llc_do_confirm_rkey(), which now
waits up to lgr->llc_wait_time for the CONFIRM RKEY response.

On the server, the CONFIRM RKEY exchange runs before ACCEPT is sent:

smc_listen_work()
    smc_listen_find_device()
        smc_find_rdma_v{1,2}_device_serv()
            smc_listen_rdma_reg()
                smcr_lgr_reg_rmbs()
                    smc_llc_do_confirm_rkey()    llc_wait_time
    smc_clc_send_accept()

Meanwhile the client waits for ACCEPT in smc_connect_clc() with
CLC_WAIT_TIME, which is a fixed 6 seconds.

On the client, the exchange runs before CONFIRM is sent:

smc_connect_rdma()
    smcr_lgr_reg_rmbs()
        smc_llc_do_confirm_rkey()                llc_wait_time
    smc_clc_send_confirm()

Meanwhile the server waits for CONFIRM in smc_listen_work(), again
with CLC_WAIT_TIME.

With the old 2 second value the CONFIRM RKEY wait always expired
first. The registering side then returned SMC_CLC_DECL_ERR_REGBUF and
sent a DECLINE, and both peers fell back to TCP.

With smcr_llc_wait_time set to 6 or more, the peer's CLC wait expires
first. That includes the value of 10 used in the testing described
above. smc_clc_wait_msg() returns -EAGAIN, and __smc_connect() turns
it into -ETIMEDOUT. smc_connect_decline_fallback() then fails
connect(), because the reason code is negative. On the server,
smc_listen_decline() sees a negative code and calls
smc_listen_out_err() instead of falling back to TCP.

So for a second connection to the same peer, a CONFIRM RKEY response
delayed beyond 6 seconds still fails the connection. A lost response
now causes a hard connect() failure, or a closed server socket,
instead of the TCP fallback that the default value provides.

Was the non-first-contact case covered by the testing? Should the
CONFIRM RKEY wait during connection setup stay below CLC_WAIT_TIME,
should the CLC waits scale with llc_wait_time, or should the sysctl
range be limited? The commit message sentence about the CLC handshake
probably also needs to say it applies only to first contact.

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261215053429.28527-2-mjambigi%40linux.ibm.com
