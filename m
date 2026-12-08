Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.219.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796756178;
	b=CkyiCebnHHaBguVil3D5JQKgSscrDvVdyaqlTCI6l9UN1Yer5yBn157eKpZ1B9b0mzP1
	 n00uYCdSxz27yWR78Gzoys8JDNRl6kB65i+Zxzk7Ltfp01iWV3ZRcflre7nPXGnzBGHVH
	 yf561MZY8ZPYKIqaX+IAmT+RsaW75XTkYL9Q+WkRNZ0G2Ga/1IbFgeTeYUVQMzZHNshwF
	 Am7pe/T4vxSvieU3gTNClGaQ1HtLnu7DsjjSN5TZZHBDn4W6sqGNC3jlDuVojhZa6ANNj
	 r152TEqPNlrzTbBLCIcdBHCKRjUuolhaSpsstPiDbbhk2GARvxcE212mlqJzepZlStg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796756178;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Mime-Version:Content-Transfer-Encoding:Content-Type:Date:Message-Id:
	 Cc:Subject:From:To:X-Mailer:References:In-Reply-To;
	bh=lA1sv+8FQCNbXKad7lLCsJrNWakvLft3VeItkFeTMjg=;
	b=yDrl/BWrsbv1y8CLap0lw82qmFeyj8CPoDR6LoEmAUMseUKfl2T4fb8vhhhMGef8/PpB
	 ia76lVZQz3hRgmATB1tnMGsU8XJrTE1bW7WHRIHVFNgXQK1CAa1rAfvdFkZ7MY94zjIJO
	 vNERz8vrqzwVv5GMmJ1OY+0npWgqHuFR9W8PiZtCya53wxoZIAl7P++Gv70I6DRVymdyO
	 FdtaGzB3Z+hMzTLNWcNSX7u50D8XIYYkyNIJzbWDv/y9Q4tKR9NMLSHfLJK7SFQPQ/aAO
	 OJjs6cTM4cPkLmWU25pWS8hN9l/q9KGzyzqUweX4M/PnBAYfTvB2tUJAdg6nmvI37qg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=tu3pqibw;
	arc=none smtp.remote-ip=209.85.219.52
Received: from mail-qv1-f52.google.com (mail-qv1-f52.google.com [209.85.219.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E872A606A680
	for <linux-rdma@vger.kernel.org>; Tue,  8 Dec 2026 18:56:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E872A606A680
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=tu3pqibw
Received: by mail-qv1-f52.google.com with SMTP id 6a1803df08f44-921e7e4b493so2087916d6.1
        for <linux-rdma@vger.kernel.org>; Tue, 08 Dec 2026 10:56:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796756177; x=1797360977; darn=vger.kernel.org;
        h=in-reply-to:references:to:from:subject:cc:message-id:date
         :content-type:content-transfer-encoding:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=lA1sv+8FQCNbXKad7lLCsJrNWakvLft3VeItkFeTMjg=;
        b=tu3pqibwGXgBJTfPx9RnsRyBxzWTF5LTgzeHXusxzX/6KqpGjHpqI2OG+1RwbQa0cB
         wBKXyP87jD9fbxTkJV1D1MHEPK4mz6GbTHchmZwbyDzDQx2oZAd8M26yAwWRd/JQ3imj
         K5wZna+6nT7PKm/SvcUAogFAdevbOv0h+72JXjKBhNd5AbRpK/TnIkHgrzwXxGXTwQsg
         3neGdXeI+ibn1T3HBG38Raub5DMfMSVbJddYWWyadmITo4MpgMCIcAbTDIruE/ZILS++
         /N2kBENGXSpe4gQCOfktRVXOVjVHk27Kp+vn5l/UOlymMsGsE98E06Gd+LjLZiOXjSzu
         J1yg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796756177; x=1797360977;
        h=in-reply-to:references:to:from:subject:cc:message-id:date
         :content-type:content-transfer-encoding:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=lA1sv+8FQCNbXKad7lLCsJrNWakvLft3VeItkFeTMjg=;
        b=R3QU0N7VWkqksL71yMWq+ApSCKEx4eVLbbLtQ3J8SxGy7FR7kKiacW8TBp8DbqmZ/l
         y64nVMmOjbF5eZZk1Daf1TdWLv+y8NKEtQLl1jD7dRENNS5QXdY4Qcz93zY+dymneTTj
         uvGBdIW6y+LrNV9W02Ckvi+8k0tWLamHHWZeCwMPK4bIByiJAlnmw5SDne4dJPMokrwO
         hQZRcSHrTfrrbK7Znrk9ky3HpJ82m+tTC742+GoANaYFUfmb+zb+7MIo+f/UbH6VpRra
         9fFLCNzkIvJ2xHHnEM9YiDMJXrvxZxc4heYXFYMENWXLfNGEZfV/uGfLtth6zZUccDUK
         1w6g==
X-Forwarded-Encrypted: i=1; AL+hErFtsNZb3pZHBEgvF0xgruc0iFVEgu7NqFv+inOB2CYleOop9D7KBL32bkUUbYes3oFK8XaH13sJ1Feo@vger.kernel.org
X-Gm-Message-State: AB4q+uH918MTN31xljnu08prBF0Cvz/7dl/yaC/iBmQOXM/bPnILz1Sf
	gbV45GFNGr3EeLpEzBAkw8HXw4UKcBLKWKBgzo7gCZ6+DfLSkYph78U4
X-Gm-Gg: AZFdTZfV+Irzui0kZ+Hb1k00ptnxQbMbkWsnt0ZwW92gghJlL4GbQmvSZa5tpE+mT6V
	yx7l4hKMXASbKR6pqsUPV0ba9v/9al5Be9rTKXtFwdVHwsFo/y0EdJJ6goaVpccJfNFKdLtmDXB
	ejTQoM3GTLPDjDoX72L9WOEIvTyc5BfNWNIuVb734czA/H2J+G56YnqzzkwY2Wj6gyz+3xLtz0I
	EAnvrKmRs4GcR+QB09DrhuXSeSI3cb959r9uZw9HC/0CEblyPKF7o+zr3ag7o+U6lRw3SxM+/IJ
	Q1IjVrIgWjPfmZrYPDjI2vvOA7kmwB/92SSmyX5B/rhRXR6dqXWnrvNyilCx4f8i3FSN2epCLNI
	vCp3sJcUHf2jbSY+IkTuOGWcM4EwJ5CEbiBuHudYwGqMl9Jg6Mz+WuG1mPFrHWxsW3HGJftVZSs
	r+5/V/wIc6r6FIrNk8xtxG9CbaOH8wA6d7s5eIoCWuXMOVRahLTshVunopck1F5OigaZiEi2W5x
	VZnjslig/MJZe3jbllNVogAnHesTEIiLrFJosq+7K4OFYHgT2jUcqjNiSwRmgbolIM98RO8QNYI
	myiGGjkqowzEfDaHyw==
X-Received: by 2002:a05:6214:3102:b0:921:23fa:2c05 with SMTP id 6a1803df08f44-923c3710a57mr143256d6.46.1796756176681;
        Tue, 08 Dec 2026 10:56:16 -0800 (PST)
Received: from localhost ([2620:10d:c091:500::5:a36a])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-923c318bc62sm1451936d6.40.2026.12.08.10.56.15
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 08 Dec 2026 10:56:16 -0800 (PST)
X-Mailing-List: linux-rdma@vger.kernel.org
List-Id: <linux-rdma.vger.kernel.org>
List-Post: <mailto:linux-rdma@vger.kernel.org>
List-Help: <mailto:linux-rdma+help@vger.kernel.org>
List-Subscribe: <mailto:linux-rdma+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-rdma+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-rdma+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Tue, 08 Dec 2026 13:56:15 -0500
Message-Id: <DNFKWNVUALC1.3EI4SK8S4ODWK@gmail.com>
Cc: <patchwork-bot+netdevbpf@kernel.org>, <netdev@vger.kernel.org>,
 <davem@davemloft.net>, <andrew+netdev@lunn.ch>, <bjorn@kernel.org>,
 <borisp@nvidia.com>, <cratiu@nvidia.com>, <dsahern@kernel.org>,
 <dtatulea@nvidia.com>, <edumazet@kernel.org>, <idosch@nvidia.com>,
 <kuba@kernel.org>, <john.fastabend@gmail.com>, <leon@kernel.org>,
 <linux-kernel@vger.kernel.org>, <linux-kselftest@vger.kernel.org>,
 <linux-rdma@vger.kernel.org>, <mbloch@nvidia.com>, <pabeni@redhat.com>,
 <raeds@nvidia.com>, <rrameshbabu@nvidia.com>, <sd@queasysnail.net>,
 <saeedm@nvidia.com>, <shuah@kernel.org>, <horms@kernel.org>,
 <tariqt@nvidia.com>, <weiwan@google.com>, <willemdebruijn.kernel@gmail.com>
Subject: Re: [PATCH net v7 0/9] psp, tls: don't send offloaded contents in
 cleartext
From: "Daniel Zahka" <daniel.zahka@gmail.com>
To: "Todd Bert Freed" <toddfreed@meta.com>, "Daniel Zahka"
 <daniel.zahka@gmail.com>
X-Mailer: aerc 0.21.0-threadmapfix
References: <20261124010601.3995693-1-toddfreed@meta.com>
 <179668620791.338576.11891146013429988185.git-patchwork-notify@kernel.org>
 <DNFEMH96QA20.K1JGIG413420@gmail.com>
 <CADh2yMwgZwed8FCHKJJyf-w=zpu-JYbXkvUtD+gu=Damh1t0kQ@mail.gmail.com>
In-Reply-To: <CADh2yMwgZwed8FCHKJJyf-w=zpu-JYbXkvUtD+gu=Damh1t0kQ@mail.gmail.com>

On Tue Dec 8, 2026 at 12:32 PM EST, Todd Bert Freed wrote:
>> I fell behind on keeping up with later revisions of this series. How did
>> we end up with ip6 extension headers should be dropped at the sender for
>> all transport mode traffic?
>>
>> The commit message says that psp_dev_encapsulate() doesn't correctly
>> walk the header chain, but says nothing about whether or not these
>> headers would make sense on the wire or with the rest of the protocol
>> implementation.
>
> ip6 packets with extension headers don't work with transport mode psp
> sockets was already the behavior. In other words, nothing that was
> working before stops working. It's just that such packets are dropped at
> the sender instead of being transmitted malformed / unencrypted.
>
> Initially, I thought to fix the cleartext leak by making extension header=
s
> actually work. v2 and v3 went that route. But it quickly became clear tha=
t
> this would require a bunch more work, probably not suited for a net Fix.
>
> We had some discussion about it on v3,
> https://lore.kernel.org/netdev/CADh2yMyGdz8XR263w9PbMf+pM1MvNh015CUX69NdY=
CMfjFnv1Q@mail.gmail.com
>
> The drop isn't intended as uAPI. ip6 extension headers support can

My interpretation of the selftest patch is that it is asserting this as
part of the uapi now.

> still be added in net-next. The selftest(s) would be changed to check
> sent-encrypted instead of not-sent.
>
> -Todd

