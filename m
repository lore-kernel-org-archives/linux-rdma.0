Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.161.48
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797031666;
	b=yMClG6n20rz1x4u+D0L25cRMkQBHHnRWt0l2/kze0kj0pOB2Ivn3T2QZgvm3sQLih3Ai
	 6OLZ7rIgFQFjxAiwOT5Bgprh2glBO1euFJ3AXbZ5HOhCBhXIizZ7Q6I6WDcyLHYaazl00
	 c4AfkvSxgKe952NhggjUHrKQR/aL1AZT1hixVNmo5iGJeWMMdogmIJClJAtLS7Gh9qP8S
	 z5A6HAlxUgP6T1ztqXAWMWaXxveVFZzUnC5NKVonYwERH4lgsORBnXoaOuth3dFHoLW7j
	 T30tscKJ9U1rhrctoIPQCUfjP2R++DWxTVbkpQmapEEgW6yly09BWrjLUoa44Sv/O+A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797031666;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=k2w7t5OnOQqaio1mpBswU2zCM/M84BExoXJo831hE9Q=;
	b=wZ9ADYd3VwnP0Up2H96RO2xp+7UQKrg1wWEw2A7OheGe5exeUdLX2dmUaV7ljPm1GoaQ
	 cZxBRiJyHO0pL8eTnCMyUL1NC5tMKvJqkFetTMIHPQFTsjuZHZoxt8uo02R23gdyLzskX
	 tbibRHliAq0reVjkXfY14kBm25xjV3piEurDyQPkF3x6dd0RFO7BLtrr8OopN0Z6yawri
	 H9UwTA+h7WrpXe8OWiW9Q2PIQFluK1VFWiDpVhHpSashjcWG8i7PfOO8nAYACrYiLF+sw
	 XV3j7zGouKQxmwb0O8VxcAiJ+209oaMmr7hXuZf4SPsWiKVAGK/3r5CcyNgWnWh3pMg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=lBxHNHcw;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.161.48
Received: from mail-oo1-f48.google.com (mail-oo1-f48.google.com [209.85.161.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 28CC1606A31D
	for <linux-rdma@vger.kernel.org>; Fri, 11 Dec 2026 23:27:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 28CC1606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=lBxHNHcw
Received: by mail-oo1-f48.google.com with SMTP id 006d021491bc7-71c03f0e077so648806eaf.0
        for <linux-rdma@vger.kernel.org>; Fri, 11 Dec 2026 15:27:45 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797031665; cv=none;
        d=google.com; s=arc-20260327;
        b=jvcd5l97bFPvtjfr4LJPzXB8v4EoeGRnR9k8at/2MX03ubvmHlpaAaMzhCG8I9xZ3x
         mrbXKjpVECrhEU2vRu1/t76aUHM+2pEtyZQ7dCQdrBb7Burg5nl4u7TydO7yydsolJg3
         xjyMoPyS83CYZhRMuHXlmV9KXJf36siXnEnZ0j4MHQOpuitLGv5re+ovbRXmGZC6aoWQ
         t7Cdlk+bs56c555/uWNxCo8kbE1YbxB7vp+nLUdW6osvCWFh8Q0bheDO86bitdkX9BcQ
         yawJHu/i62GXFy45DudIGBumf2PEqKHJPUlfK6z2ZEF5AhaE7Va9ETH8p2y3fPZNjPwt
         2arw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=k2w7t5OnOQqaio1mpBswU2zCM/M84BExoXJo831hE9Q=;
        fh=ID+aMMN/uOUwxLja5kaXlOpmOac1TTw40fr06gwRMko=;
        b=H4oSnidgfyrioMocufB/QRIcvFxqszp6CIpZ6vAlGERJG9zonUxIZhXWz6ThiRJvqH
         dpfUrzHKg7B00CK7uUE0viqMZ4SRdI6PnEmBEXamLkmtuFE2IarK2dZRnYKxjL1ksmVu
         yoihrtBdi/35++a9hYIkpgxzp0VzMx9qGixK+I3Jf4VbZ1EvSPKU+4ZAA48UkJJgtNeO
         wiwpEMZuVAdZ2pq72mkwhiNwppNEXq6STeK0i1iBIWPqia3j/EbNXnl4oMFUjieYvIps
         iHOwa0gIeG7047M3B4kcYVhLl/iX19HNzP+J5X3mYH1q1JR81kfLKeISfkhZbb6+SnTf
         PAbw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797031665; x=1797636465; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=k2w7t5OnOQqaio1mpBswU2zCM/M84BExoXJo831hE9Q=;
        b=lBxHNHcwkwLgjgmx+M4fQlnq8rMIh8XfTiSD5ZEzBXgie3NvOHD+veuXgPX0WnX8K8
         O1h6cYQtozn4pWB5OYqoZRz3nx7D5nz4uihlfvTBpmcMNz+ZoKbQQM/PsgMvqEjaCnzS
         hvQvMQtQRNLNmdO8Yik+uul/TLBFdy3UpnmT1KuN9eDKMcGuC48k5l3HLED6aVhLN03h
         qD0XGhQvVowVwt8AHkQQMmJVdq/3ovaJKRptgpGor/Oiajkem8/rhp963nNi+Wa43NKz
         zR9ZEeS8ZQ5IYZM37TjbiCqmxpl+DaIkArzJ6+hzS3TAmAsE8WD9KrDVLcq+VVKgtEg6
         sAQg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797031665; x=1797636465;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=k2w7t5OnOQqaio1mpBswU2zCM/M84BExoXJo831hE9Q=;
        b=dTqNzFcYXgYxptRfSUdPQp+V/wxSOaGj/LPC4AQIWvUeIkcW6fgTv3bW0ua84zAWCT
         f2cJkLbu451WEKQUx46WNi2MMtdGD/G2XEFny6cWVFXJj6frIzC03pCjlff5RSfUXUmA
         WNtzp54bMqCxfv8rlq/zj2zPAPkM1kZ9HJL8AdtkdEdnMl9ASUiyvGrJ6WhtNTfk9J53
         FP/pZRaPk7MBxV+Rp/WpJ8yzLnFZGi6r7ie5WY2J8hxX4fuHwWIIvp0JA+V0k1cXaIwp
         oIWzgDUbogQZcqTBVHDFPJZuRtAaI1wurENAYBeDDltwCPZbam6C51dQZE4rNdsXBN2o
         ppMA==
X-Forwarded-Encrypted: i=1; AL+hErFKJqVIXonuM3YFsq8X8n+JC2ieuTmtOzpZ2+eEGr6ovbwrVF7zv2dJTqsj/0zcW7halCyYGENhXC7c@vger.kernel.org
X-Gm-Message-State: APuU4Z9VbsFDnGsYaEJvj3dbhy88anQbakYyj47UAGm641dfIkPI7eX8
	PdG1wdmrs6OSYWzv3u2V3mhuMDr3/FOv+5IU6/izeFu90R41VkGR4eIVzWSLQXqwycSNdH6FQo+
	dvIQXm9WYmhJixTrGjtIjEJdXpzZHPHEL5lWuAUsTYe07+Tjbjm/k3QU1j1g=
X-Gm-Gg: AZFdTZepqqCj531nUf5DKGZJ3tRHC5SC6wh8L2THCJx7osqTTFFALbp+1heEyXMiC22
	7fhAXp53TKL+8YSct6VtuMkwrlWV9YXzuMxZZSK0lmmzk783PsjysMiqnWI4nyCf5HRPXShvLPF
	5tdi02Kn+q4Da+Kew9xgSlbgbQjccqUEi37Z4L0LKAiKkfFtJJPoaSCOMd3sUApWfOHE1YV/izy
	Tu3/4IyRJ4sTzLhAuQdqzNYk9dTLFkLJbvSsU5/BnwXL5KgRSyUtPAUxKcygCpi0s/qo/7cU8ez
	2iIYrDI74NTn0QgPXgUqnf3BsZu2z3xWbPEsVpOWUuFT4wprbu7MnESdQnIDQK0aKZ29nVGAXFG
	Z8VqpDMdAsOFFv0UsgtTYx0ye5/SwkR+yYazXAnrnq4IQI+CEAd2Ja/qFPM58b0gVXJehy+AsXE
	KkXZTdMAfAsVpVuj1MbcR/zxFSi50=
X-Received: by 2002:a05:6820:4d02:b0:71b:797d:614 with SMTP id
 006d021491bc7-71c4cf8d162mr3345593eaf.77.1797031664612; Fri, 11 Dec 2026
 15:27:44 -0800 (PST)
X-Mailing-List: linux-rdma@vger.kernel.org
List-Id: <linux-rdma.vger.kernel.org>
List-Post: <mailto:linux-rdma@vger.kernel.org>
List-Help: <mailto:linux-rdma+help@vger.kernel.org>
List-Subscribe: <mailto:linux-rdma+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-rdma+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-rdma+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261209030522.1257086-1-jmoroni@google.com> <20261209030522.1257086-3-jmoroni@google.com>
 <sashiko-outbox-260021@kernel.org>
In-Reply-To: <sashiko-outbox-260021@kernel.org>
From: Jacob Moroni <jmoroni@google.com>
Date: Fri, 11 Dec 2026 18:27:33 -0500
X-Gm-Features: Aa3M54qYmX8bgjbrkXX20jU8oDEdgA_44Y4t_3POA1BiFENLBebyHpvQOG8hL4Y
Message-ID: <CAHYDg1TFq=TW_9w2SECn-YA-ueX2SgVA1Q24Nx89dmD8ioCNnA@mail.gmail.com>
Subject: Re: [PATCH iwl-net 2/3] RDMA/irdma: Wait for reset completion before
 releasing memory
To: sashiko-reviews@lists.linux.dev
Cc: intel-wired-lan@lists.osuosl.org, linux-rdma@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

> [Severity: Medium]
> Can setting rf->hw_reset_wait before idpf_idc_vport_dev_ctrl() cause a
> 30-second deadlock on device_lock(&aux_dev->dev) if a CQP command times
> out during probe?

This is true but was an intentional choice. It requires a malfunctioning
device (a CQP command has to time out during probe), and only the
first destroy in the unwind path waits for the timeout. The memory is
then freed as it is today, so the series just adds the delay.

If we were to move hw_reset_wait=true to after idpf_idc_vport_dev_ctrl(),
then we expose a small window where a verb could occur and time out
before the flag was set, which is more of a fail open scenario.

I'll add a note in v2.

> [Severity: Medium]
> Is calling complete_all(&rf->reset_comp) in ig3rdma_core_remove() too late
> during idpf_remove() and idpf_shutdown()?

True! It is obscure...like above, it requires a malfunctioning device
(an earlier
reset that never completed, or a CQP timeout during teardown) when idpf is
unloaded, and the consequence is a bounded wait, but it is easy enough to fix
by adding a new "WARN_REMOVE" event, so I'll roll that into v2.

Thanks,
Jake
