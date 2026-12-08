Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796738456;
	b=fxblVJPX1BCSLyfaK1M9qhzixtdfXuTgiIpvzHrrym1G4G3S71T4OnAeGwAPev/NwtOq
	 fpb00O6Vh+p265p0S0uZ+YRsoPEDce5+l8KkpeuX22B+m1skTFw+AIwKmL1LLKJqDlRih
	 98+ui7SuMH5+7R3dCQ4QRsphJbjdmiNMnoEBhV+W2Tlr9lGjDdMe99Cc6OXjHegMEqO5O
	 E6qkkRr5auyoMWmVMPw+wYP60RYTQOrMWybTZybaBrMPBmBDclTtpAI8+xocEUhVTpygY
	 2lXFW/LwAS6LNV5d8+PgI7XZoeR0pxclx9BV4TTVywBDTnkFarIFb6wtNLo08bY3K6w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796738456;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Mime-Version:Content-Transfer-Encoding:Content-Type:Date:Message-Id:
	 Cc:Subject:From:To:X-Mailer:References:In-Reply-To;
	bh=YFMCzw3phQcZtgJJb3TrQ2e/YcZGJP35o6DjWhOLfOY=;
	b=BABglCvmTSzt/gxHJEfMbACzjY8aFfpR+Q/avisTsRNcxS5okbauKoMqVP6d5fTO1QjA
	 abQUReRKxLO8a/HwtjUSFRXIHqL//DbZX9KD3TrCja1YWojFzHRMRxB8TD8HQfF1c4vSB
	 QEYmwZQRaVcEicMspjeFHBxQA8I7o7HCb5FhADlKRIBVao5oj28PqC0bovvV8aalXh3ol
	 qe7Adoz/Hq6gqHnMMzVl2ss/FgCgkwAqwBrccVCs1RgRodYqDHXRwdlrRTQBCMR1EJgcK
	 oLSeUhsayGlS+1AwliyyOMxEgE8yKYIixoBeY5wo5IpuiCjOt7pK0ucdFKX7w9L/GlQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=uRkZNqEh;
	arc=none smtp.remote-ip=209.85.167.169
Received: from mail-oi1-f169.google.com (mail-oi1-f169.google.com [209.85.167.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CB26E606A32F
	for <linux-rdma@vger.kernel.org>; Tue,  8 Dec 2026 14:00:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CB26E606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=uRkZNqEh
Received: by mail-oi1-f169.google.com with SMTP id 5614622812f47-53ec2cc397aso2624115b6e.1
        for <linux-rdma@vger.kernel.org>; Tue, 08 Dec 2026 06:00:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796738455; x=1797343255; darn=vger.kernel.org;
        h=in-reply-to:references:to:from:subject:cc:message-id:date
         :content-type:content-transfer-encoding:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=YFMCzw3phQcZtgJJb3TrQ2e/YcZGJP35o6DjWhOLfOY=;
        b=uRkZNqEhVRo/pOau9zGeEBmiMTTVCD72vjQ0P6pKMa2fqs1+IEZ8NbeHwK7XX7VGUS
         GPYxbL5e380VslIOpWdeI/BLudVOtw/3Knl2HoNYDHeM9Os62ltdlj9/pUpF2I53r1Iq
         UP6iVG4phDnrI5JiYM3S+tMWFVPO5gURDwjkA0cMVzLntsG1WpHpzXCCnXbSB+ubxTvQ
         EbtCt5bWLD+VbFS5dZWVM2PdcgxuprSDGkMTFKlrBIDkq0X2ScNMQzqkIqQ7fHaCr5od
         zsBT+Un6oOz6Ih2PWQlW82FMfKkauwm89RVrp3cQnaJs3I0Cx77IoG99lxAZZr4gwHvN
         RMHw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796738455; x=1797343255;
        h=in-reply-to:references:to:from:subject:cc:message-id:date
         :content-type:content-transfer-encoding:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=YFMCzw3phQcZtgJJb3TrQ2e/YcZGJP35o6DjWhOLfOY=;
        b=x2BK4qABXdrH2HOI0moblSsfGbhSvVUM6aHksIa3FNpXZMzLTnpA1jqWquO1iyT5ls
         N8T7fWxAIUdf3NsDSlK7wlfLMbJYHn9WfAuXZ9dkhGRrZncgFdzNeIQinSGHnzV2xOSf
         TcgNmg9K/c7S1E4iOzjQE3RJgt/yAGhzT7L0s60sggvyu8xpnqCRKwLP7jTmtlYLELrc
         v738BbyidWQEDJLkc8UyK+cKegnb4AB1fjWU+TtHwg+biaevCjHi3X89SL8Mf0JlMxpi
         RnMAwwBe7wRq1483eG0xi28qd9q7tWYus4QSxhWOfslpA/YDycRveQXf2rEM0xexNC5L
         ZFmw==
X-Forwarded-Encrypted: i=1; AL+hErGQHh+VT7u5vTIGxPlSyNzDTjJixNFww5ZLRchWzToN2FlF/5fkIkF2RMNMifI2wA7x5DuzKpdL7tKU@vger.kernel.org
X-Gm-Message-State: APuU4Z/qQFy96r1YKqfMn1onhfbhHvc3/jmxLhVUfVukzXjvaw9x9TOl
	GNQ+dYfFlc43igNQUB6NtTRiKIyVLQESfChGYqYYPhbQ8I3SMr7e63Gc
X-Gm-Gg: AZFdTZfH+BM++7W6TRVUVc8I6r/zHLj2z0riLnRrORdQeiFIf3UzYq4KxuQIym6b6/u
	/aGW4DtMwmBaycMWvCT5rBrPREug5Zni7IXXBc67O1xVCi6MLQKLk7cS0Qe9zl+hlH7kQmTs2k+
	ZRDw7N2p2Wjf6cnA7Z7Yoat+Sl1Vgxjr1i8YB97Da2pK56sn8TCvujihyp3aSypYhzcRCyVVQDd
	c20bYaSaXLurowSyJHI9KdadZdpKLVfwySq0piT6D/3aJjZHlF/V5PgxaIWmkxK8Eb8E2qO3uEQ
	FqnF4QlgHZzja7JP8+7r85nX2Nsb9WcZBnrLMkegplB460E4Idv9qkzMdGigo9xCXZ8qh5vcHBC
	6ougzBXn0xTUcFwNr5Op1FMpxQJMZI8FsYxwUbW2R+GrxT3vgesjcwEGgnt3+3G7/wc2TYBCt+1
	BcTeFggYXLDKKsThp6g8UnvYoHgGJSNcTQP/Pl45MUC/lAdPu2YIFX1lfbWlQICOpDCDV9mTz6j
	LhSUYqNnfPJ3iuBkHkXrgEGToAa3yexetNdJ9WdgLg4LjTK2tFIKLWJGxwEbXJBT2jVXY/5SeqW
	uahBe6+Y9IfXPOg1mbbc/tJ2GD7ihuZ/cA==
X-Received: by 2002:a05:6808:198d:b0:55c:844:98ff with SMTP id 5614622812f47-57f207f54b0mr14375942b6e.34.1796738454321;
        Tue, 08 Dec 2026 06:00:54 -0800 (PST)
Received: from localhost ([2600:4040:9399:4000:e553:72e5:7d37:c7ef])
        by smtp.gmail.com with ESMTPSA id 5614622812f47-57f1f6a74e8sm9077427b6e.7.2026.12.08.06.00.51
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 08 Dec 2026 06:00:53 -0800 (PST)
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
Date: Tue, 08 Dec 2026 09:00:50 -0500
Message-Id: <DNFEMH96QA20.K1JGIG413420@gmail.com>
Cc: <netdev@vger.kernel.org>, <davem@davemloft.net>,
 <andrew+netdev@lunn.ch>, <bjorn@kernel.org>, <borisp@nvidia.com>,
 <cratiu@nvidia.com>, <daniel.zahka@gmail.com>, <dsahern@kernel.org>,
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
To: <patchwork-bot+netdevbpf@kernel.org>, "Todd Bert Freed"
 <toddfreed@meta.com>
X-Mailer: aerc 0.21.0-threadmapfix
References: <20261124010601.3995693-1-toddfreed@meta.com>
 <179668620791.338576.11891146013429988185.git-patchwork-notify@kernel.org>
In-Reply-To: <179668620791.338576.11891146013429988185.git-patchwork-notify@kernel.org>

On Mon Dec 7, 2026 at 6:30 PM EST, patchwork-bot+netdevbpf wrote:
> Hello:
>
> This series was applied to netdev/net.git (main)
> by Willem de Bruijn <willemb@google.com>:
>
> On Mon, 23 Nov 2026 17:05:52 -0800 you wrote:
>> While working on adding support for socket-less PSP associations, I
>> noticed the case of IPv6 extension headers was not being handled
>> properly for PSP packets. It will be relevant with that series, because
>> it adds UDP support, for which the inner packet needs to be inspected
>> to set the PSP nexthdr.
>>=20

I fell behind on keeping up with later revisions of this series. How did
we end up with ip6 extension headers should be dropped at the sender for
all transport mode traffic?

The commit message says that psp_dev_encapsulate() doesn't correctly
walk the header chain, but says nothing about whether or not these
headers would make sense on the wire or with the rest of the protocol
implementation.=20

>> That led me to various other ways the encryption offload path could
>> transmit packets unencrypted.
>>=20
>> [...]
>
> Here is the summary with links:
>   - [net,v7,1/9] net/mlx5e: ring the tx doorbell when an accel offload dr=
ops a packet
>     https://git.kernel.org/netdev/net/c/bfc41dd2f61c
>   - [net,v7,2/9] psp: don't encapsulate ipv6 packets with extension heade=
rs
>     https://git.kernel.org/netdev/net/c/ad1ce01d218a
>   - [net,v7,3/9] net: don't fragment decrypted skbs
>     https://git.kernel.org/netdev/net/c/7a4b2f431908
>   - [net,v7,4/9] ipv4: icmp: don't quote decrypted payload in icmp errors
>     https://git.kernel.org/netdev/net/c/098c4ae912cd
>   - [net,v7,5/9] ipv6: icmpv6: don't quote decrypted payload in icmpv6 er=
rors
>     https://git.kernel.org/netdev/net/c/b9fe7a5d3164
>   - [net,v7,6/9] ipv6: don't send redirects for decrypted skbs
>     https://git.kernel.org/netdev/net/c/2cca0ee2bc1f
>   - [net,v7,7/9] selftests: drv-net: psp: test ipv6 tcp socket with exten=
sion headers
>     https://git.kernel.org/netdev/net/c/4eafd2d7241b
>   - [net,v7,8/9] selftests: drv-net: psp: test that ipv4 psp packets aren=
't fragmented
>     https://git.kernel.org/netdev/net/c/63cf85c4aa0b
>   - [net,v7,9/9] net/mlx5e: psp: tso: replace only the length in checksum=
 seed
>     https://git.kernel.org/netdev/net/c/2e45e2a99a7e
>
> You are awesome, thank you!

