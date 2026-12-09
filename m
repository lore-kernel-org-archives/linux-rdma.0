Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796819015;
	b=WxQ4W+es+9EEEVI49ZSTTbIICCu2IPEt9M8Hv+h+UDXUfpzF1z1ILA0Y22Nc827A5ICM
	 4R2QD9/d96vYYYUchYcGv23spJURlkCgtceAULrKNeKj1lZnMMrVrNQv7e55wBbflikxW
	 TVrxk3uIhMw3gooaBRPsJzZP9CSKJUmf/gmnvX7LTpg3IpD+xbeJ+rZYoQyLJJ4iycHdO
	 7oCeRpr3zawSqnNIOQg0QSHjnNXqqfkKt+CfsSilo6CwOCLMzdZUKVRvpMK79Uw58cGiY
	 49EMy/faHBwltYmYtp3RUpuG57jLrg2Z63zCe+5euwA2A1zph3nSm2j54HcTia2NeIA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796819015;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=SKV2g+R6LAV+YVb5Iyr2+6Zg+tx8NwmI4PYjvxe92zQ=;
	b=qGx5a1ckFVG22NA0KdZmquZBAI2QZQMkL1z7xql2hMOhP49YgPL2apNsU8Xb6SoB3Kkm
	 0H3+RWKu2WlU4UESjMUBqDurTD42fT9I5dNJkp+bzBDUh9V3soglpseo2JAndcS8Yaa8/
	 bMHQ3DPn3LLdjSEQpaJylEsb+Bd9QcB+3n6Pehi8ROr2qq+mvzDbyoS48qiNojdMt36Et
	 NRNCcF3X4q670W1axozPgSGKr82wxZJDM+GHwb9V9IKvaXISHct8F2itCF+Sby+R8Exxl
	 qJKlbKE0boa+i6aIonrqFLfNGm00NszCmPC1tmTUR1wDKPIIqPooQWO9cza3/mdZinA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Da4KTQiJ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 125B1606A32D;
	Wed,  9 Dec 2026 12:23:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Da4KTQiJ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A3D151F00936;
	Wed,  9 Dec 2026 12:23:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796819014;
	bh=SKV2g+R6LAV+YVb5Iyr2+6Zg+tx8NwmI4PYjvxe92zQ=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=Da4KTQiJ99wgFY7Y6UEsJT9m90dXAC31JvcxdPfqQK4tkMOOIeERe8MsR2ibtMGCn
	 AfIUEhPpHHzMp59HnGQoTLMmVlOi98YGG6a7xrqrwexmHB6D4izPTHalW2klQOorAD
	 9v0ohff0dHRovkKccXWU6DqCqSoH16/bsb42m6EX//BhxPJt6MsnOO8AUGXX4IPA8l
	 BL2Fw4US9tHuebInCuYcpRPGVXoetvYPenzGHDK9Lo7IGCImVjeY05l9xYiAaaAQmC
	 TSJeL8drl+6Im62ESFIcjwJyeg2HTYJOzEAEmHnkxSdjlX0JnPbnhtJLxqogBL7jnK
	 YphDYhhNHQUIg==
Subject: Re: [PATCH net v4 7/8] net/smc: skip the urgent byte when it is the
 next unread byte
From: netdev-bot+sashiko@kernel.org
To: hexlabsecurity@proton.me
Cc: alibuda@linux.alibaba.com, pabeni@redhat.com, davem@davemloft.net,
 dust.li@linux.alibaba.com, kuba@kernel.org, sidraya@linux.ibm.com,
 willemb@google.com, mjambigi@linux.ibm.com, edumazet@kernel.org,
 horms@kernel.org, ubraun@linux.ibm.com, netdev@vger.kernel.org,
 raspl@linux.ibm.com, guwen@linux.alibaba.com,
 guangguan.wang@linux.alibaba.com, tonylu@linux.alibaba.com,
 linux-rdma@vger.kernel.org, wenjia@linux.ibm.com, hidayath@linux.ibm.com,
 linux-s390@vger.kernel.org, linux-kernel@vger.kernel.org
Date: Wed, 09 Dec 2026 12:23:33 +0000
Message-ID: <179681901312.3148.15429016259643239910@kernel.org>
In-Reply-To: <20261206-b4-disp-7aa83bc6-v4-7-90de285008a0@proton.me>
References: <20261206-b4-disp-7aa83bc6-v4-7-90de285008a0@proton.me>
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

Thank you for your contribution! Sashiko AI review found 3 potential
issue(s) to consider.

Critical: 0 · High: 1 · Medium: 1 · Low: 1

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [High] The fix can still be bypassed by a race, and the result is the
  same sender stall the commit says it removes.
- [Medium] net/smc: smc_rx_recv_urg() sets urg_rx_skip_pend on MSG_PEEK;
  never cleared
- [Low] The header comment for struct smc_connection::urg_rx_skip_pend in
  net/smc/smc.h (lines 258-262) still says the flag means 'urgent oob…

--

net/smc: skip the urgent byte when it is the next unread byte

This patch makes smc_rx_recv_urg() set urg_rx_skip_pend whenever the
reader has not yet passed the urgent byte. That includes the case where
the urgent byte is the next unread byte, and zero-length reads. It also
calls smc_rx_update_consumer() for any length, so the skip is applied and
the sender waiting for its urgent data to be consumed does not stall.

> diff --git a/net/smc/smc_rx.c b/net/smc/smc_rx.c
> index fd58d4cb65943..0b68f1031ac28 100644
> --- a/net/smc/smc_rx.c
> +++ b/net/smc/smc_rx.c
> @@ -345,12 +345,14 @@ static int smc_rx_recv_urg(struct smc_sock *smc, struct msghdr *msg, int len,
>  	valid = conn->urg_state == SMC_URG_VALID;
>  	if (valid) {
>  		byte = conn->urg_rx_byte;
> -		if (len > 0) {
> -			smc_curs_copy(&cons, &conn->local_tx_ctrl.cons, conn);
> -			if (smc_curs_sdiff(conn->rmb_desc->len, &cons,
> -					   &conn->urg_curs) > 1)
> -				conn->urg_rx_skip_pend = true;
> -		}
> +		/* The reader has not passed the urgent byte: have
> +		 * smc_rx_update_consumer() skip it once it is the next
> +		 * unread byte.
> +		 */
> +		smc_curs_copy(&cons, &conn->local_tx_ctrl.cons, conn);
> +		if (smc_curs_sdiff(conn->rmb_desc->len, &cons,
> +				   &conn->urg_curs) > 0)
> +			conn->urg_rx_skip_pend = true;

[Severity: Medium]
Can urg_rx_skip_pend now get stuck at true?

With this change the flag is set for any diff > 0 and any len, and it
is still set when MSG_PEEK is given. In the MSG_PEEK case urg_state
stays SMC_URG_VALID and smc_rx_update_consumer() is not called, so the
peek just leaves the flag behind. Before this patch that needed
len > 0 and diff > 1. Now a zero-length peek, or a peek where the
urgent byte is the next unread byte, also sets it.

The only place that clears the flag is the non-inline diff == 1
branch in smc_rx_update_consumer(). It is not cleared in the
SOCK_URGINLINE branch, at diff == 0, or in the diff < -1 branch that
moves urg_state to SMC_URG_READ. So if the reader gets past urg_curs
without hitting diff == 1 in the non-inline path, the flag stays set
for the life of the connection.

A possible sequence with a Linux peer:

1. The receiver sets SO_OOBINLINE. The peer does a one-byte
   send(MSG_OOB). Because the socket is inline, bytes_to_rcv still
   counts the byte.

2. The receiver clears SO_OOBINLINE and calls
   recv(MSG_OOB | MSG_PEEK). diff is 1, so urg_rx_skip_pend is set,
   but smc_rx_update_consumer() is not called.

3. A normal recv() of one byte moves cons to urg_curs. diff is now 0,
   and nothing clears the flag. The sender sees its RMB space come
   back, clears urg_tx_pend and keeps sending.

4. Later reads see diff < -1 and set urg_state to SMC_URG_READ, with
   urg_rx_skip_pend still true.

A non-Linux peer that sends regular data right after the urgent byte
looks like it can get there too. After a recv(MSG_OOB | MSG_PEEK), a
normal read can go from diff > 1 straight to diff < -1.

Once the flag is stuck, every smc_rx_update_consumer() call from
smc_rx_recvmsg() and smc_rx_pipe_buf_release() takes
local_bh_disable() and bh_lock_sock(). On the hot receive path it
then contends with smc_cdc_msg_recv() on sk_lock.slock.

smc_curs_sdiff() also only looks at the wrap difference as an s16.
Once cons has wrapped the RMB 65536 more times than the stale
urg_curs, the difference can be 1 again. With a 16 KiB RMB that is
about 1 GiB of data. smc_rx_update_consumer() would then skip a
regular data byte without adjusting bytes_to_rcv, and SIOCATMARK in
smc_ioctl() would report a mark that is not there.

Should the flag only be set when MSG_PEEK is not given, like the
urg_state update right below it? And should smc_rx_update_consumer()
also clear it once cons reaches or passes urg_curs, in both the inline
and non-inline paths?

[Severity: Low]
This isn't a bug, but the comment for urg_rx_skip_pend in struct
smc_connection in net/smc/smc.h still gives the old meaning:

net/smc/smc.h:
	bool			urg_rx_skip_pend;
						/* indicate urgent oob data
						 * read, but previous regular
						 * data still pending
						 */

The condition is now > 0 instead of > 1, and the len > 0 gate is gone. So
the flag is also set when no regular data sits in front of the urgent
byte, and for zero-length reads. As before, it is also set under
MSG_PEEK.

Should that comment be updated to match the new comment here?

>  		if (!(flags & MSG_PEEK))
>  			WRITE_ONCE(conn->urg_state, SMC_URG_READ);
>  	}

[Severity: High]
Can the stall from the commit message still happen if urg_state moves
from SMC_URG_VALID to SMC_URG_NOTYET before recv(MSG_OOB) runs?

The new urg_rx_skip_pend setter only runs inside if (valid). In
smc_cdc_msg_recv_action(), a CDC with no new data but with
urg_data_pending set overwrites the state. It does not check whether the
previous urgent byte has been skipped yet:

net/smc/smc_cdc.c:smc_cdc_msg_recv_action() {
    ...
	} else {
		if (conn->local_rx_ctrl.prod_flags.write_blocked)
			smc->sk.sk_data_ready(&smc->sk);
		if (conn->local_rx_ctrl.prod_flags.urg_data_pending)
			WRITE_ONCE(conn->urg_state, SMC_URG_NOTYET);
	}
    ...
}

On the sending side, smc_tx_sendmsg() sets the flag before it waits on
urg_tx_pend. Nothing clears it when a MSG_DONTWAIT send returns -EAGAIN:

net/smc/smc_tx.c:smc_tx_sendmsg() {
    ...
		if (msg->msg_flags & MSG_OOB)
			conn->local_tx_ctrl.prod_flags.urg_data_pending = 1;

		if (!atomic_read(&conn->sndbuf_space) || conn->urg_tx_pend) {
			if (send_done)
				return send_done;
			rc = smc_tx_wait(smc, msg->msg_flags);
    ...
}

Every later CDC from that side carries the flag, because
smc_host_msg_to_cdc() and smcd_cdc_msg_send() copy
local_tx_ctrl.prod_flags. One example is the consumer cursor update that
smc_tx_consumer_update() sends when the sender reads data coming the
other way.

A possible sequence:

1. The peer does a one-byte send(MSG_OOB). The receiver moves to
   SMC_URG_VALID, and bytes_to_rcv does not count the byte.

2. The peer calls send(MSG_OOB) again. urg_data_pending is set, and the
   send blocks on urg_tx_pend or returns -EAGAIN.

3. The peer reads our data and sends a consumer update CDC with an
   unchanged prod cursor.

4. smc_cdc_msg_recv_action() replaces SMC_URG_VALID with SMC_URG_NOTYET.

5. Our recv(MSG_OOB) sees that urg_state is not SMC_URG_VALID in
   smc_rx_recv_urg() and returns -EINVAL, so urg_rx_skip_pend is never
   set.

6. A normal recv() does not skip the byte either.
   smc_rx_recvmsg_data_available() only skips when urg_state is
   SMC_URG_VALID. smc_rx_update_consumer() only skips when urg_state is
   SMC_URG_VALID or urg_rx_skip_pend is set.

The urgent byte would then stay in front of local_tx_ctrl.cons for good.
The peer's peer_rmbe_space never gets back to peer_rmbe_size, so this
check in smc_cdc_msg_recv_action() never clears urg_tx_pend:

	if (diff_cons && conn->urg_tx_pend &&
	    atomic_read(&conn->peer_rmbe_space) == conn->peer_rmbe_size) {
		/* urg data confirmed by peer, indicate we're ready for more */
		conn->urg_tx_pend = false;

The sender then stays in smc_tx_wait(), or keeps getting -EAGAIN.

The same thing looks possible if regular data still sits in front of the
urgent byte when the overwrite happens. The reader reads up to the byte
and then stops.

TCP handles a similar case in tcp_check_urg() by incrementing copied_seq
past the old urgent byte when a new urgent pointer arrives.

Would something similar be needed here? For example, the skip could be
recorded when SMC_URG_VALID is replaced by SMC_URG_NOTYET, so that the
stall this patch targets cannot come back through this path.

[ ... ]

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261206-b4-disp-7aa83bc6-v4-0-90de285008a0%40proton.me
