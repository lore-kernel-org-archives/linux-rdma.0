Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797399318;
	b=qD3XBwd5BG3Z/maINwP2n2n6f/XTPAGyTgparCAq+pp8xnG23tfuqTwrShHir21mxB1d
	 4UyQZ6sH3q61kZBYwxS+oAgOAJZrrPvhAfIvtY3TyXCtlC2ybT7IeiwA7eDRP8mLEN+wt
	 O8jW+FT82ED/J1HhDyF1v+CIjSmStP+CzZDI1s86t3XTuk/bms38JSqBFjoW6f0JUHQW7
	 eiBT8sF3w5dcKom59K3DOlCvZ2RMCSyy4S5kjZYHR+Yv2D2c7cC168aMtVGhpx4FE6UWD
	 oIXVGomLopNjccvYBb2stTlWcN4hKA0r4GN+aSA3JdQ/x3KfwP4F+7FKthtYtuitJeg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797399318;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=g2kgGx7qDcayaiKLl6z3hhRGg+rw5+Tz03HhKYmsMZ4=;
	b=IfO7G2JVkhYJGwknSeakcEUrEnlUe30nK+d2uH1I128V4wrWvNAda59CZ74N8Re1IBnm
	 3n1yfkpcUfsYId9ApF5Iv3vHFO/3XRn9GL9aDJl/pFFN73P2B1Jtk2wcaJivX6ZDgrOU6
	 YFnrI11fc7cv5H8x4z92GkOTh2GsjnREnYVHmWaLfRUHM/TkL7QAN5yCt+H5jJALYcVPz
	 tFB+FDQubUj3tLWKjACTBj1uzUl/ieQsMsrVvBZSycpzo5anW9RzUCjzT44A2GfBZW6k1
	 Nj5ZCjQ0WxTrW/FILUvfaCFwjBpcbWhPEcf22YSDN5vesd81ZRUt1nwAJ0Nwrk2/Yng==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HT68r9xb;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 568DC606A31D;
	Wed, 16 Dec 2026 05:35:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HT68r9xb
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BB6451F00936;
	Wed, 16 Dec 2026 05:35:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797399318;
	bh=g2kgGx7qDcayaiKLl6z3hhRGg+rw5+Tz03HhKYmsMZ4=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=HT68r9xbwo+Z7/BQqC5JSdvn9jH0HmC9BC8cmG8CIyGls4KS+nWxslvfMo0AUkRwg
	 7adroDFM/5izJMTF0oYz44xT1NqO5ap49RoxePdqvMjv/erLjWHacsdODutEXMmREi
	 zehJ9amBVvPxRYLtmgFieMg7WW7r3RAOZaQ1xzY/PBFtlDOXRjeHEyPz5uRWIf8YIX
	 Qp6SZAtNgy3T2xEIAk3Sxxykh0tzlWsV4DEwAaaV0U6BDH5UzWdkGGVlzD1tmtL2Ud
	 ib7XjERqo038F7gvN7gWkAHLMU+M7LICBdELG4rUeoVJa4l2yNnP5T+KXL7kZJOxUX
	 jg305QtDUqTdA==
Message-ID: <sashiko-outbox-272173@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH net-next] net/smc: make the SMC-R LLC wait timeouts
 configurable
Reply-To: sashiko-reviews@lists.linux.dev
To: "Mahanta Jambigi" <mjambigi@linux.ibm.com>
Cc: linux-rdma@vger.kernel.org, linux-s390@vger.kernel.org, "Heiko Carstens" <hca@linux.ibm.com>, "Vasily
 Gorbik" <gor@linux.ibm.com>, "Alexander Gordeev" <agordeev@linux.ibm.com>, "Christian
 Borntraeger" <borntraeger@linux.ibm.com>
In-Reply-To: <20261215053429.28527-2-mjambigi@linux.ibm.com>
References: <20261215053429.28527-2-mjambigi@linux.ibm.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: linux-rdma@vger.kernel.org
List-Id: <linux-rdma.vger.kernel.org>
List-Post: <mailto:linux-rdma@vger.kernel.org>
List-Help: <mailto:linux-rdma+help@vger.kernel.org>
List-Subscribe: <mailto:linux-rdma+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-rdma+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-rdma+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Wed, 16 Dec 2026 05:35:17 +0000

Thank you for your contribution! Sashiko AI review found 8 potential
issues to consider:
- [High] net/smc: mid-CLC CONFIRM_RKEY breaks connections when
  llc_wait_time >=3D 6s
- [High] net/smc: chained 30s LLC waits hold global handshake mutexes
  past 120s cap
- [Medium] net/smc: smc_llc_lgr_init() samples LLC timeouts from
  sock_net, not lgr->net
- [Medium] net/smc: smcr_clnt_conf_first_link() stalls global mutex on
  optional ADD_LINK
- [Medium] net/smc: smc_llc_send_message_wait() amplifies reboot/rmmod
  teardown stalls
- [Low] net/smc: smc_link_group comments misdescribe llc_wait_first_time
  usage
- [Low] net/smc: smc_llc_wait() logs spurious timeout warning on
  concurrent response
- [Low] net/smc: smc_sysctl_net_init() publishes new LLC sysctls before
  init
--

commit 7009f2ddfa66a225321ce6fb502990e84d2032de
Author: Mahanta Jambigi <mjambigi@linux.ibm.com>

net/smc: make the SMC-R LLC wait timeouts configurable

This commit exposes the SMC-R LLC wait timeouts as per-netns sysctls
(smcr_llc_wait_first_time and smcr_llc_wait_time, configurable up to 30
seconds), samples them into each link group at creation time, caps the
flow wait at 90 seconds, and adds rate-limited timeout warnings.

> diff --git a/net/smc/af_smc.c b/net/smc/af_smc.c
> index 912da20f5130f..3c61b9df01903 100644
> --- a/net/smc/af_smc.c
> +++ b/net/smc/af_smc.c

[ ... ]

> @@ -679,7 +679,7 @@ static int smcr_clnt_conf_first_link(struct smc_sock =
*smc)
> =20
>  	if (link->lgr->max_links > 1) {
>  		/* optional 2nd link, receive ADD LINK request from server */
> -		qentry =3D smc_llc_wait(link->lgr, NULL, SMC_LLC_WAIT_TIME,
> +		qentry =3D smc_llc_wait(link->lgr, NULL, link->lgr->llc_wait_time,
>  				      SMC_LLC_ADD_LINK);
>  		if (!qentry) {
>  			struct smc_clc_msg_decline dclc;

[Severity: Medium]
Should this optional second-link wait scale with lgr->llc_wait_time while
smc_connect_rdma() holds the host-global smc_client_lgr_pending mutex?

When connecting to a healthy single-link peer that does not send an
optional ADD_LINK (for example, an SMC-R v1 or v2.0 peer where max_links
is unconditionally 2), raising smcr_llc_wait_time up to 30 seconds stalls
connect() for up to 31 seconds and blocks all concurrent SMC-R client
connects host-wide behind smc_client_lgr_pending.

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
Are these field comments accurate?  First-contact link confirmation in
smcr_clnt_conf_first_link() and smcr_serv_conf_first_link() uses
llc_wait_time, while llc_wait_first_time is only used when confirming an
additional link in smc_llc_cli_conf_link() and smc_llc_srv_conf_link().

> diff --git a/net/smc/smc_llc.c b/net/smc/smc_llc.c
> index c9ccd8480369c..05b26ef09b37c 100644
> --- a/net/smc/smc_llc.c
> +++ b/net/smc/smc_llc.c

[ ... ]

> @@ -361,12 +371,23 @@ struct smc_llc_qentry *smc_llc_wait(struct smc_link=
_group *lgr,
>  {
>  	struct smc_llc_flow *flow =3D &lgr->llc_flow_lcl;
>  	u8 rcv_msg;
> +	int rc;
> =20
> -	wait_event_timeout(lgr->llc_msg_waiter,
> -			   (flow->qentry ||
> -			    (lnk && !smc_link_usable(lnk)) ||
> -			    list_empty(&lgr->list)),
> -			   time_out);
> +	rc =3D wait_event_timeout(lgr->llc_msg_waiter,
> +				(flow->qentry ||
> +				 (lnk && !smc_link_usable(lnk)) ||
> +				 list_empty(&lgr->list)),
> +				time_out);
> +	/* the client treats a missing ADD LINK as "go with one link" */
> +	if (!rc && (lgr->role !=3D SMC_CLNT || exp_msg !=3D SMC_LLC_ADD_LINK)) {
> +		pr_warn_ratelimited("smc: SMC-R lg %*phN net %llu LLC wait timeout: %u=
 ms, exp_msg 0x%x, flow %d, role %s, caller %pS\n",
> +				    SMC_LGR_ID_SIZE, &lgr->id,
> +				    lgr->net->net_cookie,
> +				    jiffies_to_msecs(time_out), exp_msg,
> +				    READ_ONCE(flow->type),
> +				    lgr->role =3D=3D SMC_CLNT ? "client" : "server",
> +				    (void *)_RET_IP_);
> +	}
>  	if (!flow->qentry ||
>  	    (lnk && !smc_link_usable(lnk)) || list_empty(&lgr->list)) {

[Severity: Low]
Can this log a spurious "LLC wait timeout" warning even when the exchange
succeeds?

CPU0                              CPU1
smc_llc_wait()
  wait_event_timeout() -> 0
                                  smc_llc_rx_response()
                                    smc_llc_flow_qentry_set(..., qentry)
  pr_warn_ratelimited(...)  <-- logs timeout
  if (!flow->qentry || ...)  /* false */
  return flow->qentry;       /* succeeds */

Gating the warning on !flow->qentry (or logging inside the failure branch)
would avoid false-positive warnings.

[ ... ]

> @@ -818,7 +840,16 @@ static int smc_llc_send_message_wait(struct smc_link=
 *link, void *llcbuf)
>  	if (rc)
>  		goto put_out;
>  	memcpy(wr_buf, llcbuf, sizeof(union smc_llc_msg));
> -	rc =3D smc_wr_tx_send_wait(link, pend, SMC_LLC_WAIT_TIME);
> +	llc_type =3D ((union smc_llc_msg *)llcbuf)->raw.hdr.common.llc_type;
> +	rc =3D smc_wr_tx_send_wait(link, pend, link->lgr->llc_wait_time);

[Severity: Medium]
Can scaling this TX completion wait to lgr->llc_wait_time cause long
synchronous stalls during reboot and module unload?

smc_llc_send_message_wait() is only called by
smc_llc_send_link_delete_all(), which iterates sequentially over every
sendable link in the link group.  On reboot or module unload,
smc_lgrs_shutdown() -> smc_smcr_terminate_all() runs that teardown
synchronously across every active link group.

Because RC QPs use infinite RNR retries (SMC_QP_RNR_RETRY =3D 7), a stalled
peer blocks each link for the full 30 seconds (60 to 90 seconds per link
group), scaling linearly with the number of link groups and risking reboot
watchdog or hung-task timeouts.  It also extends the lgr->llc_conf_mutex
write hold in smc_llc_process_srv_delete_link() by the same amount.

[ ... ]

> @@ -2229,6 +2266,10 @@ void smc_llc_lgr_init(struct smc_link_group *lgr, =
struct smc_sock *smc)
>  	init_waitqueue_head(&lgr->llc_msg_waiter);
>  	init_rwsem(&lgr->llc_conf_mutex);
>  	lgr->llc_testlink_time =3D READ_ONCE(net->smc.sysctl_smcr_testlink_time=
);
> +	/* the sysctls are in seconds, the link group copies in jiffies */
> +	lgr->llc_wait_first_time =3D
> +		READ_ONCE(net->smc.sysctl_smcr_llc_wait_first_time) * HZ;
> +	lgr->llc_wait_time =3D READ_ONCE(net->smc.sysctl_smcr_llc_wait_time) * =
HZ;

[Severity: Medium]
Should llc_wait_first_time and llc_wait_time be sampled from lgr->net
instead of sock_net(smc->clcsock->sk)?

In smc_lgr_create(), smc_llc_lgr_init() runs before lgr->net is set from
smc_ib_net(lnk->smcibdev), whereas lgr->buf_type is read from lgr->net
afterwards.  Under the default ib_devices_shared_netns=3Dtrue mode,
smcr_lgr_match() lets init_net and sibling namespaces reuse a link group
created by a socket in another namespace, so they inherit that other
namespace's LLC timeouts.

The new timeout warnings also log lgr->net->net_cookie alongside timeouts
sampled from sock_net, which misattributes the namespace in logs.

[ ... ]

> @@ -2299,7 +2340,7 @@ int smc_llc_do_confirm_rkey(struct smc_link *send_l=
ink,
>  	if (rc)
>  		goto out;
>  	/* receive CONFIRM RKEY response from server over RoCE fabric */
> -	qentry =3D smc_llc_wait(lgr, send_link, SMC_LLC_WAIT_TIME,
> +	qentry =3D smc_llc_wait(lgr, send_link, lgr->llc_wait_time,
>  			      SMC_LLC_CONFIRM_RKEY);

[Severity: High]
Does raising lgr->llc_wait_time to 6 seconds or more break
non-first-contact SMC-R connections and their TCP fallback?

On every connection reusing an existing link group, both sides call
smcr_lgr_reg_rmbs() -> smc_llc_flow_initiate() / smc_llc_do_confirm_rkey()
in the middle of the CLC handshake: the server before sending CLC ACCEPT
(smc_listen_rdma_reg()) and the client before sending CLC CONFIRM
(smc_connect_rdma()).  Meanwhile, the peer waits in smc_clc_wait_msg()
with the hardcoded 6-second CLC_WAIT_TIME.

When smcr_llc_wait_time is 6 to 30 seconds and RoCE is delayed past 6
seconds, the peer's CLC_WAIT_TIME expires first and returns -EAGAIN.
__smc_connect() converts that to -ETIMEDOUT and fails connect() without
falling back to TCP, and smc_listen_decline() closes the server socket
without TCP fallback instead of receiving SMC_CLC_DECL_ERR_REGBUF.

The commit message also states that the CLC handshake runs before the LLC
exchanges, which only holds for first-contact connections.

[ ... ]

> diff --git a/net/smc/smc_llc.h b/net/smc/smc_llc.h
> index 7e7a3162c68b3..99b35ea42683d 100644
> --- a/net/smc/smc_llc.h
> +++ b/net/smc/smc_llc.h
> @@ -17,8 +17,13 @@
> =20
>  #define SMC_LLC_FLAG_RESP		0x80
> =20
> -#define SMC_LLC_WAIT_FIRST_TIME		(5 * HZ)
> -#define SMC_LLC_WAIT_TIME		(2 * HZ)
> +/* LLC wait timeouts are configured per netns, in seconds */
> +#define SMC_LLC_WAIT_FIRST_TIME_DEF	5
> +#define SMC_LLC_WAIT_TIME_DEF		2
> +#define SMC_LLC_WAIT_FIRST_TIME_MAX	30
> +#define SMC_LLC_WAIT_TIME_MAX		30
> +/* keep a stuck flow wait below the default hung-task threshold */
> +#define SMC_LLC_FLOW_WAIT_MAX		(90 * HZ)

[Severity: High]
Do chained 30-second LLC waits still exceed the 120-second hung-task
threshold while holding the host-global handshake mutexes?

Both smc_client_lgr_pending (held across smcr_clnt_conf_first_link() and
smcr_lgr_reg_rmbs() in smc_connect_rdma()) and smc_server_lgr_pending
(held across smc_listen_find_device() and smcr_serv_conf_first_link() in
smc_listen_work()) are global across all network namespaces, and
smc_server_lgr_pending also serializes SMC-D.  With a 30-second timeout,
a single handshake can chain 120 to 150+ seconds of waits under these
mutexes, and goto again in smc_llc_flow_initiate() resets the 90-second
flow wait on contention.

Because both sysctls are writable per netns by CAP_NET_ADMIN in a
non-init user_ns, a container with RoCE access (or a stalled remote peer
when the sysctls are raised) can stall all SMC-R and SMC-D setups
host-wide past the hung-task threshold and saturate smc_hs_wq until
smc_hs_congested() forces TCP fallback host-wide.

> diff --git a/net/smc/smc_sysctl.c b/net/smc/smc_sysctl.c
> index f58cf256f61ab..c63738a50b7d6 100644
> --- a/net/smc/smc_sysctl.c
> +++ b/net/smc/smc_sysctl.c

[ ... ]

> @@ -240,6 +262,8 @@ int __net_init smc_sysctl_net_init(struct net *net)
>  	net->smc.sysctl_autocorking_size =3D SMC_AUTOCORKING_DEFAULT_SIZE;
>  	net->smc.sysctl_smcr_buf_type =3D SMCR_PHYS_CONT_BUFS;
>  	net->smc.sysctl_smcr_testlink_time =3D SMC_LLC_TESTLINK_DEFAULT_TIME;
> +	net->smc.sysctl_smcr_llc_wait_first_time =3D SMC_LLC_WAIT_FIRST_TIME_DE=
F;
> +	net->smc.sysctl_smcr_llc_wait_time =3D SMC_LLC_WAIT_TIME_DEF;

[Severity: Low]
Can concurrent procfs reads or writes race with initializing
sysctl_smcr_llc_wait_first_time and sysctl_smcr_llc_wait_time after
register_net_sysctl_sz()?

CPU0 (modprobe smc)               CPU1 (userspace)
smc_sysctl_net_init()
  register_net_sysctl_sz()
                                  proc_dointvec_minmax()
                                    READ_ONCE(*k_ptr)  <-- reads 0
  net->smc.sysctl_smcr_llc_... =3D 5

During module load on existing namespaces, a reader can observe 0 (outside
the [5, 30] and [2, 30] bounds), a write can succeed and immediately be
overwritten back to the default, and KCSAN can flag a data race.
Initializing these defaults before register_net_sysctl_sz() avoids the
race.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261215053429.2852=
7-2-mjambigi@linux.ibm.com?part=3D1
