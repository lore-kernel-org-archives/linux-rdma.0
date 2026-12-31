Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=109.224.244.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798684758;
	b=EIaBGeY9EbqkSJ+pUo6WdRKhkXreK6KPvjtNRCJj4npWfB1rQlZJ2uTHsx646U/7+Go9
	 X0JtJtpmxToZ/mW1kp5GTHBVYYZE8BIqb5BPK2qumkgp2A5ERFi6eAJjTk9azeRGQ6pJS
	 sD76XHz1cMoMeWMmWHNQs5dkqvIZLnuiaKjafoiH+k2kKq7q6PEIvuVjNbJnun/FWKcji
	 UNtdtqerIj/IET9dZOVUmkle527UvCHOoGuk1C+aWJ5NuBP4IYybqcqSatHAaUuSLVvIK
	 t8dVOuqciaT6r6aAGXoikId+ufywABbEvWG2wfkp1/K6hB9hRQCIEVCDNAXGDvt4/3Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798684758;
	h=DMARC-Filter:DKIM-Signature:Date:To:From:Cc:Subject:Message-ID:
	 Feedback-ID:X-Pm-Message-ID:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=uSd065yNKRB5yII2CLWAQ/xRvFfnKpJJlHQnDhPX7xY=;
	b=RIxOTBnY3gX9kzW94GfLBMO+gbK1aGKPCvlhEdu0RjX+KX26aX4mOV+74AQSYOIOVUQg
	 Dq3i843dHQJoKpHyZUmr44Vtlav+qX3bVnnBFZe6bEmaWtvMd7YWqRQfSOE6SaNSaOxf2
	 rVi+rVWQmSUJ622duYoB0nKsVb/RF9H1CoS8D0rHyVUuMczvVzr7KW8l9mqBhznkacnjq
	 8kPnTLojCVtQjxUN8dq0xq0p4Dnl6Z6mAWpa+Zyx0AkBZ0xD5vQpd3VQYYvh1+SY3VxH5
	 wv1hO11gmAK6xsHCSOcdFDSD36tv7VI8vT1nS3R9G2Azi5/gX63Sh16z5BMZjcbvN6Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=proton.me;
	spf=pass smtp.mailfrom=proton.me;
	arc=none smtp.remote-ip=109.224.244.18
Received: from mail-24418.protonmail.ch (mail-24418.protonmail.ch [109.224.244.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BF75A606A683;
	Thu, 31 Dec 2026 02:39:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BF75A606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=proton.me
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=proton.me
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=proton.me;
	s=protonmail2; t=1798684749; x=1798943949;
	bh=uSd065yNKRB5yII2CLWAQ/xRvFfnKpJJlHQnDhPX7xY=;
	h=Date:To:From:Cc:Subject:Message-ID:Feedback-ID:From:To:Cc:Date:
	 Subject:Reply-To:Feedback-ID:Message-ID:BIMI-Selector;
	b=ESAo8+GWAojKu6CcgtrRiWOlvxVWCCoomYLt5mgZf0RMl9MUt+xclQPx7r4+jPPKj
	 b8YfQqEFejW90Xomoh4dutQlIXgzW5HeAsS1AhjW/0oHwpAdNwewbjKl9nd1U/qzaw
	 ggal4k+NE4nO2GRDyFFCW0hRR0azyxsdC38qsr34dq1uf6fu8aFnHmqe/Hzk/EwPmx
	 RWAE8bI8XkFB0qMyDSHCPMTcbbIvfZRRvMPnmfvz7B5hXpAft2rr5bD3Bw9wpqsE+Y
	 TTHHghWo/HulI1zAake18js0/kEQ2ZnKpD8elPtQYwkBJytwtrxEONmXgb62bT/qJk
	 bZSmLm938op7g==
Date: Thu, 31 Dec 2026 02:38:57 +0000
To: Mahanta Jambigi <mjambigi@linux.ibm.com>
From: Bryam Vargas <hexlabsecurity@proton.me>
Cc: Andrew Lunn <andrew+netdev@lunn.ch>, "David S . Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@google.com>, Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, "D . Wythe" <alibuda@linux.alibaba.com>, Dust Li <dust.li@linux.alibaba.com>, Sidraya Jayagond <sidraya@linux.ibm.com>, Hidayath Khan <hidayath@linux.ibm.com>, Halil Pasic <pasic@linux.ibm.com>, Simon Horman <horms@kernel.org>, Tony Lu <tonylu@linux.alibaba.com>, Wen Gu <guwen@linux.alibaba.com>, netdev@vger.kernel.org, linux-s390@vger.kernel.org, linux-rdma@vger.kernel.org
Subject: Re: [PATCH net 0/4] net/smc: harden CDC cursor handling and buffer accounting
Message-ID: <20261231023849.1406171-1-hexlabsecurity@proton.me>
Feedback-ID: 199661219:user:proton
X-Pm-Message-ID: 1fd14ac55aeeef09b18d6678d336e2b54ef9de82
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

On Thu, 24 Dec 2026 12:36:23 +0530, Mahanta Jambigi wrote:
> Mahanta Jambigi (4):
>   net/smc: validate the peer consumer cursor in CDC messages
>   net/smc: validate the peer producer cursor and receive length
>   net/smc: keep RDMA writes inside the send buffer and peer RMBE
>   net/smc: bound the link failover cursor advance

Mahanta,

Two series of mine, already on the list, fix much of what this series
fixes, and parts of it are code from them. It has neither my name nor
a link to them. You were on the To: line of both:

[1] [PATCH net v9 0/6] net/smc: bound wire-controlled CDC cursors
    against the local buffers, 12 Nov
[2] [PATCH net v4 0/8] net/smc: fix the failover cursor switch and
    wrap rollover, 6 Dec (v1 was 14 Nov)

Your 3/4 is my [1] 4/6 and 5/6. The code is the same, with min3()
written as two min_t() calls, and its two comments are word for word
those of 5/6 ("The cursor wraps do not decide that: the peer's cursor
comes off the wire, and after a link failover prod can be behind
it.").

1/4 has smc_curs_advance() from [2] 4/8, comment included. Its
smc_curs_signed_diff() is smc_curs_sdiff() from [2] 2/8 with a new
name. Before your series, both helpers were only in [2]; net has
neither. The writespace bound that 1/4 adds in smc_tx_sendmsg() is
[1] 3/6.

In smc_switch_cursor(), 4/4 does what [2] 3/8 and 4/8 do: it works on
copies, stores each cursor once, takes the catch-up from the signed
distance and caps it at tx_curs_prep. Its subject is that of
[1] 6/6 without "to the send buffer". On 10 Dec Sidraya asked me to
drop 6/6 because [2] 3/8 and 4/8 replace it [3].

The consumer cursor check in 1/4 and most of 2/4 are new, and yours.

> SMC-D DMB no-copy and SMC-R link failover were not exercised.

[2] was run on a failover rig: soft-RoCE on veth, data in flight on
the failing link, old-link completions held and handed back after the
switch, and two failovers in a row. The runs are in its covers, v2 to
v4. [2] 1/8 to 6/8 have Sidraya's Reviewed-by.

One difference I found by reading (I haven't run your series):
smc_cdc_tx_handler() in 4/4 doesn't check whether a completion is
from before the last switch. [2] 2/8 tags each CDC pend with a switch
generation for that. Both AI reviews of 4/4 report the same gap.

[1] and [2] were posted first. So [1] 2/6 to 5/6 and [2] should go
in, with your new checks on top and without the code that your series
takes from them. 1/6 is in net as fa3fe4f8b22e (same code, posted
alone, new subject). Both series are marked changes requested, so
each needs a new version first. For [2], Sidraya asked me to address
the AI review of 7/8 and 8/8.

Netdev maintainers: until the overlap is settled, please do not apply
this series as it is.

[1] https://lore.kernel.org/netdev/20261112-b4-disp-0287c16e-v9-0-e5e8fa688=
177@proton.me/
[2] https://lore.kernel.org/netdev/20261206-b4-disp-7aa83bc6-v4-0-90de28500=
8a0@proton.me/
[3] https://lore.kernel.org/netdev/48144d1f-e575-4e81-a5b7-b5f4eccaf582@lin=
ux.ibm.com/

Thanks,
Bryam

