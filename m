Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.97
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796311059;
	b=jCOWAPT4bVr4nx8wYpRvOEDEYswe05e1nMj5Dh8L1uzrIR5PyE3NVoQX+D/QcDt69jjD
	 u9ejlVVPL2wfoYhU5994PVjZntdI9BinoIYHcCyOytVHcTTPtOB5ys2aATWduDN5IpRES
	 BUjO7OUOSbqOb5mziU+ZRntNaaqL12m4AcOtLkv7r2bb9EfOVQ7YrtnYM0d42BkEAEnG1
	 7i5QPBnclhdRfoCeeFf6OpWcEfZhHg/AM/zv97yTFLV2pDPSfZVcCNVIKmMvgaqnTxh89
	 DnT+zLlApx4kudtq1bPLazr+oxkkF4qrHQN3oRW1CbT8iZmc2YOeXwl5wEXBBbnm/aw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796311059;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 X-Relaying-Domain:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=ci738M7j0pDDsM1TNcsJFQZqi8aMWZdlzyKSUuRE8a4=;
	b=cFXAyIi5iyY1Ib2GCJ8tUtCmiN8meSA9au40BSVzc6FXo0M58AdvGmklE7SKLC54Z6ZA
	 fgiFaDSPwPcUoHWH2IwVXprKE0Ht2YK8AiRFJz47EzjOTeq78wzDCES2QwwpEn0Ly5YON
	 dKWBmx1Li9dFmW2Ns6f4mzEdXMyj7Mu37fSKQup5YoEWN6jV+SMo1PGRI2TivG2Xc22GO
	 +CWW8qdAORXj99tzOiDxUXxOWYfW9YzeBuJoD7i40rpIc004PF+LI1CKqCLtQR5WqNyRc
	 VbIvVhiJGsQY1cut6cG5u5HQZlZFFcqV1cBdyt9sY0VYC/OYPsjQnV6Dh5ziEWOGeGA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=everpuredata.com;
	spf=pass smtp.mailfrom=everpuredata.com;
	dkim=pass header.d=everpuredata.com header.i=@everpuredata.com header.a=rsa-sha256 header.s=google header.b=4te5wHgg;
	arc=none smtp.remote-ip=209.85.221.97
Received: from mail-wr1-f97.google.com (mail-wr1-f97.google.com [209.85.221.97])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0FBC9606A322
	for <linux-rdma@vger.kernel.org>; Thu,  3 Dec 2026 15:17:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0FBC9606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=everpuredata.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=everpuredata.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=everpuredata.com header.i=@everpuredata.com header.a=rsa-sha256 header.s=google header.b=4te5wHgg
Received: by mail-wr1-f97.google.com with SMTP id ffacd0b85a97d-48e20ed3b9dso13026067f8f.2
        for <linux-rdma@vger.kernel.org>; Thu, 03 Dec 2026 07:17:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=everpuredata.com; s=google; t=1796311056; x=1796915856; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ci738M7j0pDDsM1TNcsJFQZqi8aMWZdlzyKSUuRE8a4=;
        b=4te5wHgg40WB+L2z39/Lak7HJaKnk9qY9owdli4uM+RUPlQDKSqRiLTvZJqfNxT5zy
         SsnSHABCFsm41axnvygtYmddmkNgE045Pc79YeIbt+9gj08V8kT7I0VN1MxRxoyfhJOR
         7i0cD7iklQXUyDHpRJt5telC1GAPwjCPFmPH6A3XXAs41ub4JE1RvgZkL6Z9H0VC67JE
         Kmx6iax4jZYXW1U1ZkuiH6JtscUrZ4RltCFxxYG/roiQgM5F5jFLVjQUqLgmMPMyZHtH
         tw85EbRgu5xeUniURbgmuwAcXa/Mr3ehTlk0vU8bIU3clRnbY897o3ilylXpd59xTPql
         wnfQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796311056; x=1796915856;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=ci738M7j0pDDsM1TNcsJFQZqi8aMWZdlzyKSUuRE8a4=;
        b=zn89SGHYi1hzkSwv4K1tdV1EbrpNmCUR9k4jJ/AUgi1ya62Tr6qgCnSG8WT4cRpDHF
         pVnO7Key35q6UcRUq4B4AVRd0EaOiywvnkP7uuf/Psxquvo57v937lOLH9aBhzzPIw+9
         Y7AHdU23Nbkun5xYNmJRHaRmGeff+scKGxjrqI4jW3tWi1WhbST6kLAqxripoVeLHV0q
         NU2mwkAGTat0KEgy2bf6M4ZaQPva4YPbdMj60cM1E82M3dzO0nki8Nq/82rnS/ZBKk3B
         RcPHqgNtXRYaFcK9zeFGnNyVab724LPUUt9xR98lvYNqxSturAEwJbn5Q32Cvtv8Yp/L
         JUow==
X-Forwarded-Encrypted: i=1; AL+hErGBT8NuRjwvfeGaU4DcnQI/2HmdFzOhhaj4cjU2JpU0ae9a72elXS5l0+7u7ox4OX0L5t6S6+3gJdH1@vger.kernel.org
X-Gm-Message-State: APuU4Z9en7Y9Shta8vUH4szRRM3hwoO7gv3bRrxafEdME3OsyDw0Xq89
	lUqsOT0iIrAxBMDdXW65w7sTAfyi2tDuOxXgkkZ64+LQOBUaqpZAihUwXo3LBAO3hKvxUSDfWAP
	HJepXFqodQTdoR/Ssh3PZ36jqKqYXMuxdOfkd
X-Gm-Gg: AZFdTZer6WchXWjnmcFQMoBCQnAXejpohkjfWJWwwnrPmv5dt7WEFHs9eKUi10yA+OV
	xVa+kEQOO9sZFOeBcQBMsKbAs4Hgwh74d7xaBHISi3eN5r2gCMF06m/EoHnYdUeCwUu03pZ59iX
	LAJ3nE0CZ5C8dX+UOkLKyEEVpd7zpaxh7Le0SSpQxXqLq1Q5a481W9G+t8Ztwmd9zD46MVB5mpy
	UIyskHFgcdJvGKB572T4DBtcRlcjVw05viDFss7CZP3WytN8WJnXvqlLqlqMyv45BB60E1I6W0p
	jT014hDMRXZaZmMJELdpzj6wII/uGFM5gHZ7gFVWNSyW/X9/KI9QpaT1z88sicTjs1UAdOGjgQ5
	h2bkrNJr0BhCEjZ7HwTe0P4wCYH27ftdzvS6w6l4=
X-Received: by 2002:a05:600c:4fd6:b0:4bb:aa4f:c027 with SMTP id 5b1f17b1804b1-4bbca9a47f9mr225627645e9.0.1796311056384;
        Thu, 03 Dec 2026 07:17:36 -0800 (PST)
Received: from c14-smtp-2023.dev.purestorage.com ([208.88.158.128])
        by smtp-relay.gmail.com with ESMTPS id 5b1f17b1804b1-4bbe005b643sm9893615e9.2.2026.12.03.07.17.36
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 07:17:36 -0800 (PST)
X-Relaying-Domain: everpuredata.com
Received: from irdv-tmenninger.dev.purestorage.com (irdv-tmenninger.dev.purestorage.com [10.32.149.15])
	by c14-smtp-2023.dev.purestorage.com (Postfix) with ESMTPS id DED7134088F;
	Thu,  3 Dec 2026 07:17:04 -0800 (PST)
From: Tim Menninger <tmenninger@everpuredata.com>
To: leon@kernel.org
Cc: bharat@chelsio.com,
	jgg@ziepe.ca,
	linux-rdma@vger.kernel.org,
	netdev@vger.kernel.org,
	dsahern@kernel.org,
	idosch@nvidia.com,
	slingappa@everpuredata.com,
	rpatil@everpuredata.com
Subject: Re: [PATCH] RDMA/core: Use the CM source port in IP route lookups
Date: Thu,  3 Dec 2026 15:17:04 +0000
Message-ID: <20261203151704.2171727-1-tmenninger@everpuredata.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261203121952.GR31440@unreal>
References: <20261203121952.GR31440@unreal>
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

Hi Leon,

> I don't have either.
> ---- from AI :
> Chelsio IPv6 iWARP has a separate connect-time failure path. With two separate adapters,
> CM can select one adapter using the source port. cxgb_find_route6() repeats the lookup
> with port zero and rejects an egress belonging to the other adapter. c4iw_connect()
> then returns -EHOSTUNREACH. I reproduced the routing mismatch in a network namespace
> and verified the error path in source. A hardware connect test remains outstanding
> -----------

I looked into the Chelsio mismatch further, and it is a pre-existing
issue rather than something specific to the source-port change.
Replaying both lookups with "ip route get" over two-way ECMP, treating
each port as a separate adapter, the IPv4 lookups disagreed for 93 of
200 connections before the change and 97 of 200 after. The IPv6 lookups
were all or nothing per destination before, with some destinations
disagreeing for every connection, and the source port makes it per
connection. So I understand the regression concern for IPv6.

I have a candidate fix that retries the lookup restricted to the
adapter's own ports, but it raises questions around policy routing, VLAN
interfaces and the iSCSI target, which shares the libcxgb helpers. I
also don't have Chelsio hardware to test it.

Would you be open to handling the Chelsio lookup separately? If so, I'll
send v2 with the IPv6 source address fix, a selftest for it and the
source port change.

Adding Bharat for the Chelsio side.

Thanks,
Tim
