Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.100
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796590852;
	b=IQlhUT9myExr4jBGcTbBnmo71MBzfxmhsrbr6TEZp8puSTvQnBRrEE8TmCkljiYoflBx
	 204cShHRyKI+rBEmgOmi4KFZ4pmTqjzYPung68+wGER2RyVihfRSNSalH4fkcgIOMHOF5
	 9jqpYv72jOA06vZHrp8vnfAQ/AlxB/ljjHh4yu6MNxKMzuvhOFbdlWDgY9UgPiu5kChby
	 KgIUXEiogWQUz88SyQk/sI8upY3eEz1xRtijiPppjCKT8Mx801WNgZdYEOhWnR9BWwt3U
	 8eirfhVhJWRLWEBQcDlSmxRwjzgn5542eVbp3hSN+wDI461vt80EGlfX/zprdmmiV8w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796590852;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 X-Relaying-Domain:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=q4zY9wOdnsML7IbOnZohsSPTHv2RdeSswbRHQeEM9nM=;
	b=IHlObsiFizrXMgIpavpHLXhD/Jr47OUIUqV3SDcInmB6aWFJcfI+KSZOtgaC5XAUMEWY
	 W+L4XYVX4AqO3AQ0uLM4bk7dmuZXmuFF+1OcoTCPytT28GzwL6vUh9iggBjHtbEcttU+b
	 Dy+kdaGRAqBmyeoib3xFSz72DaIhAdf22DKuzcjABu9PHaq5MVf1EfzjSy9lmeciJk41H
	 PnXzO0Fvdip6E1LR/l5tsEq1frwV13y96sOOc5JZAFHlA5BchDvt1HXDxlRzI4N4mEBFR
	 MKghFQQ1MS+W56D3SYsSA+LQHa9NZftu3Io2VxZ3SLoxfe7sqLBGBmdwhMjQyFGW60Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=everpuredata.com;
	spf=pass smtp.mailfrom=everpuredata.com;
	dkim=pass header.d=everpuredata.com header.i=@everpuredata.com header.a=rsa-sha256 header.s=google header.b=NSMasYQx;
	arc=none smtp.remote-ip=209.85.216.100
Received: from mail-pj1-f100.google.com (mail-pj1-f100.google.com [209.85.216.100])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E70BD606A33C
	for <linux-rdma@vger.kernel.org>; Sun,  6 Dec 2026 21:00:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E70BD606A33C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=everpuredata.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=everpuredata.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=everpuredata.com header.i=@everpuredata.com header.a=rsa-sha256 header.s=google header.b=NSMasYQx
Received: by mail-pj1-f100.google.com with SMTP id 98e67ed59e1d1-3b421e8d111so1628955a91.3
        for <linux-rdma@vger.kernel.org>; Sun, 06 Dec 2026 13:00:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=everpuredata.com; s=google; t=1796590851; x=1797195651; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=q4zY9wOdnsML7IbOnZohsSPTHv2RdeSswbRHQeEM9nM=;
        b=NSMasYQxzYcS1l2O2uw5KyO+J6jsXJ6z2xm01NLyXZ4wY5gqHuzeS06wQzQvC+mXzd
         40jWUZbbN2YkiOYIdO+6QHmMcAju4OY+xDyfjTbGP66jPsjwl4GxhRZdjEMolWPGneVd
         9fS4Io3WKzxWAxxC1nuiS/TYnc55qEVYIxYpriVfYL2reZx4peASgZNftYGRW2m6wGwh
         2jtypNira7+DF3ChEu1cYGdDtv0eEzCBaHttAruABRYUhDWABHYUHteCXLVFjq0myDS5
         GjJ588RT5/mBZF/JI3/KM8eUev4SsyC5oxZrVRiISQbO98wZIMMRvHRfNvAOqVaf2WOv
         9PIQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796590851; x=1797195651;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=q4zY9wOdnsML7IbOnZohsSPTHv2RdeSswbRHQeEM9nM=;
        b=c9zs/Tps21cPN4bIJ8C7R70h4HXa4ubSVFbsKU9eNP4PnsuSGA9U8MeAWDncSYeKTE
         Hhu/IDKioyKhiF2Wx1t45sns6IVZJj8l4nuivYuGTFKTq9Um6fIuhJmX1Ka9B4ZKIxlh
         rNo/i9KDBTLmyJJKkcZHTdzufpir4VGIuuxbypMt3AZkj645wUE8qpnxgLMDX+Ef4wGW
         DCA0iMMXKcn03zZENS7OrP8RYfbIYzXf5j0cKXehhCx88bPAT6MDBdNV8ObcamODG8p1
         NBE/s9miQfX9DJ/EY0PJuATiShBJ/Y8SoogxZJjchhVunuFpb9jebD7sQUa+7I/FCyEG
         Qp1Q==
X-Forwarded-Encrypted: i=1; AL+hErErmsb1ch+L4+tb+/9ejxfg0+CX+4S0MoHVz2plH/dN888KgLZaWsOEJSdqyDvQrJndlf+SmUHKXBp5@vger.kernel.org
X-Gm-Message-State: AB4q+uHbTtOhG9F1HSWdVQxNyLJHDzRbHWK9XrIwdOlvlqCf1xoBDd5B
	ux7ygVyal4XTN4fo6qBjmgmpjopRp3VvHWflJsxoGlh8z1N8zZUnBAx0yAtZVMp53qxPFTts8Zq
	fxqDBrjElqloidcDY3iIEHwfw1g0yVfW8Hz+N
X-Gm-Gg: AZFdTZdLCJe6V9iPlBPDQIJlyA2GWLUaPv0SVdNAY5d7ZAi8TO1JTDzHknyLRLL7Twh
	5hOQNqm7A7+l6x4VX/5VIimK984sCaNRbg+CxuK3smD3S7i+TyXmYlUaP+EpbLKPm4UqR0HQksa
	z713pirM7dkDipOe9Lff+BO+LcMMiAXKzbjgy2nKJoEetYI07HqRPu2xi9Iq8fNqSk/5+YT2s61
	9c9MiEcSlcTFXoYjNXf2M/TtCi3jSe2Ex+8h6cZqSLUqefmjm7OjNJz3vH9RLKYaKJT0k6Xcy4g
	5A9uHAQfp5v7BdYs8oV8SwUwwIeuvXton6/I274D82VO2E4UFEiOyZHeJsiTV5ffU2tWW1bN6aY
	VRtWcuxgiZpFY6+EdCIVPEaoYxj2BUuRolICAFWA=
X-Received: by 2002:a17:90b:3d8d:b0:3b4:e19:e127 with SMTP id 98e67ed59e1d1-3b5e06be122mr8355906a91.63.1796590851192;
        Sun, 06 Dec 2026 13:00:51 -0800 (PST)
Received: from c14-smtp-2023.dev.purestorage.com ([208.88.158.128])
        by smtp-relay.gmail.com with ESMTPS id 98e67ed59e1d1-3b61662cb75sm2169404a91.1.2026.12.06.13.00.50
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 13:00:51 -0800 (PST)
X-Relaying-Domain: everpuredata.com
Received: from irdv-tmenninger.dev.purestorage.com (irdv-tmenninger.dev.purestorage.com [10.32.149.15])
	by c14-smtp-2023.dev.purestorage.com (Postfix) with ESMTPS id 780DF341831;
	Sun,  6 Dec 2026 13:00:49 -0800 (PST)
From: Tim Menninger <tmenninger@everpuredata.com>
To: leon@kernel.org
Cc: jgg@ziepe.ca,
	bharat@chelsio.com,
	dsahern@kernel.org,
	idosch@nvidia.com,
	davem@davemloft.net,
	edumazet@kernel.org,
	kuba@kernel.org,
	pabeni@redhat.com,
	horms@kernel.org,
	shuah@kernel.org,
	slingappa@everpuredata.com,
	rpatil@everpuredata.com,
	linux-rdma@vger.kernel.org,
	netdev@vger.kernel.org,
	linux-kselftest@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2 3/3] RDMA/core: Use the CM source port in IP route lookups
Date: Sun,  6 Dec 2026 21:00:49 +0000
Message-ID: <20261206210049.1022603-1-tmenninger@everpuredata.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <179643105116.3146.11951961371618442363@kernel.org>
References: <179643105116.3146.11951961371618442363@kernel.org>
X-Mailing-List: linux-rdma@vger.kernel.org
List-Id: <linux-rdma.vger.kernel.org>
List-Post: <mailto:linux-rdma@vger.kernel.org>
List-Help: <mailto:linux-rdma+help@vger.kernel.org>
List-Subscribe: <mailto:linux-rdma+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-rdma+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-rdma+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

> Can this lead the iWARP drivers to resolve the destination MAC of a
> different nexthop than the one rdma_cm picked?

This is the same problem as the Chelsio route lookup discussed on v1,
where the mismatch was measured without this patch. Leon and I agreed to
handle it separately, since none of us can test on that hardware. I've
reported it, covering irdma and qedr as well.

    https://lore.kernel.org/all/20261206205415.1018938-1-tmenninger@everpuredata.com/

v3 will mention the iWARP drivers in the commit message.

pw-bot: cr
