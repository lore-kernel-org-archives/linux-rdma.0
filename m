Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798420922;
	b=roYHVLKpySGQV9OlUzC/pRLib67uTQZ1bw/w82HAf/SCdNzvT3d1sJMY9F7qFmLvKN5b
	 ItCxKwZmLbmea26OR0kltLH2b/1+80tjoq/vF2Y0kUcL8YAD6IOBkKY1q2JBAevD4uK7C
	 DtfETd3WpSOHgl9cvjw1GTPPw4aCZMGxCj1GeJtMJeuFV06IxBl2BKTNUDItoMQUhIGzv
	 ZxQB8sOfgmtOqdBL0MRCTalDiKXnBoGwSIOXQUttyFf2an1jnSUpdGKzUWq9qn2H0najn
	 FS7BPewzUEjeCJB2YIZM01R9HwUTiSlM1MFs6cqS2NIur10tuFfjGPSxfipQj+Dpbow==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798420922;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=WXWPy2ZHhX2UZPcZa3KZ+UN3j/wx3Z8zT4Ij3cLwOzQ=;
	b=vLghaVbXmkCEEnVURsLHGwzHpLTXCfwBagaf3yMOLrzpSfOyTz7V1hK5Sjqxxc/UtIua
	 1uzgcTYyoa93NADCt2Mai0m9USd5+6HkspMVMqnpRxhp1Sh1cPi911G8s4rqRBJND38PG
	 JD0TwC0PDYya6igrSE4iIMWJxjGR2LtKWsHEK7lCS/FmWgHXEkPTm7TsYiLYyhQojjilE
	 YFCQj/4HXR0G/W8zwNXILyOmwa+yk6FAuZJfvMPsfB41IISCknbd9u/NJLFVXKux8+mff
	 StBTiWt1+B3o6RgnYEQqC5OC57fQNdxC/8IbL+fzX5HUPL5nqUQwV/ytZEzFf/zlg1A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="HaAB/uix";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 956DA606A31F
	for <linux-rdma@vger.kernel.org>; Mon, 28 Dec 2026 01:22:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HaAB/uix
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 09F7D1F000DA;
	Mon, 28 Dec 2026 01:22:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798420922;
	bh=WXWPy2ZHhX2UZPcZa3KZ+UN3j/wx3Z8zT4Ij3cLwOzQ=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=HaAB/uixk/MfeWUMtB/x9dcumYhDt1+y1tdG9cgF8jWxiTMg8B2crvYE0I+Fh7A35
	 mkHdbT85zsyBzaQ1Gr0I16KyKojTNi9bvrjlsaXxezQ7eyFJucL4eR+E8HnmBtgh/A
	 KQLhCT+ohPUz+HTqa3m2sE9LQwfzkCdq2zcgeRZq5iKo6ncB4QfhbY9myF5WLcGTik
	 vuwyJOcjV6cX47a+pMyltk7MV7a9ab02RCBE25ORerSq8nNS4vfvlhdaEQqmK/vzMB
	 VUT3NfW41uv5jpqv8G+kemGfYuDRWV7eFzkNwkzbgE8ExREf4/FGdEDhMc09P1qo7L
	 rFXlSd3VD34dg==
Message-ID: <sashiko-outbox-289909@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH rdma-next] RDMA/cma: Balance IGMP joins and leaves for
 RoCE multicast
Reply-To: sashiko-reviews@lists.linux.dev
To: "Yifan Feng" <evanfengff@gmail.com>
Cc: linux-rdma@vger.kernel.org
In-Reply-To: <20261228010948.72225-1-evanfengff@gmail.com>
References: <20261228010948.72225-1-evanfengff@gmail.com>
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
Date: Mon, 28 Dec 2026 01:22:01 +0000

> From: Yifan Feng <yifan.feng@bytedance.com>
>=20
> RoCEv1 multicast does not join an IPv4 IGMP group, but leaving a
> full-member RDMA group decrements its IGMP reference. If a UDP socket
> joined the same group, the RDMA leave removes the socket's membership
> and silently stops its traffic. A RoCEv2 join can also increment the
> IGMP reference before an invalid MTU makes the RDMA join fail.
>=20
> Record a successful IGMP join in the multicast object and leave only
> that membership. The leave cannot repeat the join's test instead,
> because the default GID type can change between the two. Skip the IGMP
> join if the MTU is already invalid.
>=20
> The flag is set before rdma_join_multicast() adds the object to
> mc_list and is read after it was removed from that list, so the race
> that removed the earlier field of this name does not come back.
>=20
> Fixes: c012691508f5 ("IB/cm: Remove cma_multicast->igmp_joined")
> Fixes: bee3c3c91865 ("IB/cma: Join and leave multicast groups with IGMP")
> Cc: stable@vger.kernel.org
> Signed-off-by: Yifan Feng <yifan.feng@bytedance.com>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261228010948.7222=
5-1-evanfengff@gmail.com?part=3D1
