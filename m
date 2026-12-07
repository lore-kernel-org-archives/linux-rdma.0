Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796628111;
	b=z1m8fjZ8zqUMW0y7ljp6wDfNkpHpy4e1ChfGYoU9B0O/aNQB8NqrgVbpNao5tozJdBev
	 /dEG5nnwO8LVVSxliV6VU1EKN4xB/onU94n1jKf6vNpJIECUULgPAAAI+5WiWhZsCIbjD
	 sXgMubvyx8mh7Xoqlo1C6NpvoLc3mUyFV6emqdMJ2hq9McOpPwYt/NQcMcYjIpBEFrmR3
	 gx8JDDaHTIs+6fFpG79jHq6QRa6WXAgNz9E5llYYzqMgemDKJ5rIxzakWOO9Enl902L6L
	 wMInCjY1Pgvy8W66UE3ioDiKj8RNbEPVAuyicgGTOGGHlOpRXkdIrplAyhH6NezAKDQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796628111;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=wOM9tuNLPenTOP2V/XeTngsscywiLpeC8xRRs93jTa0=;
	b=1jo0HoeG66iaaROCp2B1PpClCFH+dDVgqfc1x3YvuoASdd6pcgSLLyN5HKX98AH7PKvG
	 PbL9Ikae96vWY7OWrXdwCMJFkNqcWa9MuaSJ3peKzenYI2ZY4t+zrDUE12g48PZvCq1GG
	 n2L8fTAkF4+nhUdqLOYeN3MWyqnLTs1kZFjV/l8ply7Ts2JygvGAT096ZW1lq+JMB4hNa
	 Y6hcNbzO6aBAfmIeRw0262cczlNR9frVO4H+9sOIhW63cYjqDpiY2yXowjR86D1kw4QRh
	 Lax+JUv9eaAQXBc+wyS+WfDSNPG3E3GPGoL6TyMS9HLd3X0fjRx59y8Ape9iraqKXFw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AR1Sbk9y;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9667B606A32F;
	Mon,  7 Dec 2026 07:21:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AR1Sbk9y
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E3CE01F00A11;
	Mon,  7 Dec 2026 07:21:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796628111;
	bh=wOM9tuNLPenTOP2V/XeTngsscywiLpeC8xRRs93jTa0=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=AR1Sbk9yqfBepbL5BLwdR9H6Y2RKqcrc269tG54sylOHWgQ1Kw4ZuAsoT0rAFJq20
	 3r1MN0ecM7G1kvzlt4bfCTHxcHtZiHUMXuIMii+9+TRfwa47g3xBILjQFp8nF+GABR
	 kiin/QETuaJo2vbih4FVVDjnYG54KpPLmwbbyvBpFOeCrTrMWxOfha2GeoTOShGTdX
	 wVA9zTKoz3DS02AdUiEbutm/OP++WSLw8YaFR2Vs7t1wyx4PGeq30TsI7EoFTdK/pv
	 SQ7xx734aU2mEdPnP45l8nCefhjimyk645D0FBqff00U3CnzxkFq3RqtNsHBxQrYA+
	 lE1XnlOyLXusw==
Message-ID: <sashiko-outbox-253481@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH net v4 7/8] net/smc: skip the urgent byte when it is the
 next unread byte
Reply-To: sashiko-reviews@lists.linux.dev
To: "Bryam Vargas" <hexlabsecurity@proton.me>
Cc: linux-rdma@vger.kernel.org, linux-s390@vger.kernel.org, "Heiko Carstens" <hca@linux.ibm.com>, "Vasily
 Gorbik" <gor@linux.ibm.com>, "Alexander Gordeev" <agordeev@linux.ibm.com>, "Christian
 Borntraeger" <borntraeger@linux.ibm.com>
In-Reply-To: <20261206-b4-disp-7aa83bc6-v4-7-90de285008a0@proton.me>
References: <20261206-b4-disp-7aa83bc6-v4-0-90de285008a0@proton.me>
 <20261206-b4-disp-7aa83bc6-v4-7-90de285008a0@proton.me>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Mon, 07 Dec 2026 07:21:50 +0000
X-Mailing-List: linux-rdma@vger.kernel.org
List-Id: <linux-rdma.vger.kernel.org>
List-Post: <mailto:linux-rdma@vger.kernel.org>
List-Help: <mailto:linux-rdma+help@vger.kernel.org>
List-Subscribe: <mailto:linux-rdma+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-rdma+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-rdma+owner@vger.kernel.org>
Precedence: list

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] net/smc: smc_rx_recv_urg() sets urg_rx_skip_pend on MSG_PEEK;
  never cleared
- [Medium] net/smc: race in smc_rx_recv_urg() skips newly arrived urgent
  byte
--

commit 284addc3bb120592d96f491605cf715866207e75
Author: Bryam Vargas <hexlabsecurity@proton.me>

net/smc: skip the urgent byte when it is the next unread byte

This commit sets conn->urg_rx_skip_pend in smc_rx_recv_urg() whenever the
consumer has not passed conn->urg_curs (including when the urgent byte is
next) and calls smc_rx_update_consumer() regardless of the receive buffer
length.

> diff --git a/net/smc/smc_rx.c b/net/smc/smc_rx.c
> index fd58d4cb65943..0b68f1031ac28 100644
> --- a/net/smc/smc_rx.c
> +++ b/net/smc/smc_rx.c
> @@ -345,12 +345,14 @@ static int smc_rx_recv_urg(struct smc_sock *smc, st=
ruct msghdr *msg, int len,
>  	valid =3D conn->urg_state =3D=3D SMC_URG_VALID;
>  	if (valid) {
>  		byte =3D conn->urg_rx_byte;
> -		if (len > 0) {
> -			smc_curs_copy(&cons, &conn->local_tx_ctrl.cons, conn);
> -			if (smc_curs_sdiff(conn->rmb_desc->len, &cons,
> -					   &conn->urg_curs) > 1)
> -				conn->urg_rx_skip_pend =3D true;
> -		}
> +		/* The reader has not passed the urgent byte: have
> +		 * smc_rx_update_consumer() skip it once it is the next
> +		 * unread byte.
> +		 */
> +		smc_curs_copy(&cons, &conn->local_tx_ctrl.cons, conn);
> +		if (smc_curs_sdiff(conn->rmb_desc->len, &cons,
> +				   &conn->urg_curs) > 0)
> +			conn->urg_rx_skip_pend =3D true;
>  		if (!(flags & MSG_PEEK))
>  			WRITE_ONCE(conn->urg_state, SMC_URG_READ);
>  	}

[Severity: Medium]
Can setting conn->urg_rx_skip_pend on MSG_PEEK leave the flag permanently
stuck true?

smc_rx_recv_urg() now sets conn->urg_rx_skip_pend for any diff > 0 and any
length even when MSG_PEEK is set and smc_rx_update_consumer() is skipped.
smc_rx_update_consumer() only clears conn->urg_rx_skip_pend in the
non-inline diff =3D=3D 1 branch, never when SOCK_URGINLINE is set or diff <=
=3D 0.

If a receiver enables SO_OOBINLINE, receives a 1-byte urgent send,
disables SO_OOBINLINE, calls recv(MSG_OOB | MSG_PEEK), and then consumes
the byte with a normal recv(), diff advances past 1 without ever hitting
the diff =3D=3D 1 clear path.

Once stuck true, every smc_rx_recvmsg() disables bottom halves and takes
bh_lock_sock(sk) in smc_rx_update_consumer(), contending with
smc_cdc_msg_recv().  After 65536 cursor wraps, diff =3D=3D 1 matches again =
and
silently skips a normal byte without decrementing bytes_to_rcv.

Moving the smc_curs_copy() and urg_rx_skip_pend update under
if (!(flags & MSG_PEEK)), and clearing urg_rx_skip_pend in
smc_rx_update_consumer() whenever diff <=3D 0, would prevent this.

> @@ -365,14 +367,14 @@ static int smc_rx_recv_urg(struct smc_sock *smc, st=
ruct msghdr *msg, int len,
>  		if (!(flags & MSG_TRUNC))
>  			rc =3D memcpy_to_msg(msg, &byte, 1);
>  		len =3D 1;
> -		/* Urgent Byte was already accounted for, but trigger
> -		 * skipping the urgent byte in non-inline case
> -		 */
> -		if (!(flags & MSG_PEEK))
> -			smc_rx_update_consumer(smc, cons, 0);
>  	} else {
>  		msg->msg_flags |=3D MSG_TRUNC;
>  	}
> +	/* Urgent Byte was already accounted for, but trigger
> +	 * skipping the urgent byte in non-inline case
> +	 */
> +	if (!(flags & MSG_PEEK))
> +		smc_rx_update_consumer(smc, cons, 0);

[Severity: Medium]
Can calling smc_rx_update_consumer() unconditionally after
bh_unlock_sock(sk) race with smc_cdc_msg_recv() and skip a newly arrived
urgent byte?

Suppose urgent byte A was already skipped by a normal recv() (cons =3D=3D 1=
1,
urg_curs =3D=3D 11, urg_state =3D=3D SMC_URG_VALID), confirming cons to the=
 peer
and letting it send urgent byte B.  Because smc_cdc_msg_recv() only takes
bh_lock_sock(sk), it can install B once smc_rx_recv_urg() unlocks:

CPU0                                 CPU1
smc_rx_recv_urg()
  bh_lock_sock(sk)
  cons =3D 11 (sdiff =3D=3D 0)
  urg_state =3D SMC_URG_READ
  bh_unlock_sock(sk)
                                     smc_cdc_msg_recv()
                                       bh_lock_sock(sk)
                                       urg_curs =3D 12, urg_rx_byte =3D B
                                       urg_state =3D SMC_URG_VALID
                                       bh_unlock_sock(sk)
  smc_rx_update_consumer(smc, 11, 0)
    bh_lock_sock(sk)
    diff =3D=3D 1 -> cons =3D 12           <-- skips byte B prematurely
    smc_tx_consumer_update(..., true)

smc_rx_update_consumer() then sees urg_state =3D=3D SMC_URG_VALID and diff =
=3D=3D 1
for B, advances cons to 12, and confirms it to the sender.  SIOCATMARK then
returns 0 instead of 1 for B, and the sender clears urg_tx_pend early so a
third urgent send can overwrite urg_rx_byte and lose B.

This race already existed for len > 0 and is now exposed to len =3D=3D 0 as
well.  Advancing cons inside the bh_lock_sock(sk) critical section only
when sdiff =3D=3D 1, and calling smc_tx_consumer_update(conn, true) only th=
en,
would close the race.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261206-b4-disp-7a=
a83bc6-v4-0-90de285008a0@proton.me?part=3D7
