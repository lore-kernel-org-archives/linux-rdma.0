Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798531572;
	b=f+zrHkBtioZ9RhS0MvkQC9Nf1LK/scTFWvyAsVEcOFr2RpNtuVug9xUQSybzdrEv+IIJ
	 5pzgRS55zCfpTFrRCgJqRO1O/X/HdjDPCiQDwaMXI7I3DDGcMMxJ7THO7uTARM5ezEbpQ
	 vW7RzR1gyrHxGTmKDNi3pkb5cpNyUaE+bqckzPX3f+2XxVHLAXPd3bHRqqnpTo1mR4uRG
	 Ud3CHJWl4OtCmxaYCKzN7CKMEKb4TfdZWk7ISBcdPPIz0PZA709zq9lcnpOboOE7d1Tfl
	 ilwUL70a6kSjIuU3UY4dFOgEEW+gfuChkiE9XjDLrzx+z0AthYbxZmaPIATn1hL7hgA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798531572;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=4iurvfoIZnIMYTa5BzDbffWb6x3UkGtCCqMwa1n+cyY=;
	b=VLPzVId/T2euHVIOfme1pirPfuLlgVsekwCP4f4Ie/10SyfDqkix9AFCA1WK7peqMn3k
	 HkWOeTH388MceTvTP8CSSg2Gs6v51fzbZ4Qtf7wEqJwUiwLf5muwVqcgNdZgmxFi8tiVs
	 V5JxS7W45k7LqIBj+Nz2+UnwqhxcHAu59R+g3ubTCB6xz6OPRABmWlyj+3z+0dHAjaIlS
	 wa/Q1PB+ZrrZfppRY33u4Lxv7Nxc1dK3Fbl/0LCgyMHOBhr64Xru5nLy3L3T7Ii7CeBtC
	 padQSQ7NooDbdgL1H0lZt4fFXaHAgUA/PZusBrpUwtc6oDsJWdMYcbW/5G8kuODMQXw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nQmsXtmA;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8EBF1606A31F;
	Tue, 29 Dec 2026 08:06:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nQmsXtmA
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 041831F000D9;
	Tue, 29 Dec 2026 08:06:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798531572;
	bh=4iurvfoIZnIMYTa5BzDbffWb6x3UkGtCCqMwa1n+cyY=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=nQmsXtmA+4jizSC8bqLqccWkpAswThbUVrlsaxhVb7z6m2gc7kPjjpBfyH6cFvJ2v
	 wXz4b6a/vI2pPE4gZd8YqAMTFzWQ83omVLUNBHxFyd0PGyH5mPw/W7Y4IuJ9PdRrQD
	 8L+dbfSuRidm9wwslU9B+wP14ZWlNhQLJU5SITjpMEnMRi3N6I1q79nimkslVlB2/6
	 D86A5Btuv8aOf2d3/oR0wvq2EVFqH3GQP8OMInHUys0ZM0sGMZSSdxiZkT8DK1A/BG
	 uyh1N1n7Z2P0CZW4/OmnCbmh+6C3eFvMOowPokGvQJ8JltemboEIn9q6fqhSE7Qfb+
	 KFwEM3WM6Usaw==
Subject:
 Re: [PATCH net v3] net/smc: skip CDC receive action after connection teardown
From: netdev-bot+sashiko@kernel.org
To: bestswngs@gmail.com
Cc: alibuda@linux.alibaba.com, dust.li@linux.alibaba.com,
 sidraya@linux.ibm.com, mjambigi@linux.ibm.com, tonylu@linux.alibaba.com,
 guwen@linux.alibaba.com, davem@davemloft.net, edumazet@kernel.org,
 kuba@kernel.org, pabeni@redhat.com, willemb@google.com, horms@kernel.org,
 linux-rdma@vger.kernel.org, linux-s390@vger.kernel.org,
 netdev@vger.kernel.org, linux-kernel@vger.kernel.org, xmei5@asu.edu,
 stable@vger.kernel.org
Date: Tue, 29 Dec 2026 08:06:10 +0000
Message-ID: <179853157049.2435140.7373785155930851787@kernel.org>
In-Reply-To: <20261225075703.2659345-2-bestswngs@gmail.com>
References: <20261225075703.2659345-2-bestswngs@gmail.com>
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

Thank you for your contribution! Sashiko AI review found 2 potential
issue(s) to consider.

Critical: 0 (3) · High: 2 (2) · Medium: 0 · Low: 0 (1)

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

New issues:
- [High] The new `!smc->conn.freed` guard in smc_cdc_msg_recv()
  (net/smc/smc_cdc.c:431) does not close the stale conn->rmb_desc…
- [High] conn->freed is a reusable boolean, so smc_cdc_msg_recv()
  (net/smc/smc_cdc.c:431) cannot detect that the connection was freed…

Pre-existing issues:
- [Critical] This problem wasn't introduced by this patch, but
  smc_conn_create() publishes a connection in lgr->conns_all through…
- [Critical] This problem wasn't introduced by this patch, but
  smc_cdc_msg_validate() assigns `conn->lnk = link`…
- [Critical] This problem wasn't introduced by this patch, but the
  producer cursor count in a peer's CDC message is never checked against…
- [High] This problem wasn't introduced by this patch, but
  smc_buf_unuse() (net/smc/smc_core.c:1246) releases conn->sndbuf_desc…
- [High] This problem wasn't introduced by this patch, but the
  failover_validation path in smc_cdc_rx_handler() still runs without…
- [Low] This problem wasn't introduced by this patch, but the comment on
  `freed` in struct smc_connection (net/smc/smc.h:282) says "normal…

--

net/smc: skip CDC receive action after connection teardown

This commit updates conn->freed under sk_lock.slock in smc_conn_free() and
smc_conn_create(), and makes smc_cdc_msg_recv() skip
smc_cdc_msg_recv_action() when conn->freed is set. The goal is to stop the
CDC receive path from dereferencing conn->rmb_desc after smc_buf_unuse() has
returned or freed the buffer.

> diff --git a/net/smc/smc_cdc.c b/net/smc/smc_cdc.c
> index 32d6d03df3214..499a2473b79b4 100644
> --- a/net/smc/smc_cdc.c
> +++ b/net/smc/smc_cdc.c
> @@ -428,7 +428,8 @@ static void smc_cdc_msg_recv(struct smc_sock *smc, struct smc_cdc_msg *cdc)
>  {
>  	sock_hold(&smc->sk);
>  	bh_lock_sock(&smc->sk);
> -	smc_cdc_msg_recv_action(smc, cdc);
> +	if (!smc->conn.freed)

[Severity: High]
Can smc_cdc_msg_recv() still reach a stale conn->rmb_desc when the handshake
retries on the same smc_sock?

smc_buf_unuse() in net/smc/smc_core.c releases or frees the RMB descriptor,
but conn->rmb_desc is not cleared. smc_conn_create() then sets conn->freed
back to 0 before a new RMB exists.

On the server, the sequence would be:

smc_find_rdma_v2_device_serv()
  smc_listen_rdma_init()         /* conn->rmb_desc assigned */
  smc_listen_rdma_reg()          /* fails, is_reg_err may be set */
  smc_conn_abort()
    smc_conn_free()
      smc_buf_unuse()
        smcr_buf_unuse()
          smc_buf_free()         /* conn->rmb_desc now dangling */

smc_find_rdma_v1_device_serv()
  smc_listen_rdma_init()
    smc_conn_create()            /* back in conns_all, freed = 0 */
    smc_buf_create()             /* can sleep before rmb_desc is replaced */

If the retry reuses a link group with an active link, a CDC message that
resolves to this connection before __smc_buf_create() assigns the new
descriptor passes the freed check. smc_cdc_msg_recv_action() then does:

	diff_prod = smc_curs_diff(conn->rmb_desc->len, &prod_old,
				  &conn->local_rx_ctrl.prod);

Is that a use-after-free read of the old descriptor?

Would it work to clear the descriptor pointers under slock when they are
released and test conn->rmb_desc here, or to clear conn->freed only after the
new buffers are installed?

[Severity: High]
Is a boolean enough to detect that the connection was freed and then
re-created after the lookup in smc_cdc_rx_handler()?

The handler drops lgr->conns_lock before slock is taken, and the lookup is
not rechecked afterwards:

CPU0                                  CPU1
smc_cdc_rx_handler()
  conn = smc_lgr_find_conn()
  sock_hold()
  read_unlock_bh(conns_lock)
                                      smc_listen_rdma_reg() fails
                                      smc_conn_abort()
                                        smc_conn_free()
                                          conn->freed = 1
                                      smc_conn_create()  /* V1 retry */
                                        new alert_token_local
                                        conn->freed = 0
  smc_cdc_msg_recv()
    bh_lock_sock()
    conn->freed == 0
    smc_cdc_msg_recv_action()

In this case a message for the old registration is processed against the new
one. Before the new RMB is installed, that dereferences the stale
conn->rmb_desc. After it is installed, old cursors and state flags are
applied to the new connection.

Should the receive path confirm under slock that conn->lgr and
conn->alert_token_local still match the link group and cdc->token used for
the lookup?

> +		smc_cdc_msg_recv_action(smc, cdc);

[Severity: Critical]
This is a pre-existing issue, but is the producer cursor count from the peer
ever checked against the RMB size before smc_cdc_msg_recv_action() uses it?

smc_cdc_cursor_to_host() in net/smc/smc_cdc.h only rejects cursors that
appear to move backwards:

	temp.count = ntohl(net.count);
	temp.wrap = ntohs(net.wrap);
	if ((old.wrap > temp.wrap) && temp.wrap)
		return;
	if ((old.wrap == temp.wrap) &&
	    (old.count > temp.count))
		return;

If the peer sends a count larger than the RMB with urg_data_present set,
smc_cdc_handle_urg_data_arrival() in net/smc/smc_cdc.c does:

	conn->urg_rx_byte = *(base + conn->urg_curs.count - 1);

Can this read outside the RMB in softirq context?

Without the urgent flag, the inflated diff_prod is added to
conn->bytes_to_rcv. smc_rx_recvmsg() in net/smc/smc_rx.c limits the first
chunk to the RMB length, but not the second:

	chunk_len = copylen - chunk_len; /* remainder */

With a large enough user buffer, can memcpy_to_msg() then copy memory beyond
the RMB to user space?

>  	bh_unlock_sock(&smc->sk);
>  	sock_put(&smc->sk); /* no free sk in softirq-context */
>  }
> diff --git a/net/smc/smc_core.c b/net/smc/smc_core.c
> index 747d13adcb7b5..b204c5e1ff705 100644
> --- a/net/smc/smc_core.c
> +++ b/net/smc/smc_core.c
> @@ -1285,7 +1285,9 @@ void smc_conn_free(struct smc_connection *conn)
>  		 */
>  		return;
>  
> +	spin_lock_bh(&smc->sk.sk_lock.slock);
>  	conn->freed = 1;

[Severity: Low]
This isn't a bug introduced by this patch, but could the comment on the freed
field of struct smc_connection in net/smc/smc.h be updated?

	u8			killed;		/* abnormal termination */
	u8			freed;		/* normal termination */

smc_conn_free() sets freed for every teardown, including abnormal termination
through smc_close_active_abort() and failed handshakes through
smc_conn_abort(). smc_conn_create() clears it again on a retry.

smc_cdc_msg_recv() now relies on that broader meaning, and writes to the
field are now done under sk_lock.slock. Could both be documented at the
field?

> +	spin_unlock_bh(&smc->sk.sk_lock.slock);
>  	if (!smc_conn_lgr_valid(conn))
>  		/* Connection has already unregistered from
>  		 * link group.

[Severity: High]
This is a pre-existing issue, but can smc_conn_free() release the same
smc_buf_desc twice when a handshake retry fails?

smc_buf_unuse() in net/smc/smc_core.c leaves conn->sndbuf_desc and
conn->rmb_desc set after releasing them. When is_reg_err is set,
smcr_buf_unuse() unlinks and frees the descriptor:

	smc_lgr_buf_list_del(lgr, is_rmb, buf_desc);
	up_write(lock);

	smc_buf_free(lgr, is_rmb, buf_desc);

If this happens after smc_listen_rdma_reg() fails in the SMC-R V2 attempt,
the V1 retry continues with the stale pointers:

smc_find_rdma_v1_device_serv()
  smc_listen_rdma_init()
    smc_conn_create()            /* freed = 0 */
    smc_buf_create()             /* fails */
    smc_conn_abort()
      smc_conn_free()            /* runs in full again */
        smc_buf_unuse()

An early send buffer failure in smc_buf_create() leaves both old pointers in
place, and an RMB failure clears only sndbuf_desc.

Does the second smc_buf_unuse() then read conn->rmb_desc->len and is_reg_err
from freed memory, and repeat the list_del() and kfree()?

[Severity: Critical]
This isn't a bug introduced by this patch, but can smc_conn_free() drop a
reference on a link that the connection never held?

smc_cdc_msg_validate() in net/smc/smc_cdc.c replaces conn->lnk with the link
the message arrived on:

	conn->lnk = link;

There is no smcr_link_put(), smcr_link_hold() or conn_cnt update here, unlike
in smc_switch_link_and_count().

In a link group with more than one link, a peer can send a
failover_validation message on a link other than the connection's current one,
with a sequence number newer than conn->local_rx_ctrl.seqno. The teardown
queued through abort_work then decrements conn_cnt on the wrong link, and
smc_conn_free() does:

	smcr_link_put(conn->lnk); /* link_hold in smc_conn_create() */

If the receiving link holds only its base reference, does this put reach zero
and call __smcr_link_clear() on a link that is still active? The reference on
the original link also appears to be leaked.

[Severity: High]
This is a pre-existing issue, and the commit message explicitly leaves the
failover_validation path out of scope, but can smc_cdc_msg_validate() run
after smc_conn_free() has finished cancelling abort_work?

smc_cdc_msg_validate() in net/smc/smc_cdc.c takes only conn->send_lock and
does not check conn->freed:

CPU0                                  CPU1
smc_cdc_rx_handler()
  finds conn, drops conns_lock
                                      smc_conn_free()
                                        conn->freed = 1
                                        cancel_work_sync(abort_work)
                                        smc_buf_unuse()  /* can sleep */
  smc_cdc_msg_validate()
    conn->lnk = link
    queue_work(abort_work)
                                        smcr_link_put(conn->lnk)

If the message arrived on a different link, the put is applied to the
overwritten conn->lnk.

If the handshake then retries on the same smc_sock, smc_conn_create() runs
INIT_WORK() on abort_work. Can that re-initialize a work item that is still
pending and corrupt the workqueue list?

When there is no retry, the late abort_work looks harmless by itself, since
smc_conn_kill() sees conn->freed and only unregisters the connection.

> @@ -2092,7 +2094,9 @@ int smc_conn_create(struct smc_sock *smc, struct smc_init_info *ini)
>  	smc_lgr_hold(conn->lgr); /* lgr_put in smc_conn_free() */
>  	if (!conn->lgr->is_smcd)
>  		smcr_link_hold(conn->lnk); /* link_put in smc_conn_free() */
> +	spin_lock_bh(&smc->sk.sk_lock.slock);
>  	conn->freed = 0;
> +	spin_unlock_bh(&smc->sk.sk_lock.slock);

[Severity: Critical]
This is a pre-existing issue, but can a CDC message reach a new connection
before its RMB has been created?

Earlier in smc_conn_create(), smc_lgr_register_conn() assigns the token and
inserts the connection into lgr->conns_all. Callers such as
smc_listen_rdma_init() in net/smc/af_smc.c call smc_buf_create() only after
smc_conn_create() returns.

On a new socket conn->freed is already 0 and conn->rmb_desc is NULL, so the
new check in smc_cdc_msg_recv() does not cover this window.

The token comes from a sequential counter:

	conn->alert_token_local = atomic_inc_return(&nexttoken);

If a peer that already shares an active link group starts another handshake
and sends a CDC message with the predicted next token, does
smc_cdc_msg_recv_action() dereference a NULL conn->rmb_desc in softirq
context?

	diff_prod = smc_curs_diff(conn->rmb_desc->len, &prod_old,
				  &conn->local_rx_ctrl.prod);

abort_work has a similar window, because INIT_WORK() runs only after the
connection can be found. If the message sets failover_validation,
smc_cdc_msg_validate() can call queue_work() on the uninitialized item. On a
zeroed socket that looks like it would trigger the list_empty() warning in
__queue_work() and leak the sock_hold() reference.

>  	conn->local_tx_ctrl.common.type = SMC_CDC_MSG_TYPE;
>  	conn->local_tx_ctrl.len = SMC_WR_TX_SIZE;
>  	conn->urg_state = SMC_URG_READ;

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261225075703.2659345-2-bestswngs%40gmail.com
