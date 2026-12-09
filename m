Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.210.47
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796834685;
	b=ZdOcKygMBfzqwieHGxGVzwMI85GaZ3e3vpNm46x2jr/hEZnLiXRXrjrAXGSr2gF5m1d0
	 81Y96vhzeI8u2HjDhdcozmVDirP+BOoP4qJ6MAQEeKzR2+Y7JKRL5Q1pL4T2/dGZh4qYP
	 n6e+6FmNiymddwYs6drS5LUDZfg4YV5i7qJlfGCgJUoLUtRmnf3nDam0X8vUI6fESK2H0
	 y/wlZow9ORHf9E3zSBG+PSEnUbhW0YFroWmVAQUCVgltPPmuiGc4XU2PRuyFt3vzVeFTL
	 JZ63qoABrwLWlMYUXuO+qtoWbXDB8DJxpQtUXVoTrlM+qemy1SB5hwjRqCccEy9/zmw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796834685;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=FW9e0azz8Wkl7AYbePUYiSOaIQelq+MpTK8VQK4TDWE=;
	b=Qxj1p5F2dEE2NiqUGiLKa2Q9Jr7y35nxQ4QNwg+w3NXTHxdJTNIDcCuVAR5jLw0i6shZ
	 bsMbMmHSmhVTZup161/LhIbZBoGyCaxXxknbalrtAySeDuFeccYjODNs/5YqgEd9dGCfU
	 mH3uqKUTlIKy1/qnndURspYBBkPjndElLpbrwkntHbP6doHVtRpj3RXZUYkXo+DGx24c4
	 HLrCWP5huDTInTW2LL81nt2PsQIAuaJKsPRiBWrn2Fpf8JaiytX4tQCuuTmZMIyYQ456q
	 VKPxeCSNpr7BG8zI0zzRj8Oeh5JqPibbDtwIooJNuj9AcLZ1Ux5wG1t6XT+p6wuzgTQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Af6WdPOp;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.210.47
Received: from mail-ot1-f47.google.com (mail-ot1-f47.google.com [209.85.210.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 44B54606A33E
	for <linux-rdma@vger.kernel.org>; Wed,  9 Dec 2026 16:44:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 44B54606A33E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Af6WdPOp
Received: by mail-ot1-f47.google.com with SMTP id 46e09a7af769-8633b750a12so605845a34.2
        for <linux-rdma@vger.kernel.org>; Wed, 09 Dec 2026 08:44:45 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796834684; cv=none;
        d=google.com; s=arc-20260327;
        b=oTpZNChuHMSDhgWcTO/g8c3yzbF+NaDe1o5MCvec86WJryxZ8rJRct5EK/yrFsxmsR
         mkgx5GEE7+McFrb6qghG+M5IJ7C0LdmDYkJbXvZJV/DUxURUnTUbsQTQMnsE6Gwqfjpc
         TfyhZLu2SLjzsTc7h/LC2FV3jNmukGJclor1CCZOfUYstPYaJ7lmHysWxjB26rdquMsq
         +2CIS/MNbV79Qa+YK+HgqtpwAgoQo7niTF1yP8kDzF1VnwApkD9WmbzNP2VY4OHHIXzE
         lvMQkfXBCDyT+u8JFbfitwb4jEynxvTbasKBJqa+gyTzDkSKgYe/a4o+wOpqtqpeD6AM
         5HOw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=FW9e0azz8Wkl7AYbePUYiSOaIQelq+MpTK8VQK4TDWE=;
        fh=raaTu1NP1qkLu8F7FrvRXLEu0Z7aj5V+98t43WmAwjY=;
        b=ZfCUYUWfgrx6XGcsDZ1hv2WoOr3iI2a7VUuNOvQDCgAV+Kvp0dWGONDPQfcReO5tSz
         dt/Zv+I/qqZB0Bg2gRSJllGZnfpbIBXQrh3qL1zQNU5m/0mvXLLyLMBCsuGkKaOuDhkZ
         qll0+WmkBw9QBKygs+CMGnKuRyUD5CP8+CdRv3nQspVhTwblqYZbkuIliaqmI+mFr+AA
         lpNdz2acUwQWw8V8EGvtlEg8ePFgP+qsIl3jJbqsKxVlLf4y5KFA00JDcICsH0+eJNDw
         rgrY3oQjXs2ERaj5lZhbi1+YnOB/aSAmHv+1SQhr3gueHpJ5nR24IhRPcOFuF41yqiS0
         vsYQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796834684; x=1797439484; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=FW9e0azz8Wkl7AYbePUYiSOaIQelq+MpTK8VQK4TDWE=;
        b=Af6WdPOpd+ap3sahpTMPgk5BYDxFNGqYNU/66M2nn29TRvV6jEQLpGO+XEToZyGiFH
         qiwkK342GUPoLIQElCyMUaTluqKJqqSia/8CFrJ5qAPASlJ7BtupeZ8HZgPuRtZWEfTB
         ZG581ZBDjkSv6Lywx6X+vYVu4tzD9XidEPenMa08QHvXfNsGWYLDXxdbnOdMf/jN7ITM
         7Em3hsE/qQUEAW5ycxE4vdcjT2cZ1ozAuCYgO1giwguOOPd7p/jOrEnIe4M/NIIUfUFo
         CTvcBJnea5KCUfskLRSZ6+JK4ZxWNzu6tv8KHr43iR91Vc7a3qBhR+cnMw50EiE7aLls
         ohEA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796834684; x=1797439484;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=FW9e0azz8Wkl7AYbePUYiSOaIQelq+MpTK8VQK4TDWE=;
        b=X+5SVlixachSXvQjR5Ua+wZaCXQK5PpKqlfR9l00Hdk19zc4jfJETbxO7A4nuA2Iyt
         jnR7d/GXF5KnM8D3oZnZozyXJqdG0VTjJKBv8vEGpXVfHOgJ467sgsmW6xhdVrq7nvi8
         62Wtp6lfmwrWZCvTVMWjOjgYofe67IOwMCKJhxNIYn8npVkDuEAl+hIba9ihfS19+mUj
         7imR7n19XkJGmjV2+8DYZcsUcS1E7lMwXrZWYRZnDspA7EuAVER1gvNlL0Si6FQh2ZS0
         8wI4PjolSoQqhy6LZ+oY/qeSM+oN+cZQ/ia50AC2So1ihYUyJja61tWkqCDGXBzqGWxH
         bjMA==
X-Forwarded-Encrypted: i=1; AL+hErEpyRnrtgx/qvg+pKvZz/q1b3iLSTks27u19UGwjWNIpG8y6brnSnj9hqgkhCZW2Hi3RkPlDFyu4zI+@vger.kernel.org
X-Gm-Message-State: APuU4Z8PRwNHtXt/zdmGe37o42Fy1JNAVQ/0/JFrNgNAyL0JvA6Cy/Q3
	QJqtwo0FWEet7CUbU5/eD6Lr8dwK9o9hEPOWGc9uwaX+jDaAHGIEzSH48JbkJKScw7IsR3RiUJd
	FHGCToyebJ+INn92kpW4IL0I8Eh4xtPpqpq7u0/Wb
X-Gm-Gg: AZFdTZfTYyQF/8unGIjn7YAdddgJo303kg6kYmH3JYKqg+i3w/x/LYsoUJCctOX7H4S
	7xoLtCJSNd2BcGarxVKS9QoZBZ7BW3gxOC+CLRq5EMJaSHCnl5VWcooifKcJujstSqBqzwgmt3F
	E/ycLQbUMuRySU+AO2lVUezKNROZHUlOT3oI9Q3QMnDFbJX5Ghc0f8lx/toDGae3m3H+w4qyyaU
	fE51zaojqQO/bsORgBFhKEAQpGU2nFbdFW28PfU7jbWzVd5/gRYsph6iSxgDquIY/wrRXSu5d3s
	Mm865j1qbtl7nrXlYB44f7pOaFQuyc+++DxRFzjdqNl+GDe3w08mZLcQ9Gk2gsqAX6dQWpMwyWY
	m4i5ZGmxfbLOgXbrQT3pAsViK87Xv9q6ddDVVTLBMDc9Go/oU5vktavRBxhdOSCKAAqSAE4wIGi
	iNlMh5ICsmVKKVHa73+tItcCTRUQ9gik3EpVkvmaGEJqs4vJNesyTxbz4H
X-Received: by 2002:a05:6830:2682:b0:829:2af1:a07d with SMTP id
 46e09a7af769-8643c4820a0mr2334455a34.5.1796834683450; Wed, 09 Dec 2026
 08:44:43 -0800 (PST)
X-Mailing-List: linux-rdma@vger.kernel.org
List-Id: <linux-rdma.vger.kernel.org>
List-Post: <mailto:linux-rdma@vger.kernel.org>
List-Help: <mailto:linux-rdma+help@vger.kernel.org>
List-Subscribe: <mailto:linux-rdma+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-rdma+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-rdma+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261209030522.1257086-1-jmoroni@google.com> <179678573172.3307.6641439361327020066@kernel.org>
In-Reply-To: <179678573172.3307.6641439361327020066@kernel.org>
From: Jacob Moroni <jmoroni@google.com>
Date: Wed, 9 Dec 2026 11:44:32 -0500
X-Gm-Features: Aa3M54okIi8BEYBz8l3eijldbrVLiT25llUo19e_cw8kHovIONHP_4jKTApFYBA
Message-ID: <CAHYDg1SOV1BxKE09jo0ATzKCCEJAPC=CzDpKqceob0r3cMahRQ@mail.gmail.com>
Subject: Re: [PATCH iwl-net 0/3] idpf, RDMA/irdma: Wait for device reset
 before releasing memory
To: netdev-bot+sinfo@kernel.org
Cc: intel-wired-lan@lists.osuosl.org, anthony.l.nguyen@intel.com, 
	przemyslaw.kitszel@intel.com, netdev@vger.kernel.org, 
	linux-rdma@vger.kernel.org, andrew+netdev@lunn.ch, davem@davemloft.net, 
	edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com, willemb@google.com, 
	jgg@ziepe.ca, leon@kernel.org, tatyana.e.nikolova@intel.com, 
	emil.s.tantilov@intel.com, jay.bhat@intel.com, joshua.a.hay@intel.com, 
	madhu.chittim@intel.com, mustafa.ismail@intel.com
Content-Type: text/plain; charset="UTF-8"

Hi,

I hit this in production when an unrelated device error caused a CQP
timeout, which then caused irdma to request a reset, resulting in the
IB device being deregistered while in use. This resulted in the IB core
warnings being triggered. After digging into it (manually), the potential
DMA-after-unpin scenario was proven with a focused test (all on GEN3
HW).

I will include this in the cover letter if there is a v2.

Thanks,
Jake
