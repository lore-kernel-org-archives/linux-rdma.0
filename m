Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.217.97
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796222656;
	b=qzxXklfcba8Um4aNwT7Zs8yg1/NtF1XG8z1eCgEo+PRQKjmqnT6jDgHlOIXmn/rtSycV
	 Vb2NdLCdjHN1BtI4Y3KWzBucmHi1EJjISP24W3sJ3Oqny0NPniDE4MjGvHoNWHyh973pn
	 qpnC/FWMvsvP5+kuALSICcNz7R6FjWnOyN1dR5rEhLBLT6WJZ1FQyet/UTju9s0R/rzdv
	 YRjKSO+IDKKBoiZtKo+CpuVFEGV6LCMORYRw1YWrQ4wi3Sxd+ZHCLH8xOy1qCj38cRYjT
	 FAjI02jbUYTHv6rn+EBIAqAyYKHwkTqZw51r6sCv5zWmPQiph92qc1eIaCqY7GRtw0g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796222656;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 X-Relaying-Domain:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=RUr8BQis8BoylNwZK+edVFOFZlfz3CnolPJek01ojaI=;
	b=JL0huSjWLJEjufu1OB0psA9PIGSodxCuKjrKHMlstfnUIjZVhSHKapkRTEAT4eaHewXm
	 60/b5m7Tlvf/8ZM3Vp5/0ZBj+iip8++c+/21Tb60LPw7jnmp4hn65RT/GfvgDmt+2Lrrx
	 jj1KE9hVlZnUCRdLyZpGyl4E6yS/9GbmacPF//svMdjZGvX2CNkb4TooHDsNJCLxg5UtT
	 adZCyzspT30u2sTvkuQjAVo6DW8C6tYsnxzClTcGiED2jtkzQKxVuA9VJvQFh9q35gC/u
	 ldTUCJDCPtZe1dxsrW8Gxgx7XYqPRNjhbeqEMm2oaqb8Mr5ji8IgAxLENVLAZa7y6DA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=everpuredata.com;
	spf=pass smtp.mailfrom=everpuredata.com;
	dkim=pass header.d=everpuredata.com header.i=@everpuredata.com header.a=rsa-sha256 header.s=google header.b=egcftyXL;
	arc=none smtp.remote-ip=209.85.217.97
Received: from mail-vs1-f97.google.com (mail-vs1-f97.google.com [209.85.217.97])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4B275606A32F
	for <linux-rdma@vger.kernel.org>; Wed,  2 Dec 2026 14:44:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4B275606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=everpuredata.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=everpuredata.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=everpuredata.com header.i=@everpuredata.com header.a=rsa-sha256 header.s=google header.b=egcftyXL
Received: by mail-vs1-f97.google.com with SMTP id ada2fe7eead31-745497ac8fcso4819895137.0
        for <linux-rdma@vger.kernel.org>; Wed, 02 Dec 2026 06:44:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=everpuredata.com; s=google; t=1796222654; x=1796827454; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=RUr8BQis8BoylNwZK+edVFOFZlfz3CnolPJek01ojaI=;
        b=egcftyXLt6xKo0WdaijF7W2ycTZWnxKAI4h/F2JNs27UlR67w+eoNSKSmeKKXmbg74
         w6PTBVe6FP6fFrpw/TJ01KWDz+qNkon7Kj5olmV7so6lYXe/g9dETE2UmFiYSoZeLi3d
         4g/2Zcm/IrkTdnj4h/C/CkyL3+8ZThBrWZDvtSE7aevU7Ec2boFLyH8XyyHbMZFhQrut
         NgrDDPZP/0igIVaFG7rwOvHH714S9DiQ8N0N92Rt44pXbZx+4wLboY7JlGKbkaIrCVlb
         7uaIm+QMqxK9Raq1JTISER0rnb5YweRXhNVf6MAu0vk6s1FfHfcm2ZzyYLfhWWSBc8Pd
         86jA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796222654; x=1796827454;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=RUr8BQis8BoylNwZK+edVFOFZlfz3CnolPJek01ojaI=;
        b=Gd2lAAYYXFIWRN6jHW+h3nJ8FafvVi9H5VQhkgfTfkefWhsa5Y2JGtRHfft5ExvotB
         FVWyavdJN0rW25q+WCY7Qj6HZY5TIv9dquU1gTqYxo73ecAPlAXux0lomQSj0fxCnJUh
         3aIB4alVX5lzCCBUdaSkcJLHPxK8A8YbiLNobhG+aJ3FalNRnxgTm7EqA6sz2I1+b09l
         e9jvfdc41UWir2vJ9d0U+u3P7zdeeMTxy27Ugi1yqvu0x4lniWjG/4I2muxeNC2PuQZt
         vI/0H1dbpzI5n83QS2Tz4VimdDQOMx4C4YRos83kDeSp8D3WB7BOIuc7OuAgED6v4nPF
         lhSw==
X-Forwarded-Encrypted: i=1; AL+hErFOVrF+FA22UbPP114RwJoktrucpf9KULogKBwjE0qkA9jlweUMfxoMrgzY/GvENlSC3umNRDPxulvz@vger.kernel.org
X-Gm-Message-State: APuU4Z8keSp12GYmO4prKRO5btI2DpGUX34Lx49MjlAjc9r4wkb/lt+S
	F2NWg9SG3mg/qIrequLPjOFhnaxFy3zFBAuXf+zR7ZRW1h5z25xf9BY9/V4dHJtS94yN3z7BJDP
	xjagNz4XLObP3bbiKGOiTldKu5YqGGVPtR8Tq
X-Gm-Gg: AZFdTZcNqbQkeWr2ACSMtc0hv17B2PM812yBBj/BIR6g5yFj4gBmo0eGwWbVCaj7/iu
	H2j6yjmuh128LvoP1IURcAB9Lg5uPZySWQPvttdfbel5TD1ji/daDx0CTRXNxX17XLPbErwnKHU
	Ywsp2QVSizspGx20PGY1FMDWiE2+m3w6WexszDuG8MblbrmKqrs1Z5+8LiVTYI4eALxTWxq7kQ7
	eenQpm5DL6iDUKY5jbQWWIvfHxzZ5do6Jamd5z9FdEloVhxFpyjMbuqnRLsN95xDK5Ykp5K0agq
	K5Ryxs0gVaNYEL2vAx7QaFNp5y7sLWELvHm58ra53W2NqgUpqGGJYjWMuq3edLjAjXWzriF778X
	BrUDGWhhASMXDEg8F4TI7OaTD11o0xtADfFVW8D8=
X-Received: by 2002:a05:6102:580b:b0:7b2:7490:fd75 with SMTP id ada2fe7eead31-7d7393c670emr26694677137.7.1796222654068;
        Wed, 02 Dec 2026 06:44:14 -0800 (PST)
Received: from c14-smtp-2023.dev.purestorage.com ([208.88.158.129])
        by smtp-relay.gmail.com with ESMTPS id a1e0cc1a2514c-99e6e0fe353sm2952176241.6.2026.12.02.06.44.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 06:44:14 -0800 (PST)
X-Relaying-Domain: everpuredata.com
Received: from irdv-tmenninger.dev.purestorage.com (irdv-tmenninger.dev.purestorage.com [10.32.149.15])
	by c14-smtp-2023.dev.purestorage.com (Postfix) with ESMTPS id 1C9783405E8;
	Wed,  2 Dec 2026 06:43:43 -0800 (PST)
From: tmenninger@everpuredata.com
To: leon@kernel.org
Cc: dsahern@kernel.org,
	idosch@nvidia.com,
	jgg@ziepe.ca,
	linux-rdma@vger.kernel.org,
	netdev@vger.kernel.org,
	rpatil@everpuredata.com,
	slingappa@everpuredata.com,
	tmenninger@everpuredata.com
Subject: Re: [PATCH] RDMA/core: Use the CM source port in IP route lookups
Date: Wed,  2 Dec 2026 14:43:42 +0000
Message-ID: <20261202144342.840594-1-tmenninger@everpuredata.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261202111828.GL31440@unreal>
References: <20261202111828.GL31440@unreal>
X-Mailing-List: linux-rdma@vger.kernel.org
List-Id: <linux-rdma.vger.kernel.org>
List-Post: <mailto:linux-rdma@vger.kernel.org>
List-Help: <mailto:linux-rdma+help@vger.kernel.org>
List-Subscribe: <mailto:linux-rdma+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-rdma+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-rdma+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I asked AI to see if it breaks something and it claims that the commit broke
> IPv6 RoCE address resolution on ECMP nexthop groups by selecting an outgoing
> interface while using another interface’s source address. Chelsio is also 
> broken with this change.
> 
> Thanks

Hi Leon,

Thanks, I reproduced the IPv6 case. For a nexthop group, the source address
comes from the group's first member, not the selected path. That already
fails on v7.4-rc3 when the port-0 hash picks another member, and this patch
exposes it per connection. Would it be acceptable to fix that first in
addr6_resolve()? For a wildcard source only, when the chosen address isn't
on the egress device, it would pick one there with ipv6_dev_get_saddr().
That made every ID resolve in my testing.

I can also drop the fl6_sport change in v2, keeping this patch IPv4-only, and
send the IPv6 fix separately. IPv4 picks the source after the nexthop, so it
isn't affected.

For Chelsio, could you share a reproducer, including the address family
and whether the source address was bound? c4iw_connect() does its own
route lookup on the TCP 4-tuple, but rdma_cm's lookup still picks the
device, so I may be missing a case. I don't have Chelsio hardware to test.

Thanks,
Tim
