Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.226
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796590851;
	b=1pf62kHPPV18WOy9mPkWEKjxTGOU0kNjnz8KfTUsXm5KGSwcozX1wDPpeUACIPyUo8p5
	 iZB6tmx3L3QIJteIiEWFcVxwrjYaaf3jUqIdii9jVTlIIw1L1xyPan9SrtoF2KeUsyYq4
	 hwqjvDUBjJGqYGDVcvfADEzxORNKVgpd4XQ50j/ZWvPfKn/+fsbXaAN9trqChWukgz83J
	 8/VEIwaJ7NM0yfy+NUPXMm5vLCCQc7LzB7aCYUr8oemjxdooZUmLWmGPzoPWkxYN4Neot
	 Gw/faIxpBAYjpZOVpwQIdqbKbH81ckhTq/Nf32pMBFivi8hb7miXR2cBJtMeADojgJQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796590851;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 X-Relaying-Domain:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=C9ER5jJPukUBcLbnhXd2EKOnMMMmhMm/pasZ6KvxN6U=;
	b=eoGRRtL0a40IaNn7eckOV18GlKEcQZMMEs+dxlGFzVVihIcIqe6GISg/r4XTn+mP6CkH
	 RRDhGfwx2lNahjmsQKJ09nV8steGWmIrp7g3WbDeg5wrqHsQMqWL5a2MqhuFWyqo7/mzf
	 KLNp+Ca4sStUG29Lq7XPNhJ93halpNt24nwNsVFNN8DSWlY4KZqj3V/nXJ1NhBYlv7w29
	 VSTg4pIlt5bdUar0I604phngnAZ5dq3GwxE1hm+tVDxjzQ+BH9iDIAnbMWwqrDNr3Agjr
	 08/0+IduyS7CGe4Qok1Xu8YEpzNxi11FWBHMdRcWlZnt/KyZn1PW8bzjFox6k1zvmsw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=everpuredata.com;
	spf=pass smtp.mailfrom=everpuredata.com;
	dkim=pass header.d=everpuredata.com header.i=@everpuredata.com header.a=rsa-sha256 header.s=google header.b="IRRvz/h1";
	arc=none smtp.remote-ip=74.125.82.226
Received: from mail-dy1-f226.google.com (mail-dy1-f226.google.com [74.125.82.226])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 09AD0606A322
	for <linux-rdma@vger.kernel.org>; Sun,  6 Dec 2026 21:00:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 09AD0606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=everpuredata.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=everpuredata.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=everpuredata.com header.i=@everpuredata.com header.a=rsa-sha256 header.s=google header.b=IRRvz/h1
Received: by mail-dy1-f226.google.com with SMTP id 5a478bee46e88-386bd881d39so4833137eec.1
        for <linux-rdma@vger.kernel.org>; Sun, 06 Dec 2026 13:00:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=everpuredata.com; s=google; t=1796590850; x=1797195650; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=C9ER5jJPukUBcLbnhXd2EKOnMMMmhMm/pasZ6KvxN6U=;
        b=IRRvz/h1w2jhUX2LrzSzHNcJCHp5GWHPs+odE3LILY4XQQPux9bNFTvGsWm6cyXq9k
         UEuWzp4iJDsBKDG4a5FCna2/ghm1C6Ao+57uIcC+WThZBhbFVM+f7BeRi7z0ZAPQlE95
         Iw8QqzJYPUB00aJ1sXFf/xJQPgohZA0799zuz4AAiEiq/RsxxfWtL9HcddIoueTNg94L
         RXa8hKJRtaq3uswU2KkqbEpiPAYEB+mCN/QNTBv22TgygiCDRwwlUMDaVvjtx6P+UMKc
         a7l1i13ra6LbF4iO9P9Evv0KfsrDC5pj+LbCC+nhzz7+jIZz1Xcz9oRcp5Cp/hfaTnt5
         8I1w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796590850; x=1797195650;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=C9ER5jJPukUBcLbnhXd2EKOnMMMmhMm/pasZ6KvxN6U=;
        b=03TipVbiTg1VVXvxNehHOC+0X7ljdLg7AUKpZqKEYEElpH/59fg6KinHPx9k9Ifxbh
         U3e4iNR5P0XrbKv4fBx2goMmNwAGST9iDzRAkpXsoS5Q/HyvGn+TNDUdhfEY86iPmy3S
         jM4ejcR/xlKqINk5wO6tt8cxoYM22drsf1r1Nwq8u07PP5zYhIWxoh8jmf5ofpCvJpJD
         tAn+yzoIDCB4Eoq15dslJITXanvPmNgVz3kb41CSz8iumjryUQb6p297vhBiZP0wVYti
         PvhRzKwfzP9R4o6Q2gE+CJBn4ry8M8v8OIrPUAbALP9Xr1ltl7f+Yy4BRfQICT4AfRnl
         73Vg==
X-Forwarded-Encrypted: i=1; AL+hErEuBTYOPJCS4JhoZ8YVv5on3fqxeCe/VPsptk8jIsfTcPt/URUp4eIIR2zhM/RcgehrC5MKJkwIHyQS@vger.kernel.org
X-Gm-Message-State: AB4q+uEJGJ1XF9nz+e7WF/nPHnBwxLNGP/Ka+3ESm3zkqCvr4f75UHoZ
	UT2lAj4nxzR/M+fNT3WaMoX66XhVF2xWobANp3rmiIvaAVmfXut0CQbkLEiU0eXvttIr/jAN4Bt
	KOxgeGAjo7yeCcV/7GFMzJCkWnIFPqqd4VYn+
X-Gm-Gg: AZFdTZcn+8L0v51wv1Ud1UshgNG1koZeAOKjtnHL+J6YjqE4gwvYYLgOdO5I0u9H1hM
	18r9tWIZrhmksMto6iH+ZOtYNQHZSPv0iSJmRmgL1OsZAq4jsnXitW3ZHOw25RtW6W/DsAChvzT
	44tzgcfYeoBUzwDqPteLlsrmt+z6u90ZliOItl/UHvpTCtOQHkuHD9iFkvUybFKJZSajVvi5AMf
	lxzLnnVtLoTA6WW4ILBHyATs6sVCPAThzQluFHZ69ZUzWjxHA9TwF3HWC1w2gU02dQnFRVP1MZQ
	S8P373MvPGwE2HakY1un1R/bn3Bazvd96ZC18SNLYqffYZnvOyDbB2WVRzzhxtSc3MeELlr8XrE
	ofozsLX+N88DN0xrdNbTbjIYFSAVRZIgyEws/6eo=
X-Received: by 2002:a05:7300:d107:b0:386:bb1a:bd09 with SMTP id 5a478bee46e88-387520d28a0mr8396119eec.12.1796590849929;
        Sun, 06 Dec 2026 13:00:49 -0800 (PST)
Received: from c14-smtp-2023.dev.purestorage.com ([208.88.158.129])
        by smtp-relay.gmail.com with ESMTPS id 5a478bee46e88-3875219ed2csm1331907eec.11.2026.12.06.13.00.49
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 13:00:49 -0800 (PST)
X-Relaying-Domain: everpuredata.com
Received: from irdv-tmenninger.dev.purestorage.com (irdv-tmenninger.dev.purestorage.com [10.32.149.15])
	by c14-smtp-2023.dev.purestorage.com (Postfix) with ESMTPS id 2E4E33417AB;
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
Subject: Re: [PATCH v2 2/3] selftests: fib_nexthops: Check the IPv6 multipath source address
Date: Sun,  6 Dec 2026 21:00:49 +0000
Message-ID: <20261206210049.1022591-1-tmenninger@everpuredata.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <179643104959.3146.13111926631613838779@kernel.org>
References: <179643104959.3146.13111926631613838779@kernel.org>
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

No v3 changes will come from this response.

> The commit message says the new check is expected to fail on kernels
> without "ipv6: Use the selected nexthop for source address selection".
> That makes this case likely, for example when only the selftest is
> backported.

I'd like to think this test won't be backported without the fix.

> Would it make sense to reset rc=0 before the "no valid neighbor" sub-test,
> or to set rc from the exit status of the run_cmd "$IP route get
> 2001:db8:101::1" call?

Yes but I think that's out of scope. I submitted a separate fix in

    https://lore.kernel.org/all/20261206154325.791727-1-tmenninger@everpuredata.com/
