Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.222.170
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797669165;
	b=lkR1/F2zjGo5CgYwMlriWpWmoRMtPYw3J/d0ICEQzTQ4rhtTL4EV9vW2Zn/p+UkAZpk5
	 /uO4JRl4OkNKQSzF3Fwipfb6TpOOK4YcqGngI+Z+oJLMAfDGgYuEgW2hMRcOxtAiJgf/b
	 EOaM8mTFXBm6KggipxTOopdoGJyfUC/FR0IUu9dstvDq/PEpbumyVpEjHEj71TZgrPvSp
	 NT+FmGKUGfLg6u3coqvm2N3LZI4kULrzZxRfMHpUr+dEXG3Ic/tkjWHNSblOkDpUibZRH
	 EjkEvza6anqBOzFiM098iwbzGzrRWe5xA5k58HKTm1uk+SU9YhOogtQZFJdGf0U6gIw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797669165;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:From:Date:
	 X-Gm-Features:Message-ID:Subject:To:Content-Type;
	bh=DMB/GPuEz3x9O2IaU6S0tIXYsNRA2Ma83NWVyoG7ja4=;
	b=fTUVYGu1Gy5rIMlnKB7yrvZeSU1b0wa2WG/+kgmD3vIcmGTUQovEycnDfCEVLCliKcZZ
	 ptuox/a1hj8mqhLmbHNxXAuw2jMcY3Zm2rKcAl+XVgzS9BGfhbT1J5SKXFU+SJgJ54uBZ
	 oTP3C40+dV6zxH4Pm1Av1uui4h7kRj84jaLOkEcZTN72LcU+MASGAlQpak9TLTdmlynef
	 sJnOrXKQrqHatN2GBQIK3QF3trrmtBzy5B3rYJqUKeqox6dGhaXw3DNJbvHElxFVNMLm3
	 nkadtqkyK9TYKrc5alhjPaX08rQuGxH/pvY1qrcTWEGz8iML52twFVYHMVv7w4NdDKw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MOrne5SI;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.222.170
Received: from mail-qk1-f170.google.com (mail-qk1-f170.google.com [209.85.222.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1462F606A32F
	for <linux-rdma@vger.kernel.org>; Sat, 19 Dec 2026 08:32:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1462F606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MOrne5SI
Received: by mail-qk1-f170.google.com with SMTP id af79cd13be357-94c9138f7edso307312785a.1
        for <linux-rdma@vger.kernel.org>; Sat, 19 Dec 2026 00:32:44 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797669164; cv=none;
        d=google.com; s=arc-20260327;
        b=gDW4NqvWfNz0mNqpWWWjsr9IfHnxun6gjpdTuCbiu/1mbZLzbI1VHf3JSMjncuunVh
         3kaxa9ZFFjzH9rr4q4hKJi2rdwrfPcF68MHtBb0pHViVEQhcg9fnX00O4yI6uXDlTDQ7
         pvYuPa8Ug5XN9sd8vahq+GvEs5SAL+wSnDCWAD4wdL6OicdmzNfnJEjU8Gqd6MnEBhK3
         /KuTL8U6FirwDKfc2kTMCFXDLmlQ62yNM1WjE6BaI5qB/GxNfybKPb8LNSwesI5WjkvW
         xlUX06QyIxXGukQTApKVuBYXWaFzSZR48D0hmaK/DW9tzaMUnq9YmaEaGVQ40ND+2mQI
         7mXw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=to:subject:message-id:date:from:mime-version:dkim-signature;
        bh=DMB/GPuEz3x9O2IaU6S0tIXYsNRA2Ma83NWVyoG7ja4=;
        fh=kKD4ZcK7EiBbpPvy8fBui+gbh4y+MCKzWSOkLnEd924=;
        b=Ey0sIYoj5R25CzOSiGrhOc0yqNnAKNCMZht0F42pfhwCYQmo75zgELMRfH5qOTEv85
         TChT3yZnwuOU+49HrWwwlEGYbBm6pl44vn9+VDKovmnI5k3hOTKim9Rb7QlVyRZZNQCK
         E21oJxp5buoIhtJLGtgGSW/hMKk4gtNCZy4WuAZ1AjlCflEyIwU7IHuqfjKRVfw38kI1
         bQAUgch2rKHPp2TOvV+JSXncl1CBPphSylGe4h4//5uY8vvL+YrB5NB/3G53K4yEdBk5
         aTC4DFTLZJtrL4MfdO3hdrfMOlvcq8dDX3TaJYSFdjZ1Gb6A36//i9kRPYnH4bzl1P0M
         MIvQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797669164; x=1798273964; darn=vger.kernel.org;
        h=content-type:to:subject:message-id:date:from:mime-version:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=DMB/GPuEz3x9O2IaU6S0tIXYsNRA2Ma83NWVyoG7ja4=;
        b=MOrne5SIm1f9ws7COkjXaxDTAbBRXx6XHgXBRcHvBBJVIMe2KaUP9qQRCgIpJk/VlM
         5FQCJuNxX+h6eYj0RrV9STvr54K/ou7QsY5EeuWeo92Y0jG4FBmT5U0OcgZ9CusnNGB2
         aWkmPGEmpmN50wBYmZGjBy/x8WfeJ/jmKcIr04s3I0m+e+OkJNiRvM4sagdpwV9RAzBA
         FvE3JTl6GIGXSYvjGbJPVvQNxn8VNlYbf7edRwvsMOXVgCBj8yD92/D7fycc25p1pMHJ
         o9WefKt8eWBA22ntq6AIuM4ScUqmktRKZrzo7yxnww/1UHFbORGLQal9/Cr95Bil/nQ2
         J+VA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797669164; x=1798273964;
        h=content-type:to:subject:message-id:date:from:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=DMB/GPuEz3x9O2IaU6S0tIXYsNRA2Ma83NWVyoG7ja4=;
        b=27WWZfiwdLlWtWB/YF3wkDuUeQlOFs5K1MLz1r6c2j6koQgb+fDihdlY9nqUtWfB8/
         hiWy7wbyZwgOrUh/Kmfe2z/JCtKhtshZdxAf8y7/u0z48luLtygVfXFwxNrV6lbdAGgj
         lGtDF5v7XQVwdo3wZDsYki3jE4JWm2rAfPAPLIorErrpkZstFzpNRNDmlPHcH40vs7SM
         ocJIJxGrysgiKHfXiiD4KVYD2ZJrA0SSLnAC+baAKFqfxjxNNavezCU7CVtjOmFe1lx8
         S/ZPJz4xrSiXsXZb7JMN0h/uEeDiQXU7BDp9nBVGb1JPcCQ2oRV6RDu0YLsMjf8LpwfO
         wvTg==
X-Gm-Message-State: AB4q+uFxZJkcFvOqRaKwgD2QfxfRrzLDUrDI5aytnFbaiYgXcV/xMfOY
	hcc96NDIyxstcp0qCtA6WlKcriCqVyxntSgH44xRy+N1paHdMX3M91+ouD+e99vJhsgLedlDKpC
	VezL6OhD1Es+4/7QlwOV2VoHKghd+DFn0ddU9
X-Gm-Gg: AZFdTZfC3QkDobum3OSvjWBYaz/ZC+jfLnqxN8+/sRFQCEc4rZBAywhcIP707IJm+sP
	Dab9Hj11oyT/EfRX9wr0oZGSXhPvBOfv/AzU9OVP1/4QA+2cczmds57ce3Ub225VtNiVYi3MRQS
	D6fv5JnnhfWnJ93cApDCugRilBD14LyXeLD3OUw5EhOcDg1gAmgpMbRXH0kqZ/d7HowKi5OXjpi
	Jgb/RtQdoFA/y/+/MK83rB/0Nh82Tl+hRB53yRngv2n4CaTrkrvT9jCXs8eOcqBZvZ3HBfGxrI1
	WT5xNiLVJTHY3V1aaclMnKPUos9sqH4Ky4qSKsCuGlKBzlX2oJ6MVtlcWOjdgpYxbdptNN1RY0F
	34Y5hZ4vkjjiabIBHJXnZWu+inMXEYiX3L7tk8RSeenXQQF6xgBHTXeVX7zfqXk5IFL9UIzGixB
	nltV9X7i9H4xxwEWUe
X-Received: by 2002:a05:620a:a196:20b0:94e:550a:69f3 with SMTP id
 af79cd13be357-9520c321fe4mr67595485a.70.1797669163965; Sat, 19 Dec 2026
 00:32:43 -0800 (PST)
X-Mailing-List: linux-rdma@vger.kernel.org
List-Id: <linux-rdma.vger.kernel.org>
List-Post: <mailto:linux-rdma@vger.kernel.org>
List-Help: <mailto:linux-rdma+help@vger.kernel.org>
List-Subscribe: <mailto:linux-rdma+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-rdma+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-rdma+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
From: Aniket Kariya <aniket.kariya@gmail.com>
Date: Sat, 19 Dec 2026 14:02:33 +0530
X-Gm-Features: Aa3M54q17OEVChqBw4ut27E_P-RhPQAenh05e38C7oGsIOkgyP0s2eCg63c4BtM
Message-ID: <CAHxaB0zjJGkr5DKtzAvv6Yc5U8G=D4d2=JQQd2E4FqaGy5Utjg@mail.gmail.com>
Subject: Question about MANA RDMA hardware counter semantics
To: linux-rdma@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Hi Team,

I am working on adding MANA RDMA hardware counter support to
Prometheus's procfs library and node_exporter.

After reviewing the MANA RDMA driver implementation (specifically
drivers/infiniband/hw/mana/counters.c and mana_ib.h), I noticed it
exposes both port-level and device-level statistics, including
congestion control counters. Before mapping these to Prometheus
metrics, I would appreciate clarification on the following semantics:

1. current_rate
  - What is the unit for this counter? Is it a raw hardware value
requiring conversion to bits/s or bytes/s?
  - Does it represent the transmission rate of an individual QP, an
aggregate across QPs, or the entire port?
  - Is this the rate selected by the congestion-control algorithm?

2. Congestion-Related Counters (num_qps_congested, num_qps_recovered,
rate_inc_events, received_cnps)
  - Are these cumulative event counters or instantaneous values?
  - Specifically, does num_qps_congested represent the current number
of congested QPs or a cumulative count over time?

3. Device-Level vs. Port-Level Statistics
  - Are device-level counters aggregated across all ports/QPs
associated with the RNIC?
  - Is there any duplication between device-level and port-level statistics?
  - Should both scopes be monitored independently?

4. Byte and Packet Counters (rx_bytes, tx_bytes, rx_packets, tx_packets)
  - Are byte counters unscaled actual counts? Do they include
Ethernet/RoCE protocol overhead?
  - What is their precise traffic scope?

5. Driver and Firmware Compatibility
  - Have any counters been added, renamed, or modified across MANA
driver/firmware versions?
  - Are there known differences in counter availability between MANA
RNIC and Ethernet-side RDMA devices?

For context, I am comparing these to existing mlx5 RoCE counters
(e.g., np_cnp_sent, np_ecn_marked_roce_packets, rp_cnp_handled) to
understand how MANA measures similar events.

Thank you for your time and guidance.

Regards,
Aniket
