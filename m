Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=109.224.244.122
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797111446;
	b=L3XMXEtUVyMTGa0vzqikvW66NylEjhajTWHFq4UFS/8nZvn6aO6JP5t0lVE2sXKcBD/f
	 4+W30aaZ8yXtmatTEX+cdGBi5QdjaRj4jU+tfxS0JP/rSFzvZM44cUK16SjtGPFZ3ycdh
	 8Xa5RuH1qCND+PSDzFa06Kya7UJOGuhV0A0I3aw8uS7+ZQQXPcYOfxB1lLYUgorLHifiJ
	 dIfXMOyEm2NYvvHfm/pSPTpTKo7SNt97RhwfUJtryAZ+AQjhZs5RpKeYvWRcAfdUsAE1S
	 Lq999Nf41E6WgF+GJ7ONr3OZvlDuXtnZqQNiUA3byJfQpDA5dtr2i0I+DTqzg1Izz9g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797111446;
	h=DMARC-Filter:DKIM-Signature:Date:To:From:Cc:Subject:Message-ID:
	 In-Reply-To:References:Feedback-ID:X-Pm-Message-ID:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=VpH4NVIxH//T99WQdqjVb5EF9n6RZ6eAfBLEP7AM1FI=;
	b=4+k4JHIJd7Q+h8ehBreUC5UsH83lL+BToiAO+kaBihnMI5eRhr/Wl7vV0aYzfwl7nZkd
	 RYnQz56GZkaGRJ9Z+iqabE2sA96h3aB6no7sabJ+ooGyE1DfiOH9M9f8pXxetDVxhSijE
	 +fXgARDFX//tbY8Ja9POWOy+5dpOik/TieCow0JR1DFOXEuwk15mpNtixKa+Q7CTlJDUM
	 kCje9U+pD5M/5dwf0ZyWtL97kVsoiQXQ+PvUaDg/uaogTk23rtfy/0GbQq+s/DyW5Z2ni
	 ZftJdPcya6xKsYI7J7LXjCQc/ocAZhDp+K476wboPxH2s4cJZmzxfJBL/DY7vG763yg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=proton.me;
	spf=pass smtp.mailfrom=proton.me;
	dkim=pass header.d=proton.me header.i=@proton.me header.a=rsa-sha256 header.s=protonmail2 header.b=Q+0hbaFs;
	arc=none smtp.remote-ip=109.224.244.122
Received: from mail-244122.protonmail.ch (mail-244122.protonmail.ch [109.224.244.122])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 205D7606A31D;
	Sat, 12 Dec 2026 21:37:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 205D7606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=proton.me
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=proton.me
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=proton.me header.i=@proton.me header.a=rsa-sha256 header.s=protonmail2 header.b=Q+0hbaFs
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=proton.me;
	s=protonmail2; t=1797111443; x=1797370643;
	bh=VpH4NVIxH//T99WQdqjVb5EF9n6RZ6eAfBLEP7AM1FI=;
	h=Date:To:From:Cc:Subject:Message-ID:In-Reply-To:References:
	 Feedback-ID:From:To:Cc:Date:Subject:Reply-To:Feedback-ID:
	 Message-ID:BIMI-Selector;
	b=Q+0hbaFs8PxphdOMsW80e85jXPTQ7wQ/zqEHRJzNkm8PRq7CNMXbPdwlMKE9Vqkuk
	 ycaEhHvQunt5TlfF2tFY3pIrxe8cqrqguYNlKvIYzRxaterISWeufzptUpUa1SK/Pw
	 REz/z96TeNoHuuCrJE/G6fAjfgY9kgCdJK8SJIyVVlbNDmUTjGNanKnJUXSNqV2Mah
	 oZbTmdfHWedLo9pQF2+CVR3lfB0DhYRThmH3+mV1y2AJm1NlHbDvjc6DkpSvVPKUfe
	 9mVzNL4Gbr4QYpqc4YjfgtD9Ybt57+Ru+eoAL9jYogy2Iv/Dhh4ntgH3FRalkTqmI5
	 /XdIHZX4bUdwQ==
Date: Sat, 12 Dec 2026 21:37:18 +0000
To: netdev-bot+sashiko@kernel.org
From: Bryam Vargas <hexlabsecurity@proton.me>
Cc: "D . Wythe" <alibuda@linux.alibaba.com>, Paolo Abeni <pabeni@redhat.com>, "David S . Miller" <davem@davemloft.net>, Dust Li <dust.li@linux.alibaba.com>, Jakub Kicinski <kuba@kernel.org>, Sidraya Jayagond <sidraya@linux.ibm.com>, Willem de Bruijn <willemb@google.com>, Mahanta Jambigi <mjambigi@linux.ibm.com>, Eric Dumazet <edumazet@kernel.org>, Simon Horman <horms@kernel.org>, Ursula Braun <ubraun@linux.ibm.com>, netdev@vger.kernel.org, Stefan Raspl <raspl@linux.ibm.com>, Wen Gu <guwen@linux.alibaba.com>, Guangguan Wang <guangguan.wang@linux.alibaba.com>, Tony Lu <tonylu@linux.alibaba.com>, linux-rdma@vger.kernel.org, Wenjia Zhang <wenjia@linux.ibm.com>, Hidayath Khan <hidayath@linux.ibm.com>, linux-s390@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH net v4 8/8] net/smc: switch the cursors of a connection in SMC_APPCLOSEWAIT1
Message-ID: <20261212213711.1299071-1-hexlabsecurity@proton.me>
In-Reply-To: <179681901510.3148.16651955600453127755@kernel.org>
References: <20261206-b4-disp-7aa83bc6-v4-8-90de285008a0@proton.me> <179681901510.3148.16651955600453127755@kernel.org>
Feedback-ID: 199661219:user:proton
X-Pm-Message-ID: 13b7e36dc22d22bb9ebb42d4b77c736924d23422
X-Mailing-List: linux-rdma@vger.kernel.org
List-Id: <linux-rdma.vger.kernel.org>
List-Post: <mailto:linux-rdma@vger.kernel.org>
List-Help: <mailto:linux-rdma+help@vger.kernel.org>
List-Subscribe: <mailto:linux-rdma+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-rdma+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-rdma+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable

On Wed, 09 Dec 2026 12:23:35 +0000, netdev-bot+sashiko@kernel.org wrote:
> - [High] The fix is incomplete.

Yes. 8/8 leaves the other closing states as they are on net, and only
the cover says so, under "Not fixed here". The commit message should say
it too.

They are not safe on the fast path. I ran both outcomes you name over
SMC-R (rxe), with the server's last 8192 bytes and its shutdown(SHUT_WR)
flushed on the failing link. They are the same on net and with v4. In
SMC_PEERCLOSEWAIT1, SMC_PEERCLOSEWAIT2 and SMC_APPCLOSEWAIT2 the client
gets the bytes before the flushed ones and then times out without EOF.
In SMC_PEERCLOSEWAIT1, when the server then sends one more CDC on the
new link (a consumer cursor update), the client reads 8192 bytes that
its RMB held, as stream data, and then EOF. I did not run
SMC_APPFINCLOSEWAIT and SMC_PEERFINCLOSEWAIT; those two are by
inspection. I have not run any of the five states on the slow path.

> - [High] Taking SMC_APPCLOSEWAIT1 off the fast-path list sends half-
>   closed connections down the slow path of smc_switch_conns().

The window where a close() frees the connection while the switch waits
for a slot is real, and 8/8 makes it wider.

The delisted lgr: yes, I ran it. A test pause in smc_switch_conns(),
before smc_cdc_get_free_slot(), stands in for the slot wait. When the
pause starts, a test hook calls smc_lgr_terminate_sched() and holds
terminate_work back. The hook stands in for a DELETE_LINK with
DEL_LINK_ALL from the peer. I ran it on the server's lgr. By inspection
the real message would wait for llc_conf_mutex there; the path that does
not take it is the client's, smc_llc_process_cli_delete_link(), as you
say. I did not run the client.

With v4, a close() on the server in SMC_APPCLOSEWAIT1 then returns while
the switch is still paused. smc_conn_free() runs before
smc_switch_link_and_count(). The switch then leaves conn_cnt at -1 on
the old link and one too high on the new link. Right after the switch
the old link has one reference, while the run without the delisting has
two. The new link has two references and no connection on it. So yes:
from_lnk is put a second time, and the hold on to_lnk is never dropped.
I saw no refcount underflow splat. The device removal that fails the old
link then gives 11 warnings (in smc_ib_remove_dev(), rxe_pool_cleanup(),
rdma_restrack_clean() and gid_table_release_one()).

Without the delisting, the close() waits for the switch. The counts are
right and there is no warning.

On net the connection in SMC_APPCLOSEWAIT1 takes the fast path and never
waits for a slot. But a connection in SMC_ACTIVE has the same window on
net. I ran that with the same pause and hook, and a test knob that gives
the server the peer's close inside the pause. A local close() comes
after the peer's close, still inside the pause. Net and v4 both end with
the same counts, references and warnings as above. IOW, 8/8 does not add
the window. With 8/8 a local close() alone reaches it, while an
established connection on net also needs the peer's close to come inside
the wait.

Then I removed the RDMA device of the new link, on net after the
SMC_ACTIVE run and with v4 after the SMC_APPCLOSEWAIT1 run. The removal
does not return: after 60 s the rdma link del command still waits in
smc_smcr_terminate_all(), called from smc_ib_remove_dev(), as you
expect. In both runs, about 30 s after the links came up, a timer
expires with a NULL function (the WARN_ON_ONCE in __run_timers()). I
have not found which timer it is.

In a separate v4 run of the SMC_APPCLOSEWAIT1 case, without removing the
new link's device, rmmod smc fails with "in use" although every SMC
socket is closed. The timer warning shows there too. I did not run rmmod
on net.

With v4, if the lgr is delisted but the close() comes after the switch,
the removal returns and rmmod works. I watched that removal, and the one
without the delisting, for 60 s after the links came up. Neither gave a
warning.

The sndbuf: yes, that happens too, and I ran it. It needs a vmalloc
sndbuf, so net.smc.smcr_buf_type must be 1 or 2. That is not the
default, and I ran it with 1. The sndbuf descriptor must also have
is_reg_err. An add-link that failed earlier sets it, and I set it with a
test knob. With v4 the close() then frees the descriptor inside the
pause. KASAN reports a slab-use-after-free in the switch: a read of size
4 in smc_switch_cursor() (inlined in smc_switch_conns()). Without
is_reg_err there is no report. On net the connection takes the fast path
and there is no report either. By inspection nothing is written through
conn->sndbuf_desc. Also by inspection, 4/8 makes this wider: with 4/8
the switch reads conn->sndbuf_desc->len every time, while net reads it
only in the catch-up.

So this sentence in the commit message is too broad: "While the link
group is listed, a close() that meanwhile frees the connection waits in
smcr_buf_unuse()." It is true for the RMB, the link count and the link
hold. It is not true for the sndbuf, and nothing makes the close() wait
when the lgr is delisted.

Thanks,
Bryam

