Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798131718;
	b=pgRP9uDIJ2NxTzCcV2ED+qGC+lgyRs76XFMU9mUgPowIaah6fYOF7Ev+K2HkXSs6JUzB
	 A/TdsKc7exIw9jrSva82hWqEQCQEFCuygdacVvr9KSrOrMEYhE5dvSbL+ppPz6A9TUlHW
	 +nVJ7XN3x4ObUxII0NOsa2E4F6TiHhOMbtoJsi2i854w2du+yaDlDTkEY4OPnkYf5eRQ1
	 BYUBPgLwx1pHHqEVyxtMMxZDhkw4Q4Yq7E+41epEmDcIFYlUxNPdJr3vyxT4vIUdjVgAO
	 tTDBTpt4Y8GivHAdteO1gT44AXrUkrkQv2czUOPFBd4kEQ25KfG2VftQf0KQKOGR6pg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798131718;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=lgXoqsgkM+6m7G270C8BVvXiQsM2akCulMC9jJQV8C0=;
	b=Oa9LcDj6L0ebpfRS+xW/GSGRbNxJkHOj0/bWEGcYSuy9F5+4FpwA/Aib11d/Zh/Gqv+d
	 XrqCBC5pEs/Vi1a1xNkU4sCQv+F7K29XqTgXz6PQEIdIMzJn3BbSBSIu3LdrViM3YZgoB
	 zbggXv3ZrPp19gEmUZTL81wjNq7A3E57Hvmmz/PqIeij8+Yxx6UkPgV6TR1zCBjPzKxri
	 4cTBThMojNuAscva1E/9KEmGiqJWESh6cfnoqtcyMS40s5ZJGix/uPmZNVmfF7vOpBiI8
	 dcMVXo61t2y4Z0MkpPy5RhwWXzisVVQk8MT598dA4iGilS6WGuvOhk8ctQlmTbZRstQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dFYeEyjR;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ABCFF606A31A;
	Thu, 24 Dec 2026 17:01:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dFYeEyjR
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 041441F000DA;
	Thu, 24 Dec 2026 17:01:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798131718;
	bh=lgXoqsgkM+6m7G270C8BVvXiQsM2akCulMC9jJQV8C0=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=dFYeEyjReW/Oj3shtFdG6TPzhARHXkL5Wch3WHab3YZgQ3cID2wHL/dgOmqu9H6Xq
	 hTCXQNnoDOgOPK3MM/eGdQPr7pfKrHsu/UxWo3YQ49mZiL6Bhr+Y2z7COV73P5p8+a
	 ZPPKPKXwhVrTaCyRmiuATHahDwD8b2HyMSLqkeQE2oQLzBhkT1akDInbaB25L5in+4
	 kopTwxURZG0ibPFW17+Y8qQIUsNBjYvDG9Wa7OY4/OpsbBeZJq7z/Ghb6m3mXfJuWH
	 HTyeOgHVUwn/Br/ftMzgQU5y7QeVzxzKNAUizHxckgPzvloSRqC2tbv0scXfP7/ilO
	 5Q9hejRpiWsmQ==
Message-ID: <sashiko-outbox-287546@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] net/smc: update link references in
 smc_cdc_msg_validate()
Reply-To: sashiko-reviews@lists.linux.dev
To: "Ruofan Zhu" <zhuzhuzhuzai@gmail.com>, linux-rdma@vger.kernel.org, linux-s390@vger.kernel.org
Cc: "Heiko Carstens" <hca@linux.ibm.com>, "Vasily Gorbik" <gor@linux.ibm.com>, "Alexander
 Gordeev" <agordeev@linux.ibm.com>, "Christian Borntraeger" <borntraeger@linux.ibm.com>
In-Reply-To: <20261223170145.74857-1-zhuruofan.zrf@alibaba-inc.com>
References: <20261223170145.74857-1-zhuruofan.zrf@alibaba-inc.com>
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
Date: Thu, 24 Dec 2026 17:01:57 +0000

Thank you for your contribution! Sashiko AI review found 6 potential
issues to consider:
- [High] net/smc: smc_cdc_msg_validate() races with smc_conn_free() and
  unregister
- [High] net/smc: smc_cdc_msg_validate() races with smc_connect_rdma()
  in SMC_INIT
- [High] net/smc: smc_cdc_msg_validate() switches conn->lnk to
  inactive/deleting link
- [High] net/smc: smc_cdc_msg_validate() races with smc_conn_create()
  before link hold
- [Low] net/smc: missing Fixes trailer on smc_cdc_msg_validate() bug fix
- [Low] net/smc: commit message misstates diff < 0 check in
  smc_cdc_msg_validate()
--

commit 4d1927fb4072757eba3a88b66aecb93e8481731b
Author: Ruofan Zhu <zhuzhuzhuzai@gmail.com>

> net/smc: update link references in smc_cdc_msg_validate()
>
> smc_cdc_msg_validate() overwrites conn->lnk directly when a stale CDC
> sequence number is received.  This bypasses the per-link connection
> count and link reference held by the connection, so the link can be
> freed while conn->lnk still points to it and QP completion then
> dereferences the freed link.

[Severity: Low]
Is "stale CDC sequence number" accurate here?

smc_cdc_msg_validate() computes diff =3D conn->local_rx_ctrl.seqno - recv_s=
eq
as an s16 and only enters the abort block when diff < 0.  That happens for
an unseen sequence number ahead of local_rx_ctrl.seqno (indicating lost CDC
messages during failover), while a stale already-seen sequence number gives
diff >=3D 0 and skips this path.

> Use smc_switch_link_and_count() under send_lock, as the connection
> switch paths do, so the old link reference is dropped and the new link
> reference and count are taken.
>
> Signed-off-by: Ruofan Zhu <zhuruofan.zrf@alibaba-inc.com>

[Severity: Low]
This is a standalone fix for a link refcount imbalance and use-after-free.
Should it include:

  Fixes: 20c9398d3309 ("net/smc: Resolve the race between SMC-R link access=
 and clear")

Commit 07d51580ff65 ("net/smc: Add connection counters for links") also
missed smc_cdc_msg_validate() when introducing conn_cnt and
smc_switch_link_and_count().

> diff --git a/net/smc/smc_cdc.c b/net/smc/smc_cdc.c
> index 32d6d03df3214..bb389dad3c25e 100644
> --- a/net/smc/smc_cdc.c
> +++ b/net/smc/smc_cdc.c
> @@ -319,7 +319,8 @@ static void smc_cdc_msg_validate(struct smc_sock *smc=
, struct smc_cdc_msg *cdc,
>  		conn->out_of_sync =3D 1;	/* prevent any further receives */
>  		spin_lock_bh(&conn->send_lock);
>  		conn->local_tx_ctrl.conn_state_flags.peer_conn_abort =3D 1;
> -		conn->lnk =3D link;
> +		if (conn->lnk !=3D link)
> +			smc_switch_link_and_count(conn, link);
>  		spin_unlock_bh(&conn->send_lock);

[Severity: High]
Can smc_switch_link_and_count() here race with smc_conn_free() and double-p=
ut
the old link while leaking a reference on the new link?

smc_cdc_rx_handler() drops lgr->conns_lock before calling
smc_cdc_msg_validate(), and sock_hold(&smc->sk) does not stop connection
teardown.  smc_conn_free() reads conn->lnk and calls smcr_link_put(conn->ln=
k)
without holding conn->send_lock or clearing conn->lnk:

CPU0                              CPU1
smc_cdc_rx_handler()
  read_lock_bh(&lgr->conns_lock)
  conn =3D smc_lgr_find_conn(...)
  sock_hold(&smc->sk)
  read_unlock_bh(&lgr->conns_lock)
                                  smc_conn_free()
                                    smc_lgr_unregister_conn(conn)
                                      atomic_dec(&old_lnk->conn_cnt)
                                    smcr_link_put(old_lnk)
smc_cdc_msg_validate()
  spin_lock_bh(&conn->send_lock)
  smc_switch_link_and_count(...)
    atomic_dec(&old_lnk->conn_cnt)
    smcr_link_put(old_lnk)        <-- double put / use-after-free
    smcr_link_hold(link)          <-- leaked reference

The second smcr_link_put(old_lnk) can underflow old_lnk->refcnt or trigger
__smcr_link_clear() while old_lnk is still active, and the new link referen=
ce
is never released because conn->freed is already set, which can block IB
device removal in smc_smcr_terminate_all().

Separately, smc_conn_kill() calls __smc_lgr_unregister_conn() without
conn->send_lock, so racing with it double-decrements old_lnk->conn_cnt and
leaks link->conn_cnt.  During a server SMC-Rv2 to SMC-Rv1 handshake retry,
smcr_lgr_conn_assign_link() also sets conn->lnk =3D NULL without send_lock,
which causes a NULL pointer dereference in smc_switch_link_and_count().

[Severity: High]
Can this underflow old_lnk->refcnt and double-hold the new link when racing
with smc_conn_create()?

When reusing an existing SMC-R link group, smc_conn_create() inserts conn
into lgr->conns_all and drops lgr->conns_lock before calling
smcr_link_hold(conn->lnk).  Unlike smc_switch_conns(), smc_cdc_msg_validate=
()
does not skip connections in SMC_INIT state, so a peer sharing the link gro=
up
can send a failover_validation CDC frame with the sequential
alert_token_local on another link in that window:

CPU0                              CPU1
smc_conn_create()
  smc_lgr_register_conn(...)
  write_unlock_bh(&lgr->conns_lock)
                                  smc_cdc_rx_handler()
                                    smc_cdc_msg_validate()
                                      smc_switch_link_and_count(conn, link)
                                        smcr_link_put(old_lnk) <-- underflow
                                        conn->lnk =3D link
                                        smcr_link_hold(link)
  smcr_link_hold(conn->lnk)       <-- double hold on link

If no other connection uses old_lnk, the unmatched smcr_link_put(old_lnk)
drops its refcount to zero and runs __smcr_link_clear() on an active link,
while the late smcr_link_hold(conn->lnk) leaks a reference on the new link.

[Severity: High]
Can smc_cdc_msg_validate() also race with the unlocked
smc_switch_link_and_count() in smc_connect_rdma()?

While a client socket is still in SMC_INIT after smc_conn_create(),
smc_connect_rdma() switches to the server-assigned link via
smc_switch_link_and_count() without holding conn->send_lock.  Because
smc_cdc_msg_validate() does not skip SMC_INIT connections, a peer sharing t=
he
link group can trigger a concurrent link switch:

CPU0                              CPU1
smc_connect_rdma()                smc_cdc_msg_validate()
  /* no conn->send_lock */          spin_lock_bh(&conn->send_lock)
  smc_switch_link_and_count(...)    smc_switch_link_and_count(...)
    atomic_dec(&old_lnk->conn_cnt)    atomic_dec(&old_lnk->conn_cnt)
    smcr_link_put(old_lnk)            smcr_link_put(old_lnk) <-- double put
    conn->lnk =3D srv_lnk               conn->lnk =3D rx_lnk
    smcr_link_hold(srv_lnk)           smcr_link_hold(rx_lnk) <-- one leaked

Both paths can load the same initial conn->lnk, double-putting old_lnk
(refcount underflow or premature __smcr_link_clear() use-after-free) while
leaking refcnt and conn_cnt on whichever target link is overwritten.

[Severity: High]
Should this verify smc_link_active(link) before switching conn->lnk onto
link?

In smc_llc_process_srv_delete_link(), after smc_link_downing() marks lnk_del
inactive and smc_switch_conns() migrates connections off it, the server wai=
ts
in smc_llc_wait() for the peer's DELETE_LINK reply before calling
smcr_link_clear(lnk_del, true).  During that peer-controlled window, lnk_del
can still receive CDC frames.

If a failover_validation CDC message arrives on lnk_del for an SMC_ACTIVE
connection, smc_switch_link_and_count() moves conn->lnk back onto lnk_del a=
nd
takes smcr_link_hold(lnk_del).  Because smc_close_active_abort() transitions
SMC_ACTIVE to SMC_CLOSED without calling smc_conn_free(), smcr_link_clear()
cannot drop lnk_del->refcnt to zero, pinning the link slot, its WR buffers,
and smcibdev->lnk_cnt until userspace closes the socket.

For an SMC_INIT connection, switching conn->lnk onto lnk_del also leaves
conn->lnk pointing at a link whose roce_qp is cleared by smcr_link_clear()
and whose RMB MR is skipped by smcr_lgr_reg_rmbs(), causing a NULL pointer
dereference in smcr_clc_prep_confirm_accept().

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261223170145.7485=
7-1-zhuruofan.zrf@alibaba-inc.com?part=3D1
