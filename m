Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798603674;
	b=AihtWf0L8wA1oh2MA+c/I5u/OH9MmF/pe3sVz44injTP9VEdejpkopg2kkn6/w1ahCgs
	 Y8+bDwwCO05bmBIzWM9sFutKzs5Kb7CYr7DGRKsgePerN4xy/+Veoly6kDQ9QuVArHNPH
	 vVU69Xyn5E+0mKOofQzNq0tJXps9cB2hl29KjausnghT5/EoNMd+kCwPwni9zBFMuvbFj
	 J0VX36HzdX6rTU6bqvgtgp4j28YgsiiJ+NQH3+jBBHt2qq4f1AXcPc3j3z3TJSh+SjDig
	 GUuSPqIePskik581aXhvguGurw2BL841UFjzLRtRY6X1iD5kmxwkCKnXpgTy4p3l35Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798603674;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=kIXnEEr5r8uHZtxrndTPztZuMjwkW6CBroHe1KEgxz8=;
	b=S/C5l7Gn8udPHYhBGW78apL0g+cAaNO+F4geRQe11GQlG+ge0a86phR7WGghWEQFdJWo
	 0LpvwPKqmXhbzPWj2yAELTD4Uvw5NeUdqpVBaDGCqf+4mGQBPssIC5S96ND6v2P6oukkR
	 6Fr+uGzjHwdFbk2IplOvxElcNnmJxtRq/OrP4BrqjSAo/4wEi22UY788Twr6Yct5WYD50
	 z2hibnnYGC8d5ypmdWovMycA+TEkGnRFSFg5gzvotd7IprOwmZfWZY340y7ra2+8wn837
	 ie9L8daJ8sL7/E6cFwkVskj4f0tqQhGR+2uNBgkkmYwIpOwq7nQZMPPl0LOgtW6N5cw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=n4t4ilTY;
	arc=none smtp.remote-ip=209.85.214.171
Received: from mail-pl1-f171.google.com (mail-pl1-f171.google.com [209.85.214.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0B7FC606A31F
	for <linux-rdma@vger.kernel.org>; Wed, 30 Dec 2026 04:07:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0B7FC606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=n4t4ilTY
Received: by mail-pl1-f171.google.com with SMTP id d9443c01a7336-2f71743cfafso40085945ad.1
        for <linux-rdma@vger.kernel.org>; Tue, 29 Dec 2026 20:07:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798603673; x=1799208473; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=kIXnEEr5r8uHZtxrndTPztZuMjwkW6CBroHe1KEgxz8=;
        b=n4t4ilTYXd9cXZjzDBwF1Yqlaw3savUDesZUBB1vFTzROa20ERpADxDMWTXrewxK68
         Iy+prmJOv0bx4+3jkhRb/bX2e++dKuZ6fkTobHJpTX7KxndXYysVgh5G/G9k2Ni2h7iJ
         tHDyJokqyumDnSHC3kUsOQOvfGBGalK0IZkS7Z5YaJhNptMilJJ8faINCeRmI9hIRWyy
         /ovwKDNz9G3KKL3EclPCWkhgL46ZkXJugJPvONiZdB8cT3mPS+4EJ/m2OhGqaDa5IdA9
         RhUvlUR74cf866X17i4Keo/w7egI3hrLjMd6fOVdBBIAFE2Bg7Wc1AxnZGJb4N3tNrVl
         FA1Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798603673; x=1799208473;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=kIXnEEr5r8uHZtxrndTPztZuMjwkW6CBroHe1KEgxz8=;
        b=cIe0YzhuteB8ZWlcobzf2rshohS64UdjzG3YgtoJmk2cAl1pjiuGaGFtSEeBzM1cBQ
         W3cwUyP1bHXofHNXLIkggeUKEpJBV/3gkbV7+N96b/L5gY220KG7gtt5qtPvY8ZgMLgw
         tlzMLI9e8Caw4AyC/O3f8repvv3CYj7Mp4onTDoa1GsA9tHZlknkRQ+X9xfa5XASa8Uw
         EGiCMPHUgUGINLSQXa+q0x3VWkfrp8P3J8TJuKivmXBBF9hY94WFJVzqAfJKcHKO4LiX
         OmevWezPLV/5s0ABYud6t/5YVEQi9P87AzACNEGbFcmn4lf1xIZH84DwOaqEiiKFr/HD
         Xg8w==
X-Forwarded-Encrypted: i=1; AL+hErGGuSZwNn2NuYH+gaiX8d0jCldq3hV/15dcRl95np+ahjWoJo/F9fr5TubxlKJw+1v5qqmxr9TRwVgs@vger.kernel.org
X-Gm-Message-State: AB4q+uFVGm1moZj+Q6fj4fmU9V00MBc5btZ5/JjiWu5AVXh6kedlgnuj
	Fv5G4KN089xpsZR1NtDIZbRYP7yma8L6aWXhLgNDj5GTTM2N6toJBinD
X-Gm-Gg: AZFdTZc6C/R9yBxz6y5CfmfRX1b2RbTAbAXUzvBMH2qiHD0NRtlDwzh2dGKNMsSbyPO
	1WqUkzB6sYvFblxaZdRtzEeLQ22TZmKQ2EQP18E6YJTrxmuHGiB5CmCOmHupS9SAN0inwzLEJxj
	LsVVJjL7ws2bgMT5/gzuxbtU1sL98RLadw2zqePWF7OzV2E3XmDh9CizFLBCnGcBcmurMn8GI56
	ur33Gn1tVzeRRluRTnsDNEpCG6fyAgYQoGVnVsOcElDjGPNnAhvndx/v8KnSWQje7qzs0YKTLMi
	TV8VlXOfCvOJNiVHD/WCTYZM5L6oAERq6o0e3V63qPwUcXtCua8ahvVVPY8lYzdDt2QiRJMF0Jl
	inqbVs2jBBX6KcGDcbAXGF+1AHnLnqAcTzkqrem5mp6/nfjtWxm+AZoIMeJM2CO+dYKYYrFarCT
	93GoqFhW7nFUJgOrijJC2QZxDkQC3bm+QFdltZbJ3y9v7At0rnIr5gqjA6Ay/VfeDEE2jOxjhoq
	946U5amn4GfjpoDp968CvKDfCnwvgwzhlNAdkW9l1L06PckOfOgs/BZOSCxpRqOW33mQ2apisZA
	2CTX9Y4B6IKnu0A0yjEEkrpV3ksLUiG8ggKmrFO/yf7UMd3nVuAZpgIQk1quVSTActZJGIZGqoP
	WhxToMFic6mbuC4KXCWezdYsU33otIBCENA==
X-Received: by 2002:a17:90b:52d0:b0:3b9:bdb4:8164 with SMTP id 98e67ed59e1d1-3bbbbbce456mr18379228a91.64.1798603673226;
        Tue, 29 Dec 2026 20:07:53 -0800 (PST)
Received: from arch ([2409:40f2:314e:621b:47ef:6dc2:4eb6:db13])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bc453f585dsm25017886a91.7.2026.12.29.20.07.51
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 20:07:52 -0800 (PST)
From: Kritharth Shetty <kritharth26@gmail.com>
To: sashiko-bot@kernel.org
Cc: linux-nvme@lists.infradead.org,
	linux-rdma@vger.kernel.org
Subject: Re: [BUG] nvme-rdma: device removal hangs while a queue is connecting
Date: Wed, 30 Dec 2026 09:37:08 +0530
Message-ID: <20261230040708.13812-1-kritharth26@gmail.com>
X-Mailer: git-send-email 2.98.0
In-Reply-To: <sashiko-outbox-289029@kernel.org>
References: <20261226140756.1128919-1-kritharth26@gmail.com> <sashiko-outbox-289029@kernel.org>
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

> - [High] nvme-rdma: iWARP deadlock destroying QP under handler_mutex
>   before cm_id
> - [Medium] nvme-rdma: DEVICE_REMOVAL overwrite races cm_error and causes
>   shared-CQ UAF
> - [Medium] nvme-rdma: holding handler_mutex across IB teardown stalls CM
>   workqueues

This was a bug report with a diff for discussion, not a patch submission,
so I will add the Signed-off-by and Fixes tags when I send a real patch.

The points about the diff look valid to me, except that I don't see how
siw can still be in SIW_EPSTATE_CONNECTING there. handler_mutex should not
be held while the QP is destroyed, and cm_error should not be overwritten
once the connection is established. I will fix both if this approach is
the preferred one.

I also tried siw. The hang happens there too on unmodified 7.4-rc6: the
removal was still blocked after 60 s (1 run). With the diff, removal
finished, but only after about 8 s (1 run). I did not see a deadlock.

I would still like to know which direction the maintainers prefer before
sending a patch.

An AI assistant (Claude) did this analysis, ran the tests and drafted
this reply.

Thanks,
Kritharth
