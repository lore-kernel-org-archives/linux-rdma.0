Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.219.41
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797607718;
	b=LqycOy59Fh+HGmcc2jBpOQnJ+E9FencOb7CeeRKYNbCyD+xorBh3hJeic/BSN3X6zq5o
	 L0xz9Rk8noc+Sz9dw2ms26OHdMYer6KcfEA+4oKRp9R7zeGgnyF4QFvAuBlYPDQsoBIeh
	 ZgIGshx2ZCm0MaDQVJ6yJS9cM2mp3bxbvmsOttlJM3vyfGfPD0vzo0edsHOPFy42wrzs+
	 yxE2fuK08ZSOtWtMxDto7cLZanJ3+MMpBo+Z6Y2OoG0difZOtOQek/HD2qdk2RZVDFfc+
	 z8ybsJFMdjs/MltfVYMQBsypgURAPDMvztW4Iq1SDT91XKEu2Xc8+ogF5ulUOjqHm4Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797607718;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Received:MIME-Version:Received:In-Reply-To:References:From:Date:
	 X-Gm-Features:Message-ID:Subject:To:Cc:Content-Type;
	bh=bhXcMddhfc9TNc/Us8DUf7fV98dTgbXw90pglQr2oTQ=;
	b=benCKDyYhCjy6U7EuejswIPOrig4mebtO/PxiImWjlGEIaukmZc9Th698AWzfm+f4i8Y
	 lK3j1rJ12vVp9ovT6Y5AV3wg1GCfDwRQZF9gfKChrpKzUsR7EErlolddSBYkqxAqC0HA3
	 0KdWHb5vxgUSoV9aDOHroNc2wqTp6gVd6fauILH0YTkKfX7tdCuwa3bLJL0O3m8yGLsPE
	 diqn2vcnp9tEcKoRCbcifxOCXfpc8XBKQTeAOUe70afp96jHq6lq09mY8RdYClvyQXjzn
	 mf77fp4fDdqYmNHTD1vzX2UvDCwe7IacIyL43N7NWf3dXVzBF+8Q5vxQQrcXDMCjsNQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cer2G9Og;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.219.41
Received: from mail-qv1-f41.google.com (mail-qv1-f41.google.com [209.85.219.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 19769606A688
	for <linux-rdma@vger.kernel.org>; Fri, 18 Dec 2026 15:28:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 19769606A688
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cer2G9Og
Received: by mail-qv1-f41.google.com with SMTP id 6a1803df08f44-921d556c05dso8904726d6.0
        for <linux-rdma@vger.kernel.org>; Fri, 18 Dec 2026 07:28:37 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797607717; cv=none;
        d=google.com; s=arc-20260327;
        b=OhvJUcvJ8ST4+d/KP4ss8TkfOWRi080LOBrRLD3VjtX7XFRQvZZiihezBfwvBmDP5M
         z/TzPWQoovtSi2VFYluODh1XKqAMY2Bwt4IbKBquzadXt4nyQuRn35s8dWngVAhHjBQj
         G92s1Bp2/WKNrELKTno1yC/2UbdcuuBE95cY2SchyztNagTP7hm+f/QczUrJOl9VLzJ0
         hvNgpA+uLjpEqOy5u/NMy0bUvlFfWRZ5XMaVt6GkWycXRhrQHa91oi/mKVteinhbJSKC
         vqs42vIRjCpggU87SqBj2B2O3RSyceO5QHF7Z3m3bhvBftJz57sqjSCQI0B2ioyH7sZX
         /neA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:references:in-reply-to
         :mime-version:dkim-signature;
        bh=bhXcMddhfc9TNc/Us8DUf7fV98dTgbXw90pglQr2oTQ=;
        fh=3VYrzx72rqLrww+qRJvS0pEoDNrH0NMyAzJMmsFihTc=;
        b=o0DvpBjmbQru+TsZUznE0OHbwwFHUQHVxcfADXTKE+n/38OsDPIJZqW4mqWukMAFIq
         U0bSeZNGy/GEJOq9uBaH09sJg26HlKi+BMMPbqN4md0F8x7tlHb/cLFz8VdIwOYUzOFK
         dTTzkyTrbsPUezw3TXn6MqGVCZk+kDMW9YVaq2PcE5DDnUbj6kD/vzAm7AEV6EVL5+Kn
         MeUyyyrzWZD2XKMH41/QoZEtV8nWXmRrElJ2z80usEkyGWODoLfVepwGXuCIhZGS6Mc2
         7apzsLb3F+uAQW4r0NSQYshRnXb9QOjd0BGscKMYZXD9sXfFwDtuyQpX6aGYsdlyCGTu
         bAyA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797607717; x=1798212517; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:references
         :in-reply-to:mime-version:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=bhXcMddhfc9TNc/Us8DUf7fV98dTgbXw90pglQr2oTQ=;
        b=cer2G9OgJVQ6FN1RPZBDf7RFM+uWjhBzj07Wb+HyR3DYqImT+qm4hBgLTn9h2XnOeS
         ujsoySIoOMWGoG2gtN5xRKy6bmjalxSzeReUDcat3s6Cp2ucd94lqyILJsyW1POz2nTR
         6wLNKU338593Ycrj9X08ox7rWoW0SELiR+dZMdefv0uLsrrhBMp+DSGZzob5XOW1OO9q
         zl5ys71fQTbXWCgO5/Gw/WdK1V3Nb9bKatUHOGXNY00vf3dv7BQ7IJQMvKrdMgZ8JaYl
         t7iishn17sUTPX2n9QDN6UoXohLWOBaT8pFqehALO/CPdsAB+EN2gUU68pQ93h8Mzr4S
         JOaw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797607717; x=1798212517;
        h=content-type:cc:to:subject:message-id:date:from:references
         :in-reply-to:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=bhXcMddhfc9TNc/Us8DUf7fV98dTgbXw90pglQr2oTQ=;
        b=Z8GZCVj29ZdA+zgOyrS42JCtywAoV9tiFMft3nCUiyhv6Nthr58AmiyfSyy1FfcmCv
         kcFlDcj2VqoKpqtj0u7ACLie9bDFvPL93YTsBqYIqJkrjTWOqyiKV+BU7zVgsFoesL0A
         ltxYuA8D/Z89oxjRY6G9LhF7onaeXxNpRBtLnv/3l1NRvewpaY2BotzPFqkNtz5qRx9y
         NlVqZenbk5NEsn7x02z4orlhvXgFdOVb5dwDcP6I1EumZABPkwFWFXLuPePYgBBGBq/5
         zb5LDd7Pr+roY+MxHlxeJjGnpvJKzA6QBdBVemK9eQjVh2T2tqV56NMQOJqQzFWmPho3
         7tfg==
X-Forwarded-Encrypted: i=1; AL+hErGE8CWfggyNa4LccQn6xbwqBmlss1VXCfrULJV76y2PDJlvSch/iyIz0BQMxEjaLdahFnkFjJn5Wp8m@vger.kernel.org
X-Gm-Message-State: AB4q+uHlEpIYye2P3Ijh8Ys/TbtZmE0gT/fKP84w5q4Uw0Px/XlNhsaV
	/ypMN1cnkancz9HyJF5QpstIfnvr66aeHrQWDj2qUOxjIz5ZbjpFD+EQCLSPq4jasSmrYP7bBiw
	cz0Ve/+RwxZ5j+fr6ksahISKT1c2M2MY=
X-Gm-Gg: AZFdTZcgjspggk4CSyPKhS+QXKqI1WB/G8g6wOdoT9i6906OR/oMLrd1V3eJMSR3/E5
	J5qgxnSF4xLp6K/skvUPRWMcoeP3GnTE8+4nrgWONqVaVCOJK7MQm7fGmKMhXuQdqdAvyt7mLUG
	l2KAgj4CoSqpRTsjJ5pOOvpcS3c4ntgIUGfQ7nZny403kaXzHy/kFzU9o0EG6FK2kF12NK92Jgv
	51NOfg0x2jMS+WDqXz6wmMtnpJheGgH4xSX7IMgYejFZPOre7X7DNVKpI3qiAnvqEDDlXNWnaW7
	P8HJiS3DlEdNbStGj5+yYJYJeuYKO6mWEjpn+FIKyWk3+o9QQJEtgVzIAkKGNbrxlBHOpRlvWtP
	tltNHL1JRzPfzTs+Rkr6e/gfAZxohEXSlDsVvwlK/afJW8oUlvSF0QG9NjXg=
X-Received: by 2002:a05:6214:f64:b0:923:c1b3:f9bc with SMTP id
 6a1803df08f44-92469a0b0aemr4140706d6.19.1797607717072; Fri, 18 Dec 2026
 07:28:37 -0800 (PST)
Received: from 77377267392 named unknown by gmailapi.google.com with HTTPREST;
 Fri, 18 Dec 2026 07:28:35 -0800
Received: from 77377267392 named unknown by gmailapi.google.com with HTTPREST;
 Fri, 18 Dec 2026 07:28:18 -0800
X-Mailing-List: linux-rdma@vger.kernel.org
List-Id: <linux-rdma.vger.kernel.org>
List-Post: <mailto:linux-rdma@vger.kernel.org>
List-Help: <mailto:linux-rdma+help@vger.kernel.org>
List-Subscribe: <mailto:linux-rdma+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-rdma+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-rdma+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Received: from 77377267392	named unknown	by gmailapi.google.com	with HTTPREST;
 Fri, 18 Dec 2026 07:28:02 -0800
In-Reply-To: <179756854528.3144.17912419392224309999@kernel.org>
References: <20261216151816.29692-3-samsun1006219@gmail.com> <179756854528.3144.17912419392224309999@kernel.org>
From: Yue Sun <samsun1006219@gmail.com>
Date: Fri, 18 Dec 2026 07:28:35 -0800
X-Gm-Features: Aa3M54q0D0IBacdCTCqoN03vF-KGh9zoBau-kVQwHEOq2Aj7dUjgkZQC1_OwJCw
Message-ID: <CAEkJfYNexwUD9ckjtSgas0yeqJOj64j3Yt6_0ptM2J=bSPnrrQ@mail.gmail.com>
Subject: Re: [RFC net 2/4] net: rtnetlink: Check request credentials in
 cross-netns newlink/changelink
To: netdev-bot+sashiko@kernel.org
Cc: davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org, 
	pabeni@redhat.com, willemb@google.com, andrew+netdev@lunn.ch, 
	netdev@vger.kernel.org, linux-rdma@vger.kernel.org, linux-can@vger.kernel.org, 
	bpf@vger.kernel.org, bridge@lists.linux.dev, ipsec@lists.linux.dev, 
	jgg@ziepe.ca, leon@kernel.org, jv@jvosburgh.net, mkl@pengutronix.de, 
	mailhol@kernel.org, subash.a.kasiviswanathan@oss.qualcomm.com, 
	sean.tranchetti@oss.qualcomm.com, sd@queasysnail.net, daniel@iogearbox.net, 
	razor@blackwall.org, idosch@nvidia.com, olteanv@gmail.com, dsahern@kernel.org, 
	steffen.klassert@secunet.com, herbert@gondor.apana.org.au, 
	maoyixie.tju@gmail.com, xmei5@asu.edu
Content-Type: text/plain; charset="UTF-8"

> Could the skb be passed through do_set_master() to the rmnet callbacks?

Passing the skb to do_set_master() alone wouldn't be enough. Neither
ndo_add_slave nor ndo_del_slave takes an skb.

> If not, could the commit message, and the new comment above
> rtnl_dev_link_net_capable(), describe these NULL callers as reachable from
> userspace rather than as in-kernel callers?

Yes. Userspace can reach the RMNET bridge callbacks via IFLA_MASTER.
A NULL skb only tells us that the callback lacks the request context.
I'll clarify this in the commit message and the helper comment.

This series leaves the existing RMNET bridge checks in place. The
tests described in the cover letter didn't exercise those callbacks.

I'd prefer to handle the slave callbacks in a separate follow-up to
keep this series focused on rtnl_link_ops. Would that split work for
the maintainers?

Thanks,
Yue

pw-bot: cr
